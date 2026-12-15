#!/usr/bin/env python3
"""Negative controls and deterministic-output gate for the defense certificate."""
import hashlib
import sys
from pathlib import Path
from check_affine_mb_dag import parse, check, affine_image, flats

EXPECTED = "5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e"


def reject(nodes, label):
    try:
        check(nodes)
    except ValueError:
        print(f"PASS rejected {label}")
        return
    raise AssertionError(f"checker accepted corruption: {label}")


def main():
    path = Path(sys.argv[1])
    if hashlib.sha256(path.read_bytes()).hexdigest() != EXPECTED:
        raise AssertionError("deterministic certificate SHA-256 mismatch")
    nodes = parse(path)
    counts, edges = check(nodes)
    if (len(nodes), edges, counts["T"], counts["M"], counts["B"]) != (124543, 423282, 838, 33899, 89806):
        raise AssertionError("certificate totals mismatch")
    root_tag, root_moves = nodes[0]
    broken = dict(nodes)
    broken[0] = (root_tag, root_moves[:-1])
    reject(broken, "omitted Maker move")
    broken = dict(nodes)
    p, trans = root_moves[0]
    broken[0] = (root_tag, ((p, 0),) + root_moves[1:])
    reject(broken, "singular affine map")
    broken = dict(nodes)
    broken[0] = ("T", ())
    reject(broken, "false terminal")
    child = affine_image(1 << p, 0, trans)
    broken = dict(nodes)
    del broken[child]
    reject(broken, "missing child")
    broken = dict(nodes)
    broken[child] = ("B", ())
    reject(broken, "missing Breaker reply")
    broken = dict(nodes)
    broken[0] = ("B", root_moves)
    reject(broken, "wrong player")
    if len(flats()) != 620:
        raise AssertionError("flat count")
    print("ALL NEGATIVE CONTROLS PASS")


if __name__ == "__main__":
    main()
