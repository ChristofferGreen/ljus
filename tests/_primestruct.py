"""Shared PrimeStruct toolchain discovery for Ljus test scripts."""

import os
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def resolve_primestruct():
    """Return (ps_dir, build_dir) for the active PrimeStruct toolchain."""
    ps_env = os.environ.get("PRIMESTRUCT")
    if ps_env:
        ps_dir = Path(ps_env)
    elif (ROOT / "external" / "PrimeStruct" / "build-release" / "primec").is_file():
        ps_dir = ROOT / "external" / "PrimeStruct"
    elif (ROOT.parent / "PrimeStruct" / "build-release" / "primec").is_file():
        ps_dir = (ROOT.parent / "PrimeStruct").resolve()
    elif (ROOT.parent.parent / "PrimeStruct" / "build-release" / "primec").is_file():
        ps_dir = (ROOT.parent.parent / "PrimeStruct").resolve()
    else:
        primec_on_path = shutil.which("primec")
        if primec_on_path:
            build_dir = Path(os.environ.get("PRIMESTRUCT_BUILD", str(Path(primec_on_path).resolve().parent)))
            return build_dir.parent, build_dir
        ps_dir = ROOT / "external" / "PrimeStruct"
    build_dir = Path(os.environ.get("PRIMESTRUCT_BUILD", str(ps_dir / "build-release")))
    return ps_dir, build_dir


def primestruct_env(ps_dir):
    """Return a copy of os.environ, setting PRIMESTRUCT_STDLIB only if needed."""
    env = os.environ.copy()
    if "PRIMESTRUCT_STDLIB" not in env:
        stdlib = ps_dir / "stdlib"
        if stdlib.is_dir() and not (Path(os.environ.get("PRIMESTRUCT_BUILD", str(ps_dir / "build-release"))).parent / "stdlib").is_dir():
            env["PRIMESTRUCT_STDLIB"] = str(stdlib)
    return env
