#!/usr/bin/env python3
"""Exact finite diagnostics for the short strategies in the two manuscripts.

These are local certificates, not an enumeration of all graphs and not a
replacement for the generic proofs. Every tested graph is built explicitly;
claw, independent-set, and induced-C5 predicates inspect vertex subsets.
The C6 strategy is checked on every feasible ordered attachment triple.
The generic claw trap is checked on every graph of order four.
"""
from itertools import combinations, permutations
from pathlib import Path
import hashlib
import json


def graph(n, edges=()):
    a = [0] * n
    for u, v in edges:
        assert u != v
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def cycle(n):
    return graph(n, [(i, (i + 1) % n) for i in range(n)])


def add(a, mask):
    b = a[:] + [mask]
    for i in range(len(a)):
        if mask >> i & 1:
            b[i] |= 1 << len(a)
    return b


def independent(a, vertices):
    mask = sum(1 << x for x in vertices)
    return all(not (a[x] & mask) for x in vertices)


def claw_free(a):
    for center, neighbors in enumerate(a):
        nv = [i for i in range(len(a)) if neighbors >> i & 1]
        for leaves in combinations(nv, 3):
            if independent(a, leaves):
                return False
    return True


def alpha_at_most_three(a):
    return all(not independent(a, q) for q in combinations(range(len(a)), 4))


def c5_free(a):
    for five in combinations(range(len(a)), 5):
        mask = sum(1 << x for x in five)
        if all((a[x] & mask).bit_count() == 2 for x in five):
            return False
    return True


def closed(a, x):
    return a[x] | (1 << x)


def safe(a, robber, cops):
    return all(not (closed(a, c) >> robber & 1) for c in cops)


def legal_move(a, old, new):
    return all(closed(a, x) >> y & 1 for x, y in zip(old, new))


def trap(a, robber, pair):
    x, z = pair
    assert x != z and not (a[x] >> z & 1)
    assert a[robber] >> x & 1 and a[robber] >> z & 1
    assert not (closed(a, robber) & ~(closed(a, x) | closed(a, z)))


def check_claw_trap():
    edges = list(combinations(range(4), 2))
    graphs = instances = 0
    for mask in range(1 << len(edges)):
        a = graph(4, [e for i, e in enumerate(edges) if mask >> i & 1])
        if not claw_free(a):
            continue
        graphs += 1
        for x, y, z in permutations(range(4), 3):
            if a[y] >> x & 1 and a[y] >> z & 1 and not (a[x] >> z & 1):
                trap(a, y, (x, z))
                instances += 1
    return {"graphs_checked": graphs, "ordered_induced_path_instances": instances}


def check_star_comparability():
    # Center 0, leaves 1,2,3, adjacent anti-center vertices 4,5.
    base = graph(4, [(0, 1), (0, 2), (0, 3)])
    feasible = strict_responses = 0
    for rmask in range(1, 8):
        for smask in range(1, 8):
            a = add(add(base, rmask << 1), (smask << 1) | (1 << 4))
            if not c5_free(a):
                continue
            feasible += 1
            assert (rmask & ~smask) == 0 or (smask & ~rmask) == 0
            for b in range(3):
                if rmask >> b & 1 and not (smask >> b & 1):
                    assert smask != rmask and not (smask & ~rmask)
                    strict_responses += 1
    return {"attachment_pairs": 49, "C5_free_pairs": feasible,
            "threatened_leaf_strict_descent_instances": strict_responses}


def check_six_cycle():
    base = cycle(6)
    allowed = [m for m in range(1, 64) if claw_free(add(base, m))]
    safe_initial = [m for m in allowed if not (m & ((1 << 0) | (1 << 3)))]
    assert safe_initial == [6, 48, 54]
    a = add(base, 54)
    assert legal_move(a, (0, 3), (1, 4))
    trap(a, 6, (1, 4))
    # The two single-pair branches are equivalent by rotation through 3.
    rmask = 6
    initial = add(base, rmask)
    assert legal_move(initial, (0, 3), (1, 3))
    assert not safe(initial, 6, (1, 3))  # passing is not safe
    second = immediate = delayed = third = final_left = final_right = 0
    witness_rows = []
    for smask in range(1, 64):
        a = add(initial, smask | (1 << 6))
        if not claw_free(a) or not safe(a, 7, (1, 3)):
            continue
        second += 1
        assert not (smask & ((1 << 1) | (1 << 2) | (1 << 3)))
        # A safe response cannot be on C or remain at r.
        assert all(not safe(a, v, (1, 3)) for v in range(7) if closed(a, 6) >> v & 1)
        if smask >> 4 & 1:
            assert legal_move(a, (1, 3), (6, 4))
            trap(a, 7, (6, 4))
            immediate += 1
            witness_rows.append({"s_cycle_mask": smask, "branch": "trap_r_4"})
            continue
        delayed += 1
        assert smask == 33
        assert legal_move(a, (1, 3), (0, 2))
        assert all(not safe(a, v, (0, 2)) for v in range(8) if closed(a, 7) >> v & 1)
        for tmask in range(1, 64):
            for rt in (0, 1):
                b = add(a, tmask | (1 << 7) | (rt << 6))
                if not claw_free(b) or not safe(b, 8, (0, 2)):
                    continue
                third += 1
                assert rt == 1
                assert not (tmask & 7)
                assert tmask & ((1 << 3) | (1 << 5))
                if tmask >> 3 & 1:
                    new = (7, 3)
                    final_left += 1
                else:
                    new = (5, 6)
                    final_right += 1
                assert legal_move(b, (0, 2), new)
                trap(b, 8, new)
                witness_rows.append({"s_cycle_mask": smask, "t_cycle_mask": tmask,
                                     "rt_edge": rt, "trap_positions": new})
    return {"allowed_single_vertex_attachments": len(allowed),
            "safe_initial_cycle_masks": safe_initial,
            "safe_second_positions": second,
            "immediate_second_traps": immediate, "delayed_second_positions": delayed,
            "safe_third_positions": third,
            "final_s_3_traps": final_left, "final_5_r_traps": final_right,
            "complete_branch_witnesses": witness_rows}


def check_seven_cycle():
    base = cycle(7)
    good = []
    for mask in range(128):
        a = add(base, mask)
        if claw_free(a) and c5_free(a) and alpha_at_most_three(a):
            good.append(mask)
    expected = sorted({sum(1 << ((i + j) % 7) for j in range(length))
                       for i in range(7) for length in (3, 4)})
    assert good == expected
    safe_masks = []
    for mask in good:
        a = add(base, mask)
        assert legal_move(a, (0, 3), (6, 4))
        for r in range(8):
            if safe(a, r, (0, 3)):
                trap(a, r, (6, 4))
                if r == 7:
                    safe_masks.append(mask)
    assert safe_masks == [112]
    return {"all_attachment_masks_checked": 128, "admissible_masks": good,
            "admissible_mask_count": len(good), "safe_outside_masks": safe_masks,
            "safe_cycle_vertex": 5}


def main():
    result = {
        "status": "PASS",
        "scope": "exact local strategy diagnostics; not a graph-class enumeration or formal proof",
        "claw_trap": check_claw_trap(),
        "star": check_star_comparability(),
        "C6": check_six_cycle(),
        "C7": check_seven_cycle(),
    }
    here = Path(__file__).resolve().parent.parent / "im-results"
    result["manuscript_sha256"] = {
        p: hashlib.sha256((here / p).read_bytes()).hexdigest()
        for p in ("two-cops-perfect-alpha-three-agent77.md", "c5-free-alpha-three-agent77.md")}
    text = json.dumps(result, indent=2, sort_keys=True) + "\n"
    (here / "local-strategy-diagnostics-agent77.json").write_text(text)
    print(text, end="")


if __name__ == "__main__":
    main()
