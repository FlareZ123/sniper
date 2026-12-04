"""Exact trace certificates for Agent14's two new rooted module profiles.

Generate: python zir_refined_profiles_agent14.py
Verify:   python zir_refined_profiles_agent14.py --verify PATH

Only finite modules of orders 10 and 13 are enumerated. The all-order
construction uses the analytic heavy-branch argument in the accompanying note.
"""
import argparse
import itertools
import json
from pathlib import Path


def cycle(start, length):
    return [(start+i, start+(i+1) % length) for i in range(length)]


MODULES = [
    dict(name="two_C5_bridge", n=10, root=0, a=4, c=3,
         edges=cycle(0, 5)+cycle(5, 5)+[(0, 5)]),
    dict(name="C3_C5_C5", n=13, root=8, a=5, c=4,
         edges=cycle(0, 3)+cycle(3, 5)+cycle(8, 5)+[(0, 3), (3, 8)]),
]


def masks(vertices, size):
    for ss in itertools.combinations(vertices, size):
        yield sum(1 << v for v in ss)


def adjacency(module):
    adj = [0]*module["n"]
    for u, v in module["edges"]:
        assert u != v
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    return adj


def closure_trace(adj, root, initial, target=None):
    blue, trace = initial, []
    while True:
        if target is not None and blue >> target & 1:
            return blue, trace
        before = blue
        for u, nb in enumerate(adj):
            if u == root or not (blue >> u & 1):
                continue
            white = nb & ~blue
            if white and white & (white-1) == 0:
                v = white.bit_length()-1
                blue |= white
                trace.append([u, v])
                if target == v:
                    return blue, trace
        if blue == before:
            return blue, trace


def irredundant(adj, root, seeds, fixed=0):
    return all(not (closure_trace(adj, root, (seeds ^ (1 << v)) | fixed)[0] >> v & 1)
               for v in range(len(adj)) if seeds >> v & 1)


def generate(module):
    adj, root = adjacency(module), module["root"]
    n, acap, ccap = module["n"], module["a"], module["c"]
    out = dict(module, a_cases=[], c_cases=[])
    out["a_witness"] = next(s for s in masks(range(n), acap) if irredundant(adj, root, s))
    out["c_witness"] = next(s for s in masks([v for v in range(n) if v != root], ccap)
                            if not (closure_trace(adj, root, s)[0] >> root & 1)
                            and irredundant(adj, root, s, 1 << root))
    for s in masks(range(n), acap+1):
        for v in range(n):
            if s >> v & 1:
                end, trace = closure_trace(adj, root, s ^ (1 << v), v)
                if end >> v & 1:
                    out["a_cases"].append(dict(seeds=s, target=v, trace=trace))
                    break
        else:
            raise AssertionError((module["name"], "a cap fails", s))
    for s in masks([v for v in range(n) if v != root], ccap+1):
        end, trace = closure_trace(adj, root, s, root)
        if end >> root & 1:
            out["c_cases"].append(dict(seeds=s, kind="forces_root", target=root, trace=trace))
            continue
        for v in range(n):
            if s >> v & 1:
                end, trace = closure_trace(adj, root, (s ^ (1 << v)) | (1 << root), v)
                if end >> v & 1:
                    out["c_cases"].append(dict(seeds=s, kind="redundant_with_root", target=v, trace=trace))
                    break
        else:
            raise AssertionError((module["name"], "c cap fails", s))
    return out


def check_trace(adj, root, initial, target, trace):
    blue = initial
    assert not (blue >> target & 1)
    for u, v in trace:
        assert u != root and blue >> u & 1
        assert not (blue >> v & 1)
        assert adj[u] & ~blue == 1 << v
        blue |= 1 << v
    assert blue >> target & 1


def verify(module):
    adj, root = adjacency(module), module["root"]
    n, acap, ccap = module["n"], module["a"], module["c"]
    # Verify the graph is a valid attachable rooted module.
    assert all(v == root or adj[v].bit_count() >= 2 for v in range(n))
    seen = 1 << root
    while True:
        expanded = seen
        for v in range(n):
            if seen >> v & 1:
                expanded |= adj[v]
        if expanded == seen:
            break
        seen = expanded
    assert seen == (1 << n)-1
    wa, wc = module["a_witness"], module["c_witness"]
    assert wa.bit_count() == acap and irredundant(adj, root, wa)
    assert wc.bit_count() == ccap and not (wc >> root & 1)
    assert not (closure_trace(adj, root, wc)[0] >> root & 1)
    assert irredundant(adj, root, wc, 1 << root)
    acases, ccases = module["a_cases"], module["c_cases"]
    assert len({r["seeds"] for r in acases}) == len(acases)
    assert len({r["seeds"] for r in ccases}) == len(ccases)
    assert {r["seeds"] for r in acases} == set(masks(range(n), acap+1))
    assert {r["seeds"] for r in ccases} == set(masks([v for v in range(n) if v != root], ccap+1))
    for r in acases:
        assert r["seeds"] >> r["target"] & 1
        check_trace(adj, root, r["seeds"] ^ (1 << r["target"]), r["target"], r["trace"])
    for r in ccases:
        if r["kind"] == "forces_root":
            assert r["target"] == root
            initial = r["seeds"]
        else:
            assert r["kind"] == "redundant_with_root" and r["seeds"] >> r["target"] & 1
            initial = (r["seeds"] ^ (1 << r["target"])) | (1 << root)
        check_trace(adj, root, initial, r["target"], r["trace"])
    return dict(name=module["name"], n=n, root=root, a=acap, c=ccap,
                a_cases=len(acases), c_cases=len(ccases), status="PASS")


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--verify", type=Path)
    p.add_argument("--output", type=Path, default=Path(__file__).with_suffix(".json"))
    args = p.parse_args()
    if args.verify:
        payload = json.loads(args.verify.read_text())
    else:
        payload = dict(schema="rooted-ZIR-force-traces-v1", modules=[generate(m) for m in MODULES])
        args.output.write_text(json.dumps(payload, separators=(",", ":"))+"\n")
    assert payload["schema"] == "rooted-ZIR-force-traces-v1"
    print(json.dumps([verify(m) for m in payload["modules"]], indent=2))


if __name__ == "__main__":
    main()
