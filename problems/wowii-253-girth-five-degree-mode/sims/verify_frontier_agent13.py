#!/usr/bin/env python3
"""Check that every residual cover profile has an exact integer certificate.

Usage: python verify_frontier_agent13.py K --rows ROWS... --certs CERTS...
The row files must be the full output of the C++ cover-core census for K.
No numerical optimization or third-party packages are used by this verifier.
"""
import argparse
import collections
import hashlib
import json
from full_label_lp_agent13 import verify

EXPECTED = {
    17: (169, "2aeeade46d512b8a29da032df0ffd2ee9a089b6bae2316f5faf2d79bfbac4786"),
    18: (1114, "40377d8f9983544e6b5a23f1c7303413aa15a62082e5ec060ce8fd30df3ad3b3"),
}

def load(paths):
    for path in paths:
        with open(path) as f:
            for line in f:
                yield json.loads(line)

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("k", type=int)
    p.add_argument("--rows", nargs="+", required=True)
    p.add_argument("--certs", nargs="+", required=True)
    a = p.parse_args()
    rows = [(tuple(A), H) for A, H in load(a.rows)]
    assert all(len(A) == a.k for A, H in rows)
    digest = hashlib.sha256("".join(json.dumps([A, H], separators=(",", ":"))+"\n"
                                    for A, H in sorted(rows)).encode()).hexdigest()
    if a.k in EXPECTED:
        assert (len(rows), digest) == EXPECTED[a.k], (len(rows), digest)
    certs = list(load(a.certs))
    assert collections.Counter(rows) == collections.Counter(
        (tuple(z["A"]), z["H"]) for z in certs), "incomplete or mismatched certificate cover"
    gap = None
    for z in certs:
        assert z["cert"], "a relaxed profile was not excluded"
        right, mn, mass = verify(z["A"], z["H"], z["cert"], z["level"])
        g = mn*mass-right
        gap = g if gap is None else min(gap,g)
    print("PASS", a.k, len(rows), "exact integer certificates; minimum gap", gap,
          "sorted-row SHA256", digest)

if __name__ == "__main__":
    main()
