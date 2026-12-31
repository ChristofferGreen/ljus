"""Integration tests for Ljus standalone Metal GPU CLI renderer and macOS AppKit+Metal build."""

import os
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tests"))
from _primestruct import primestruct_env, resolve_primestruct

CLI_BIN = ROOT / "out" / "cli" / "ljus"
APPKIT_BIN = ROOT / "out" / "appkit" / "ljus"


def _ensure_cli_built():
    ps_dir, build_dir = resolve_primestruct()
    env = primestruct_env(ps_dir)
    os_posix = ps_dir / "stdlib" / "std" / "os" / "os_posix.cpp"
    CLI_BIN.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        [
            str(build_dir / "primec"),
            "--emit=optexe",
            "-O2",
            "src/cli_main.prime",
            "-o",
            str(CLI_BIN),
            "--link-arg",
            str(os_posix),
        ],
        cwd=ROOT,
        env=env,
        check=True,
    )


def _assert_gpu_zero_fallbacks(proc, label):
    combined = (proc.stderr or "") + "\n" + (proc.stdout or "")
    if "cpu_fallbacks=0" not in combined:
        raise AssertionError(
            f"{label}: expected PRIMESTRUCT_GPU_STATS=1 to report cpu_fallbacks=0; got:\n{combined}"
        )


def _assert_valid_png(path: Path, expected_w: int, expected_h: int):
    data = path.read_bytes()
    assert data[:8] == b"\x89PNG\r\n\x1a\n", f"bad PNG signature in {path}"
    assert data[12:16] == b"IHDR", f"missing IHDR chunk in {path}"
    w, h = struct.unpack(">II", data[16:24])
    assert (w, h) == (expected_w, expected_h), f"PNG size mismatch: {(w, h)} != {(expected_w, expected_h)}"


def _assert_valid_exr(path: Path):
    data = path.read_bytes()
    assert len(data) > 64, f"EXR file too small: {len(data)}"
    assert data[:4] == bytes.fromhex("762f3101"), f"bad OpenEXR magic in {path}: {data[:4].hex()}"


class TestLjusCliAndMetal(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        _ensure_cli_built()

    def test_list_presets(self):
        proc = subprocess.run([str(CLI_BIN), "--list-presets"], capture_output=True, text=True, check=True)
        names = [line.strip() for line in proc.stdout.splitlines() if line.strip()]
        for expected in [
            "atelier",
            "newton-prism",
            "bokeh-hdri",
            "glass-sphere",
            "cornell-box",
            "iridescent-silk",
            "anamorphic-studio",
        ]:
            self.assertIn(expected, names)

    def test_export_roundtrip_png_and_exr_gpu(self):
        with tempfile.TemporaryDirectory() as tmp:
            tmp_dir = Path(tmp)
            scene_ljus = tmp_dir / "newton.ljus"
            out_png = tmp_dir / "newton.png"
            out_exr = tmp_dir / "newton.exr"

            subprocess.run(
                [str(CLI_BIN), "--preset", "newton-prism", "--export-scene", str(scene_ljus)],
                check=True,
                capture_output=True,
                text=True,
            )
            self.assertTrue(scene_ljus.exists() and scene_ljus.stat().st_size > 200)

            env = os.environ.copy()
            env["PRIMESTRUCT_GPU_STATS"] = "1"

            p_png = subprocess.run(
                [
                    str(CLI_BIN),
                    "--scene",
                    str(scene_ljus),
                    "--width",
                    "96",
                    "--height",
                    "64",
                    "--spp",
                    "4",
                    "--beam-photons",
                    "10000",
                    "--area-photons",
                    "10000",
                    "--out",
                    str(out_png),
                ],
                env=env,
                capture_output=True,
                text=True,
                check=True,
                timeout=120,
            )
            _assert_valid_png(out_png, 96, 64)
            _assert_gpu_zero_fallbacks(p_png, "cli-png")

            p_exr = subprocess.run(
                [
                    str(CLI_BIN),
                    "--scene",
                    str(scene_ljus),
                    "--width",
                    "96",
                    "--height",
                    "64",
                    "--spp",
                    "4",
                    "--no-caustics",
                    "--out",
                    str(out_exr),
                ],
                env=env,
                capture_output=True,
                text=True,
                check=True,
                timeout=120,
            )
            _assert_valid_exr(out_exr)
            _assert_gpu_zero_fallbacks(p_exr, "cli-exr")

    def test_obj_cli_render_gpu(self):
        with tempfile.TemporaryDirectory() as tmp:
            tmp_dir = Path(tmp)
            obj_path = tmp_dir / "cube.obj"
            out_png = tmp_dir / "cube.png"
            obj_path.write_text(
                "\n".join(
                    [
                        "v -0.5 0.0 -0.5",
                        "v  0.5 0.0 -0.5",
                        "v  0.5 0.0  0.5",
                        "v -0.5 0.0  0.5",
                        "v -0.5 1.0 -0.5",
                        "v  0.5 1.0 -0.5",
                        "v  0.5 1.0  0.5",
                        "v -0.5 1.0  0.5",
                        "f 1 2 3 4",
                        "f 5 8 7 6",
                        "f 1 5 6 2",
                        "f 2 6 7 3",
                        "f 3 7 8 4",
                        "f 4 8 5 1",
                    ]
                )
            )
            env = os.environ.copy()
            env["PRIMESTRUCT_GPU_STATS"] = "1"
            p = subprocess.run(
                [
                    str(CLI_BIN),
                    "--scene",
                    str(obj_path),
                    "--hdri",
                    "studio",
                    "--width",
                    "96",
                    "--height",
                    "64",
                    "--spp",
                    "4",
                    "--out",
                    str(out_png),
                ],
                env=env,
                capture_output=True,
                text=True,
                check=True,
                timeout=120,
            )
            _assert_valid_png(out_png, 96, 64)
            _assert_gpu_zero_fallbacks(p, "cli-obj")

    @unittest.skipUnless(sys.platform == "darwin", "macOS Metal test")
    def test_appkit_metal_build_present(self):
        ps_dir, build_dir = resolve_primestruct()
        env = primestruct_env(ps_dir)
        subprocess.run(
            [str(build_dir / "primec"), "build", ".", "--option", "backend=appkit"],
            cwd=ROOT,
            env=env,
            check=True,
        )
        self.assertTrue(APPKIT_BIN.exists() and os.access(APPKIT_BIN, os.X_OK))


if __name__ == "__main__":
    unittest.main()
