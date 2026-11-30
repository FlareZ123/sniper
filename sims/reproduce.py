"""Run selected existing exact certificates from a local checkout.

A successful run reproduces the computational checks only. It is not a
mathematical or novelty review. Python 3.10+; standard library only.
"""
import argparse
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
CYCLIC = "problems/cyclic-c10-4-flip-diameter/"
CHECKS = {
    "c10": (
        [CYCLIC + "sims/flip_diameter.py", "10"],
        "diameter: 21",
    ),
    "c12": (
        [CYCLIC + "im-results/c12-cochain-certificate-agent50.py"],
        "lower bound: 42",
    ),
    "c13": (
        [CYCLIC + "im-results/c13-exact-certificate-agent50.py"],
        "diameter: 55",
    ),
    "c14": (
        [CYCLIC + "sims/cochain_certificate.py",
         CYCLIC + "im-results/c14-cochain-certificate-agent50.json"],
        "Certified lower: 70",
    ),
    "m3f2": (
        ["problems/m3f2-two-variable-pi/sims/certificate.py"],
        "all 262144 ordered matrix pairs verified",
    ),
}


def run(name):
    args, expected = CHECKS[name]
    print(f"=== {name} ===", flush=True)
    # Isolated mode ignores PYTHONOPTIMIZE; these certificates use assertions.
    result = subprocess.run(
        [sys.executable, "-I", "-u", *args],
        cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        text=True, timeout=900,
    )
    print(result.stdout, end="", flush=True)
    result.check_returncode()
    if expected not in result.stdout:
        raise RuntimeError(f"{name}: expected output marker absent: {expected!r}")
    print(f"PASS {name}: computational reproduction", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("check", choices=[*CHECKS, "all"])
    args = parser.parse_args()
    for name in CHECKS if args.check == "all" else [args.check]:
        run(name)


if __name__ == "__main__":
    main()
