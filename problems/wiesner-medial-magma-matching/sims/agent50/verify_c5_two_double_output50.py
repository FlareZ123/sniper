from collections import Counter
from pathlib import Path
import sys

EXPECTED = [1382, 1385, 1395, 1401, 1402, 1407, 1412, 1417, 1418, 1442, 1455, 1456]
EXPECTED_ROWS = {1382: 593, 1385: 542, 1395: 519, 1401: 766, 1402: 762, 1407: 724, 1412: 770, 1417: 582, 1418: 582, 1442: 790, 1455: 742, 1456: 742}
DOUBLE_COLOUR = {1382: 5, 1385: 5, 1395: 6, 1401: 4, 1402: 4, 1407: 4, 1412: 4, 1417: 6, 1418: 6, 1442: 3, 1455: 3, 1456: 3}

def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for x in range(n + 1):
        for tail in compositions(n - x, k - 1):
            yield (x,) + tail

def main(path, shard):
    if not 0 <= shard < len(EXPECTED):
        raise SystemExit(f"invalid shard: {shard}")
    rows = [line.split() for line in Path(path).read_text().splitlines() if line.strip()]
    support_id = EXPECTED[shard]
    assert len(rows) == 12, (len(rows), support_id)
    assert len({int(row[0]) for row in rows}) == 12, "duplicate or missing global allocation index"
    assert all(len(row) >= 14 for row in rows), "truncated matcher output"

    expected_ids = []
    expected_meta = []
    expected_dd = 2 << (2 * DOUBLE_COLOUR[support_id])
    for w in (0, 5, 6, 7):
        base = [0] * 8
        base[0] = 1
        if w == 0:
            base[0] += 6 - 4 + 1
        else:
            base[w] += 6 - 2
        slack = 5 - sum(base)
        assert slack >= 0
        for deficit in range(slack + 1):
            for extra in compositions(slack - deficit, 8):
                costs = [base[z] + extra[z] for z in range(8)]
                assert sum(costs) + deficit == 5
                expected_ids.append(deficit * 6**8 + sum(costs[z] * 6**z for z in range(8)))
                expected_meta.append((w, deficit, costs))
    assert len(expected_ids) == 12 and len(set(expected_ids)) == 12

    observed_ids = []
    counts = Counter()
    for allocation_index, row in enumerate(rows):
        j, i, dd, w, ident = map(int, row[:5])
        status = row[5]
        assert i == support_id, (i, support_id)
        assert dd == expected_dd, (dd, expected_dd)
        assert w == expected_meta[allocation_index][0], (w, expected_meta[allocation_index][0])
        assert j == shard * 12 + len(observed_ids), (j, shard, observed_ids)
        assert status in {"EXCLUDE", "PASS", "UNKNOWN"}, status
        candidate_count, nodes, matchfail, pairfail, slotfail, packfail, paircache, row_domain = map(int, row[6:14])
        assert min(candidate_count, nodes, matchfail, pairfail, slotfail, packfail, paircache) >= 0
        assert row_domain == EXPECTED_ROWS[support_id], (row_domain, EXPECTED_ROWS[support_id])
        if status == "PASS":
            witness = row[14:]
            assert len(witness) == 11, ("PASS without eleven selected rows", len(witness))
            parsed = [tuple(map(int, item.split(":"))) for item in witness]
            assert all(len(item) in (4, 5) for item in parsed)
            if all(len(item) == 5 for item in parsed):
                masks, tags, roles, restored, deltas = zip(*parsed)
                tag_union = 0
                for tag in tags:
                    assert tag in (0, 1, 2), "a row may carry at most one of the two group tags"
                    assert not (tag_union & tag), "two rows reuse a double-group tag"
                    tag_union |= tag
                assert tag_union == 3, "the two distinct double-group tags are not both used"
            else:
                masks, roles, restored, deltas = zip(*parsed)
            assert all(0 <= mask < (1 << 14) for mask in masks)
            assert all(0 <= role <= 8 for role in roles)
            assert all(flag in (0, 1) for flag in restored)
            assert all(delta >= 0 for delta in deltas)
            nonempty = [mask for mask in masks if mask]
            union = 0
            for mask in nonempty:
                assert not (union & mask), "selected physical rows overlap in arc masks"
                union |= mask
            assert union == (1 << 14) - 1, "selected rows do not cover all fourteen arcs"
            assert len(nonempty) == len(set(nonempty))
            assert masks.count(0) <= 3
            assert sum(restored) == 1, "each allocation must use exactly one restoration"
            assert sum(deltas) == 2 * (ident // (6**8)), "row deficits do not sum to twice pair-deficit budget"
            assert all(roles.count(role) <= 1 for role in range(8)), "a forced role was selected more than once"
        else:
            assert len(row) == 14, ("non-PASS row has witness fields", status, len(row))
        observed_ids.append(ident)
        counts[status] += 1

    assert observed_ids == expected_ids, (observed_ids, expected_ids)
    assert counts["UNKNOWN"] == 0, counts
    print(f"support {support_id}: {dict(counts)}; all 12 exact cost/deficit allocations present once")
    if counts["PASS"]:
        print("PASS denotes a necessary-condition relaxation survivor, not a literal magma witness.")
    else:
        print("All 12 cost/deficit allocations are excluded by the rank-first necessary condition.")

if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: verify.py output.txt shard")
    main(sys.argv[1], int(sys.argv[2]))
