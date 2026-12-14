#!/usr/bin/env python3
"""Independent verifier for IRX1 exact-cover refutation trees."""
import gzip, struct, sys

def verify(path):
    with (gzip.open(path, "rb") if path.endswith(".gz") else open(path, "rb")) as f:
        raw = f.read()
    assert raw[:4] == b"IRX1", path
    n, row_count = struct.unpack_from("<HH", raw, 4)
    expected_nodes = struct.unpack_from("<Q", raw, 8)[0]
    rows, by_point = [], [[] for _ in range(n + 1)]
    for d in range(2, n + 1):
        for a in range(1, d + 1):
            points = tuple(range(a, n + 1, d))
            if 4 <= len(points) <= 9:
                row_id = len(rows)
                mask = sum(1 << (x - 1) for x in points)
                rows.append((d, a, points, mask))
                for x in points:
                    by_point[x].append(row_id)
    assert len(rows) == row_count, (n, len(rows), row_count)
    pos, visited, used = 16, 0, set()
    full = (1 << n) - 1
    def get8():
        nonlocal pos
        v = raw[pos]; pos += 1
        return v
    def get16():
        nonlocal pos
        v = struct.unpack_from("<H", raw, pos)[0]; pos += 2
        return v
    def visit(covered):
        nonlocal visited
        visited += 1
        point, count = get8(), get16()
        assert covered != full, (n, visited, "completed cover in refutation tree")
        chosen, candidates = None, []
        for x in range(1, n + 1):
            if (covered >> (x - 1)) & 1:
                continue
            available = []
            for rid in by_point[x]:
                d, a, pts, mask = rows[rid]
                if d not in used and not (covered & mask):
                    available.append(rid)
            if not available:
                chosen, candidates = x, []
                break
            if chosen is None or len(available) < len(candidates):
                chosen, candidates = x, available
                if len(candidates) == 1:
                    break
        candidates.sort(key=lambda rid: (-len(rows[rid][2]), rows[rid][0], rows[rid][1]))
        assert point == chosen, (n, visited, point, chosen)
        assert count == len(candidates), (n, visited, count, len(candidates))
        for rid in candidates:
            stored = get16()
            assert stored == rid, (n, visited, stored, rid)
            d, a, pts, mask = rows[rid]
            used.add(d); visit(covered | mask); used.remove(d)
    visit(0)
    assert pos == len(raw), (n, pos, len(raw), "trailing bytes")
    assert visited == expected_nodes, (n, visited, expected_nodes)
    print(f"{n}: PASS; rows={row_count}; nodes={visited}; bytes={len(raw)}")

if __name__ == "__main__":
    for filename in sys.argv[1:]:
        verify(filename)
