#!/usr/bin/env python3
"""Independent exact pursuit diagnostic for Agent54. Standard library only.

No author code or certificates are imported. Graph generation exhausts connected
unlabeled graphs through order seven by connected vertex augmentation; every
connected graph has a non-cut vertex, so induction is complete. Canonicalization
enumerates exactly the permutations consistent with sorted vertex degrees.

The game solver uses labeled cops and explicit turn states. Cops move first after
the robber chooses its start, all players may stay, cops move simultaneously, and
collision at either turn is capture. Least fixed-point retrograde reachability is
exact on this finite perfect-information game. Robber-turn states are winning
only when every legal robber successor is winning; cop-turn states are winning
when at least one joint cop move is winning. Unmarked states are robber safety
states. This computation is corroboration, not a proof premise for all graphs.
"""

from collections import defaultdict, deque
from itertools import combinations, permutations, product
from pathlib import Path
import hashlib
import json
import platform
import time


def graph_from_key(n, key):
    a = [0] * n
    b = 0
    for i in range(n):
        for j in range(i + 1, n):
            if key >> b & 1:
                a[i] |= 1 << j
                a[j] |= 1 << i
            b += 1
    return tuple(a)


def graph_key(a):
    key = 0
    b = 0
    for i in range(len(a)):
        for j in range(i + 1, len(a)):
            key |= ((a[i] >> j) & 1) << b
            b += 1
    return key


def canonical_key(a):
    groups = defaultdict(list)
    for i, mask in enumerate(a):
        groups[mask.bit_count()].append(i)
    blocks = [tuple(permutations(groups[d])) for d in sorted(groups)]
    best = None
    for parts in product(*blocks):
        p = sum(parts, ())
        key = 0
        b = 0
        for i in range(len(a)):
            row = a[p[i]]
            for j in range(i + 1, len(a)):
                key |= ((row >> p[j]) & 1) << b
                b += 1
        if best is None or key < best:
            best = key
    return best


def connected_atlas(max_order=7):
    """Exactly one canonical representative of each connected isomorphism class."""
    previous = {0}
    yield 1, [(0,)]
    for n in range(2, max_order + 1):
        current = set()
        for key in previous:
            old = graph_from_key(n - 1, key)
            for neighbors in range(1, 1 << (n - 1)):
                a = list(old) + [neighbors]
                for v in range(n - 1):
                    if neighbors >> v & 1:
                        a[v] |= 1 << (n - 1)
                current.add(canonical_key(a))
        previous = current
        yield n, [graph_from_key(n, key) for key in sorted(current)]


def alpha_at_most_three(a):
    for vs in combinations(range(len(a)), 4):
        mask = sum(1 << x for x in vs)
        if all(a[x] & mask == 0 for x in vs):
            return False
    return True


def induced_cycle(a, length):
    for vs in combinations(range(len(a)), length):
        mask = sum(1 << v for v in vs)
        if any((a[v] & mask).bit_count() != 2 for v in vs):
            continue
        seen = 1 << vs[0]
        frontier = seen
        while frontier:
            x = (frontier & -frontier).bit_length() - 1
            frontier &= frontier - 1
            new = a[x] & mask & ~seen
            seen |= new
            frontier |= new
        if seen == mask:
            return vs
    return None


def claw_free(a):
    for row in a:
        ns = [i for i in range(len(a)) if row >> i & 1]
        for u, v, w in combinations(ns, 3):
            if not (a[u] >> v & 1 or a[u] >> w & 1 or a[v] >> w & 1):
                return False
    return True


def cop_game(a, cops=2):
    n = len(a)
    ns = [tuple(v for v in range(n) if (a[u] | (1 << u)) >> v & 1) for u in range(n)]
    configurations = list(product(range(n), repeat=cops))
    index = {x: i for i, x in enumerate(configurations)}
    states_per_turn = len(configurations) * n
    # state = turn * states_per_turn + cop_configuration * n + robber
    winning = bytearray(2 * states_per_turn)
    distance = [-1] * (2 * states_per_turn)
    remaining = [len(ns[r]) for _ in configurations for r in range(n)]
    cop_predecessors = [tuple(index[y] for y in product(*(ns[v] for v in x))) for x in configurations]
    q = deque()
    for c, places in enumerate(configurations):
        for r in set(places):
            for turn in (0, 1):
                state = turn * states_per_turn + c * n + r
                winning[state] = 1
                distance[state] = 0
                q.append(state)
    while q:
        s = q.popleft()
        turn, t = divmod(s, states_per_turn)
        c, r = divmod(t, n)
        if turn == 1:
            # Existential predecessors: cops can move to this winning state.
            for prev_c in cop_predecessors[c]:
                p = prev_c * n + r
                if not winning[p]:
                    winning[p] = 1
                    distance[p] = distance[s] + 1
                    q.append(p)
        else:
            # Universal predecessors: every robber response must be winning.
            for prev_r in ns[r]:
                flat = c * n + prev_r
                p = states_per_turn + flat
                if winning[p]:
                    continue
                remaining[flat] -= 1
                if remaining[flat] == 0:
                    winning[p] = 1
                    distance[p] = distance[s] + 1
                    q.append(p)
    starts = [c for c in range(len(configurations)) if all(winning[c * n + r] for r in range(n))]
    if not starts:
        return {"cop_win": False, "winning_states": sum(winning), "total_states": len(winning)}
    best = min(starts, key=lambda c: max(distance[c * n + r] for r in range(n)))
    return {"cop_win": True, "initial_cops": configurations[best],
            "max_capture_plies": max(distance[best * n + r] for r in range(n)),
            "winning_states": sum(winning), "total_states": len(winning)}


def make_cycle(k):
    return tuple((1 << ((i - 1) % k)) | (1 << ((i + 1) % k)) for i in range(k))


def make_petersen():
    a = [0] * 10
    for i in range(5):
        for u, v in [(i, (i + 1) % 5), (i, i + 5), (i + 5, (i + 2) % 5 + 5)]:
            a[u] |= 1 << v
            a[v] |= 1 << u
    return tuple(a)


def attachment_graph(k, masks, outside_edge=False):
    a = list(make_cycle(k)) + list(masks)
    for j, mask in enumerate(masks):
        for v in range(k):
            if mask >> v & 1:
                a[v] |= 1 << (k + j)
    if outside_edge:
        a[k] |= 1 << (k + 1)
        a[k + 1] |= 1 << k
    return tuple(a)


def main():
    started = time.monotonic()
    report = {"python": platform.python_version(), "independent_of_author_code": True,
              "scope": "Exact finite diagnostics; no all-graph theorem inferred", "failures": []}
    sanity = []
    for k in range(4, 10):
        a = make_cycle(k)
        one, two = cop_game(a, 1), cop_game(a, 2)
        assert not one["cop_win"] and two["cop_win"], (k, one, two)
        sanity.append({"graph": f"C{k}", "one_cop": False, "two_cops": True})
    p = cop_game(make_petersen(), 2)
    assert not p["cop_win"], p
    sanity.append({"graph": "Petersen", "two_cops": False})
    report["solver_sanity"] = sanity
    atlas_rows = []
    expected = [1, 1, 2, 6, 21, 112, 853]
    total_target = total_main = 0
    targets_hash = hashlib.sha256()
    for n, graphs in connected_atlas():
        assert len(graphs) == expected[n - 1], (n, len(graphs))
        row = {"order": n, "connected_unlabeled": len(graphs), "alpha_le3": 0,
               "alpha_le3_C5_free": 0, "alpha_le3_C5_C7_free": 0,
               "two_cop_wins": 0, "maximum_best_start_capture_plies": 0}
        for a in graphs:
            if not alpha_at_most_three(a):
                continue
            row["alpha_le3"] += 1
            if induced_cycle(a, 5):
                continue
            row["alpha_le3_C5_free"] += 1
            total_target += 1
            if not induced_cycle(a, 7):
                row["alpha_le3_C5_C7_free"] += 1
                total_main += 1
            ans = cop_game(a)
            targets_hash.update(f"{n}:{graph_key(a)}:{int(ans['cop_win'])}\n".encode())
            if not ans["cop_win"]:
                report["failures"].append({"family": "connected_atlas", "order": n, "adjacency": a})
            else:
                row["two_cop_wins"] += 1
                row["maximum_best_start_capture_plies"] = max(row["maximum_best_start_capture_plies"], ans["max_capture_plies"])
        atlas_rows.append(row)
        print(json.dumps({"atlas": row}), flush=True)
    report["atlas"] = atlas_rows
    report["atlas_target_total"] = total_target
    report["atlas_main_target_total"] = total_main
    report["atlas_target_result_sha256"] = targets_hash.hexdigest()
    local = []
    for k in (6, 7):
        feasible_masks = [m for m in range(1 << k)
                          if alpha_at_most_three(attachment_graph(k, [m]))
                          and claw_free(attachment_graph(k, [m]))
                          and not induced_cycle(attachment_graph(k, [m]), 5)]
        for extra in (0, 1, 2):
            candidates = []
            raw = 0
            if extra == 0:
                candidates = [make_cycle(k)]
                raw = 1
            elif extra == 1:
                candidates = [attachment_graph(k, [m]) for m in feasible_masks]
                raw = 1 << k
            else:
                # Both one-vertex induced subgraphs inherit every hypothesis.
                # Hence restricting each mask to feasible_masks is exhaustive.
                raw = (1 << k) * ((1 << k) + 1)
                for a, b in combinations(feasible_masks, 2):
                    candidates += [attachment_graph(k, [a, b], e) for e in (False, True)]
                for a in feasible_masks:
                    candidates += [attachment_graph(k, [a, a], e) for e in (False, True)]
                candidates = [a for a in candidates if alpha_at_most_three(a) and claw_free(a) and not induced_cycle(a, 5)]
            unique = {canonical_key(a): a for a in candidates}
            record = {"cycle_order": k, "outside_vertices": extra,
                      "raw_unordered_attachment_cases": raw,
                      "feasible_labeled_cases": len(candidates),
                      "feasible_isomorphism_classes": len(unique),
                      "one_vertex_feasible_masks": feasible_masks,
                      "two_cop_wins": 0, "maximum_best_start_capture_plies": 0}
            for key, a in unique.items():
                ans = cop_game(a)
                if not ans["cop_win"]:
                    report["failures"].append({"family": "cycle_attachments", "cycle": k, "adjacency": a})
                else:
                    record["two_cop_wins"] += 1
                    record["maximum_best_start_capture_plies"] = max(record["maximum_best_start_capture_plies"], ans["max_capture_plies"])
            local.append(record)
            print(json.dumps({"local": record}), flush=True)
    report["cycle_attachment_checks"] = local
    report["elapsed_seconds"] = round(time.monotonic() - started, 3)
    report["status"] = "PASS" if not report["failures"] else "FAIL"
    report["script_sha256"] = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    dest = Path(__file__).with_name("retrograde_cops54.json")
    dest.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"status": report["status"], "output": str(dest), "elapsed_seconds": report["elapsed_seconds"]}), flush=True)
    assert not report["failures"], report["failures"]


if __name__ == "__main__":
    main()
