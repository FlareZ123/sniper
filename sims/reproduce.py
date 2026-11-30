"""Run selected existing exact certificates from a local checkout.

A successful run reproduces the computational checks only. It is not a
mathematical or novelty review. Python 3.10+; C17/C18 require NumPy,
SciPy and SymPy; other Python checks use the standard library.
"""
import argparse
from pathlib import Path
import subprocess
import sys
import tempfile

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
    "c15": (
        [CYCLIC + "im-results/c15-exact-certificate-agent6.py"],
        "diameter: 88",
    ),
    "c16": (
        [CYCLIC + "im-results/c16-exact-certificate-agent6.py"],
        "diameter: 107",
    ),
    "c17": (
        [CYCLIC + "im-results/c17-exact-certificate-agent6.py"],
        '"diameter": 128',
    ),
    "c18": (
        [CYCLIC + "im-results/c18-exact-certificate-agent6.py"],
        '"diameter": 151',
    ),
    "zigzag": (
        ["problems/polygon-zigzag-eccentricity/im-results/zigzag-certificate.py"],
        "all exact checks passed",
    ),
    "zigzag-degree3": (
        ["problems/polygon-zigzag-eccentricity/im-results/zigzag-degree3-certificate.py"],
        "29 max-degree-three witness",
    ),
    "m3f2": (
        ["problems/m3f2-two-variable-pi/sims/certificate.py"],
        "all 262144 ordered matrix pairs verified",
    ),
}
EXACT8 = ROOT / "problems/graph-metric-subtour-gap-eight/sims"
NAMES = [*CHECKS, "subtour8"]


def run_subtour8():
    # Preserve the author's graph generator and solver-free verifier verbatim.
    with tempfile.TemporaryDirectory(prefix="sniper-subtour8-") as tmp:
        binary = Path(tmp) / "enumerate"
        graphs = Path(tmp) / "graphs8.txt"
        subprocess.run(
            ["g++", "-std=c++17", "-O2", str(EXACT8 / "enumerate.cpp"),
             "-o", str(binary)], check=True, timeout=900,
        )
        with graphs.open("w", encoding="ascii") as out:
            subprocess.run([str(binary), "8"], stdout=out, check=True, timeout=900)
        run_python([str(EXACT8 / "verify.py"), str(graphs)],
                   "exact solver-free certificate: 11117 graphs, gamma_8=10/9")


def run(name):
    print(f"=== {name} ===", flush=True)
    if name == "subtour8":
        run_subtour8()
    else:
        run_python(*CHECKS[name])
    print(f"PASS {name}: computational reproduction", flush=True)


def run_python(args, expected):
    # Isolated mode ignores PYTHONOPTIMIZE; these certificates use assertions.
    result = subprocess.run(
        [sys.executable, "-I", "-u", *args],
        cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        text=True, timeout=900,
    )
    print(result.stdout, end="", flush=True)
    result.check_returncode()
    if expected not in result.stdout:
        raise RuntimeError(f"expected output marker absent: {expected!r}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("check", choices=[*NAMES, "all"])
    args = parser.parse_args()
    for name in NAMES if args.check == "all" else [args.check]:
        run(name)


if __name__ == "__main__":
    main()
