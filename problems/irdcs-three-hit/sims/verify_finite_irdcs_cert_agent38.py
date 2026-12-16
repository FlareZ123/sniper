#!/usr/bin/env python3
"""Independent verifier for IRX1 exact-cover refutation trees."""
import gzip, struct, sys

def verify(path):
    with (gzip.open(path, "rb") if path.endswith(".gz") else open(path, "rb")) as f:
        raw = f.read()
    assert raw[:4] == b"IRX1", path
    n, row_count = struct.unpack_from("<HH", raw, 4)
    expected_nodes = struct.unpack_from("<Q", raw, 8)[0]
    rows, by_point, by_modulus = [], [[] for _ in range(n + 1)], [[] for _ in range(n + 1)]
    for d in range(2, n + 1):
        for a in range(1, d + 1):
            points = tuple(range(a, n + 1, d))
            if 4 <= len(points) <= 9:
                row_id = len(rows)
                mask = sum(1 << (x - 1) for x in points)
                rows.append((d, a, points, mask))
                by_modulus[d].append(row_id)
                for x in points:
                    by_point[x].append(row_id)
    assert len(rows) == row_count, (n, len(rows), row_count)
    active, covered = bytearray([1]) * row_count, bytearray(n + 1)
    position, visited = 16, 0
    full = (1 << n) - 1

    def get8():
        nonlocal position
        value = raw[position]; position += 1
        return value

    def get16():
        nonlocal position
        value = struct.unpack_from("<H", raw, position)[0]; position += 2
        return value

    def visit(covered_mask):
        nonlocal visited
        visited += 1
        point, count = get8(), get16()
        assert covered_mask != full, (n, visited, "completed cover in refutation tree")
        chosen, best, candidates = -1, 10**9, []
        for x in range(1, n + 1):
            if covered[x]:
                continue
            available_count = sum(active[rid] for rid in by_point[x])
            if available_count < best:
                best, chosen = available_count, x
                if best == 0:
                    break
                if best == 1:
                    candidates = [rid for rid in by_point[x] if active[rid]]
                    break
        if best > 0 and not candidates:
            candidates = [rid for rid in by_point[chosen] if active[rid]]
        candidates.sort(key=lambda rid: (-len(rows[rid][2]), rows[rid][0], rows[rid][1]))
        assert point == chosen, (n, visited, point, chosen)
        assert count == len(candidates), (n, visited, count, len(candidates))
        for expected_id in candidates:
            stored_id = get16()
            assert stored_id == expected_id, (n, visited, stored_id, expected_id)
            d, a, points, row_mask = rows[expected_id]
            changed = []
            for rid in by_modulus[d]:
                if active[rid]:
                    active[rid] = 0; changed.append(rid)
            for x in points:
                covered[x] = 1
                for rid in by_point[x]:
                    if active[rid]:
                        active[rid] = 0; changed.append(rid)
            visit(covered_mask | row_mask)
            for x in points:
                covered[x] = 0
            for rid in changed:
                active[rid] = 1

    visit(0)
    assert position == len(raw), (n, position, len(raw), "trailing bytes")
    assert visited == expected_nodes, (n, visited, expected_nodes)
    print(f"{n}: PASS; rows={row_count}; nodes={visited}; bytes={len(raw)}")

if __name__ == "__main__":
    for filename in sys.argv[1:]:
        verify(filename)
