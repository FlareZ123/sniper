#!/usr/bin/env python3
"""Independent exact-integer replay of the four-mask Cheeger certificate.
No SciPy, Lean, external solver, or floating point is used.
"""
from itertools import combinations
from pathlib import Path
import hashlib
import json
import re
import sys

U = 32767
ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

def require(p, message):
    if not p:
        raise ValueError(message)

def mask_of(predicate):
    return sum(1 << (a - 1) for a in range(1, 16) if predicate(a))

def bit(s, a):
    return (s >> (a - 1)) & 1

def decode(s):
    require(len(s) % 2 == 0 and all(c in ALPHABET for c in s), "invalid encoding")
    return [64 * ALPHABET.index(s[i]) + ALPHABET.index(s[i+1])
            for i in range(0, len(s), 2)]

def check(source):
    cut_dict = json.loads(re.search(r"def cutDict : Array Nat := #(\[[^\n]+\])", source)[1])
    tree = json.loads(re.search(r"def preorder : List Int := (\[[^\n]+\])", source)[1])
    packed = re.findall(r'"([A-Za-z0-9+/]+)"',
                       source.split("def packedRows : List String := [", 1)[1].split("\n]", 1)[0])
    require(len(packed) == 49 and len(tree) == 97, "unexpected tree size")
    require(len(cut_dict) == len(set(cut_dict)), "duplicate dictionary entry")
    require(all(0 < s < U for s in cut_dict), "invalid cut")
    ss = [mask_of(lambda a, i=i: (a >> i) & 1) for i in range(4)]
    ds = [U ^ (ss[i] | ss[j]) for i, j in combinations(range(4), 2)]
    es = [ss[i] | (ss[j] & ss[k]) for i in range(4)
          for j, k in combinations([l for l in range(4) if l != i], 2)]
    known = ss + ds + es + [mask_of(lambda a: a.bit_count() >= 3)]
    seen = set()
    rows = 0

    def visit(pos, path):
        nonlocal rows
        require(pos < len(tree), "truncated tree")
        q = tree[pos]
        if q > 0:
            require(0 < q < U, "invalid split")
            end_left = visit(pos + 1, path + [q])
            return visit(end_left, path + [U-q])
        idx = -q - 1
        require(0 <= idx < len(packed) and idx not in seen, "invalid/duplicate leaf")
        seen.add(idx)
        d, B, *rest = decode(packed[idx])
        require(len(rest) >= 4 and len(rest[4:]) % 2 == 0, "invalid certificate")
        z = rest[:4]
        codes, weights = rest[4::2], rest[5::2]
        require(d > 0 and 5*B >= 4*d, f"invalid bound at leaf {idx}")
        require(all(0 <= code//3 < len(cut_dict) for code in codes), "bad dictionary index")
        terms = [(code % 3, cut_dict[code//3], w) for code, w in zip(codes, weights)]
        rows += len(terms)
        for t, s, w in terms:
            require(w > 0 and (s in path or any((s & k) == s for k in known)),
                    f"unjustified cut {s} at leaf {idx}")
        for a in range(1, 16):
            size = sum(w*(-2*bit(s,a) if t == 0 else
                          0 if t == 1 else 1-2*bit(s,a))
                       for t,s,w in terms)
            mass = (sum(-2*w*bit(s,a) for t,s,w in terms if t == 1)
                    + 2*sum(v*bit(s,a) for v,s in zip(z,ss)))
            require(size <= -B and mass <= 2*d, f"size/mass coefficient {idx},{a}")
        for a,b in combinations(range(1,16), 2):
            edge = (sum(2*w*(bit(s,a)^bit(s,b)) for t,s,w in terms if t < 2)
                    - 2*sum(v*(bit(s,a)^bit(s,b)) for v,s in zip(z,ss)))
            require(edge <= 0, f"edge coefficient {idx},{a},{b}")
        return pos+1

    require(visit(0, []) == len(tree) and seen == set(range(49)), "incomplete tree")
    require(rows == 1141, "unexpected inequality count")
    return {"branches": 48, "leaves": len(seen), "coefficient_checks": 135*len(seen),
            "nonnegative_row_weights": rows, "status": "PASS"}

if __name__ == "__main__":
    path = (Path(sys.argv[1]) if len(sys.argv)>1 else
            Path(__file__).resolve().parents[1] / "formal/CheegerFourSharpDirector.lean")
    raw = path.read_bytes()
    print(json.dumps({"sha256": hashlib.sha256(raw).hexdigest(),
                      **check(raw.decode("utf-8"))}, sort_keys=True))
