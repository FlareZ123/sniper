"""Run selected existing exact certificates from a local checkout.

A successful run reproduces the computational checks only. It is not a
mathematical or novelty review. Python 3.10+; C17/C18 require NumPy,
SciPy and SymPy; other Python checks use the standard library.
"""
import argparse
import hashlib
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
    "clebsch": (
        ["problems/clebsch-biclique-partition/verify-agent47.py"],
        "Therefore the biclique partition number is exactly 11.",
    ),
    "graph-digraph-n5": (
        ["problems/graph-digraph-degree-count/im-results/review-agent48-exhaustive.py"],
        "n=5:",
    ),
    "window-variance-small": (
        ["problems/poset-window-variance/im-results/review-agent16-exact-check.py"],
        "PASS: 30915 exact vertex cases.",
    ),
    "affine-screewidth": (
        ["problems/screewidth-vs-scramble/sims/affine-incidence-check-agent32.py"],
        "q=7: points=343,",
    ),
    "mop-isolation": (
        ["problems/maximal-outerplanar-isolation-packing/sims/check-certificate.py"],
        "28 profiles; 784 ordered merges; certificate passed.",
    ),
    "mop-isolation-review": (
        ["problems/maximal-outerplanar-isolation-packing/sims/review-agent47.py"],
        "PASS: independent review of original certificate",
    ),
    "two-tree-isolation": (
        ["problems/maximal-outerplanar-isolation-packing/sims/check-2tree-agent47.py"],
        "PASS: all-order 2-tree certificate",
    ),
    "chordal-three-isolation": (
        ["problems/maximal-outerplanar-isolation-packing/sims/check-chordal-agent47.py"],
        "PASS: all-order chordal clique-number-three certificate",
    ),
    "mop-domination-equality": (
        ["problems/maximal-outerplanar-domination-equality/sims/check-certificate.py"],
        "PASS: strict gap except 3-sun; repeating block gives gamma=2j+1, rho=j+1",
    ),
    "at-free-sharpness": (
        ["problems/at-free-domination-sharpness/sims/check-sharpness.py"],
        "r=9, clone=2:",
    ),
    "p2436-field": (
        ["problems/primitive-degree61-trinomial-multiple/sims/field_certificate_agent28.py",
         "2147483648",
         "problems/primitive-degree61-trinomial-multiple/im-results/parity-filter-agent28-31.log"],
        "PASS 3",
    ),
}
EXACT8 = ROOT / "problems/graph-metric-subtour-gap-eight/sims"
SEXTIC = "problems/schatten-hlawka/"
# Exact reviewed manuscript, dependency, data, and independent Python transcription.
# These pins identify the bytes used in the replay, not mathematical acceptance.
SEXTIC_PINS = {
    SEXTIC + "im-results/exact-unrestricted-sextic-agent45.md":
        "9e82ff1520b4fd6a7d47827f716590df05710baf",
    SEXTIC + "im-results/weighted-sextic-popoviciu-agent45.md":
        "a4aaa2d14a632ea6026f015db244309c783224d9",
    SEXTIC + "im-results/weighted-sextic-popoviciu-agent45-certificate.json":
        "78f5532a613e8dc214b897577740f7b5a729851a",
    SEXTIC + "sims/sharp-sextic-exterior-witness-agent45.json.gz":
        "d4a954a6bba140bda60e5b9247d902df2a534a92",
    SEXTIC + "sims/check-sextic-exterior-and-weighted-agent17.py":
        "4110945a108c5efd92b4a03fea14b2484a2bc1f2",
}
NAMES = [*CHECKS, "subtour8", "p2436", "sextic-exterior-weighted"]
QUICK = ["clebsch", "graph-digraph-n5", "window-variance-small",
         "affine-screewidth", "p2436-field"]


GRAPH_PACKING = [
    "mop-isolation",
    "mop-isolation-review",
    "two-tree-isolation",
    "chordal-three-isolation",
    "mop-domination-equality",
    "at-free-sharpness",
]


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



def run_p2436():
    # Re-enumerate the entire interval, rather than only checking the old log.
    # The original independent scan requires roughly 3 GiB peak memory.
    problem = ROOT / "problems/primitive-degree61-trinomial-multiple"
    expected_pairs = [
        "pair 301682885 848144186",
        "pair 452471585 1293170928",
        "pair 603365770 1696288372",
    ]
    with tempfile.TemporaryDirectory(prefix="sniper-p2436-") as tmp:
        binary = Path(tmp) / "p2436filter"
        logfile = Path(tmp) / "p2436filter.log"
        subprocess.run(
            ["g++", "-O3", "-std=c++17", "-pthread",
             str(problem / "sims/parity_filter_agent28.cpp"), "-o", str(binary)],
            check=True, timeout=900,
        )
        with logfile.open("w", encoding="ascii") as out:
            subprocess.run(
                [str(binary), "2147483648", "33", "4"],
                stdout=out, check=True, timeout=900,
            )
        log = logfile.read_text(encoding="ascii")
        print(log, end="", flush=True)
        pairs = [line for line in log.splitlines() if line.startswith("pair ")]
        if pairs != expected_pairs:
            raise RuntimeError(f"unexpected exact census: {pairs!r}")
        run_python([str(problem / "sims/field_certificate_agent28.py"),
                    "2147483648", str(logfile)], "PASS 3")


def verify_blob_pins(root, pins):
    """Fail before execution if any pinned ordinary input differs on disk."""
    for relative, expected in pins.items():
        path = root / relative
        if not path.is_file() or path.is_symlink():
            raise RuntimeError(f"missing or non-ordinary pinned input: {relative}")
        data = path.read_bytes()
        actual = hashlib.sha1(f"blob {len(data)}\0".encode("ascii") + data).hexdigest()
        if actual != expected:
            raise RuntimeError(
                f"pinned blob mismatch for {relative}: expected {expected}, got {actual}"
            )
        print(f"PIN {actual} {relative}", flush=True)


def run_sextic_exterior_weighted():
    # The independent checker consumes the saved gzip and JSON directly.
    # No proposal generation, optimizer, or floating-point tolerance.
    verify_blob_pins(ROOT, SEXTIC_PINS)
    run_python([SEXTIC + "sims/check-sextic-exterior-and-weighted-agent17.py"],
               ("PASS weighted: 253 monomials, 48 orbits, 36 Grams, 3312 identities, 841 pivots, 26496 covariance comparisons",
                "PASS exterior Grams: 6129 pivots, 20884 identities",
                "PASS exterior coverage: 1073 538 18 4 21 used 209 corners 1236"))


def run(name):
    print(f"=== {name} ===", flush=True)
    if name == "subtour8":
        run_subtour8()
    elif name == "p2436":
        run_p2436()
    elif name == "sextic-exterior-weighted":
        run_sextic_exterior_weighted()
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
    markers = (expected,) if isinstance(expected, str) else expected
    for marker in markers:
        if marker not in result.stdout:
            raise RuntimeError(f"expected output marker absent: {marker!r}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("check", choices=[*NAMES, "quick", "graph-packing", "all"])
    args = parser.parse_args()
    groups = {"all": NAMES, "quick": QUICK, "graph-packing": GRAPH_PACKING}
    selected = groups.get(args.check, [args.check])
    for name in selected:
        run(name)


if __name__ == "__main__":
    main()
