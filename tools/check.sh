#!/bin/sh
# Runs Ljus' 4-stage verification pipeline:
#   Stage 1: Pure VM unit tests (primec --test -O0 tests/unit)
#   Stage 2: Python CLI & Metal integration tests (tests/integration/)
#   Stage 3: Headless UI scenario & SVG snapshot suite (tests/headless/run_scenarios.py)
#   Stage 4: macOS AppKit + Metal & CLI build gate
#
#   tools/check.sh [--unit] [--integration] [--headless] [--appkit] [-j <N>|--jobs <N>]
set -e

ANY_STAGE=0
RUN_UNIT=0
RUN_INTEGRATION=0
RUN_HEADLESS=0
RUN_APPKIT=0
TEST_JOBS=""
EXPECT_JOBS=0

for arg in "$@"; do
  if [ "$EXPECT_JOBS" -eq 1 ]; then
    TEST_JOBS="$arg"
    EXPECT_JOBS=0
    continue
  fi
  case "$arg" in
    --unit) RUN_UNIT=1; ANY_STAGE=1 ;;
    --integration) RUN_INTEGRATION=1; ANY_STAGE=1 ;;
    --headless) RUN_HEADLESS=1; ANY_STAGE=1 ;;
    --appkit) RUN_APPKIT=1; ANY_STAGE=1 ;;
    -j|--jobs) EXPECT_JOBS=1 ;;
    -j*) TEST_JOBS="${arg#-j}" ;;
    --jobs=*) TEST_JOBS="${arg#--jobs=}" ;;
    -h|--help)
      echo "usage: tools/check.sh [--unit] [--integration] [--headless] [--appkit] [-j <N>|--jobs <N>]"
      exit 0
      ;;
    *)
      echo "unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

if [ "$EXPECT_JOBS" -eq 1 ]; then
  echo "missing value for -j/--jobs" >&2
  exit 1
fi

if [ "$ANY_STAGE" -eq 0 ]; then
  RUN_UNIT=1
  RUN_INTEGRATION=1
  RUN_HEADLESS=1
  RUN_APPKIT=1
fi

ROOT=$(cd "$(dirname "$0")/.." && pwd)
. "$ROOT/tools/primestruct_env.sh"
cd "$ROOT"

echo "Using PrimeStruct: $PS_DIR ($BUILD)"

if [ "$RUN_UNIT" -eq 1 ]; then
  echo "=== Stage 1: Unit tests (primec --test -O0 tests/unit) ==="
  if [ -n "$TEST_JOBS" ]; then
    "$PRIMEC" --test -O0 -j "$TEST_JOBS" tests/unit
  else
    "$PRIMEC" --test -O0 tests/unit
  fi
  echo "Stage 1 passed."
fi

if [ "$RUN_INTEGRATION" -eq 1 ]; then
  echo "=== Stage 2: CLI & Metal integration tests ==="
  PRIMESTRUCT="$PS_DIR" PRIMESTRUCT_BUILD="$BUILD" python3 -m unittest discover -s tests/integration -v
  echo "Stage 2 passed."
fi

if [ "$RUN_HEADLESS" -eq 1 ]; then
  echo "=== Stage 3: Headless UI scenario suite ==="
  PRIMESTRUCT="$PS_DIR" PRIMESTRUCT_BUILD="$BUILD" python3 tests/headless/run_scenarios.py
  echo "Stage 3 passed."
fi

if [ "$RUN_APPKIT" -eq 1 ]; then
  echo "=== Stage 4: AppKit + Metal & CLI build gate ==="
  if [ "$(uname -s)" = "Darwin" ]; then
    OS_POSIX_CPP="${PRIMESTRUCT_STDLIB:-$PS_DIR/stdlib}/std/os/os_posix.cpp"
    mkdir -p "$ROOT/out/cli"
    "$PRIMEC" --emit=optexe -O2 src/cli_main.prime -o out/cli/ljus --link-arg "$OS_POSIX_CPP"
    "$PRIMEC" build . --option backend=appkit
    echo "Stage 4 passed."
  else
    echo "Skipping AppKit build (host OS is $(uname -s), not Darwin)."
  fi
fi

echo "=== All checks passed ==="
