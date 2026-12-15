#!/usr/bin/env python3
import sys

def verify(path, kind):
    seen = set()
    count = 0
    for line_no, line in enumerate(open(path), 1):
        a = list(map(int, line.split()))
        assert len(a) >= 5, (path, line_no)
        n, r0, r1, r2, b = a[:5]
        assert len(a) == 5 + 3*n, (path, line_no, len(a), n)
        U = [tuple(a[5+3*i:8+3*i]) for i in range(n)]
        assert len(set(U)) == n
        assert len({sum(v) for v in U}) == 1
        assert all(min(x[j] for x in U) == 0 for j in range(3))
        rights = {}
        for v in U:
            for j in range(3):
                w = tuple(v[k] + (k == j) for k in range(3))
                oldmask = rights.get(w, 0)
                assert not (oldmask & (1 << j)), (path, line_no, w, j)
                rights[w] = oldmask | (1 << j)
        rr = [0, 0, 0]
        bb = 0
        private = {}
        for w, mask in rights.items():
            d = mask.bit_count()
            if d == 1:
                j = (mask & -mask).bit_length() - 1
                u = tuple(w[k] - (k == j) for k in range(3))
                private[u] = private.get(u, 0) + 1
            elif d == 2:
                rr[{3:0, 5:1, 6:2}[mask]] += 1
            else:
                assert d == 3
                bb += 1
        assert max(private.values(), default=0) <= 1, (path, line_no)
        assert (r0, r1, r2, b) == (*rr, bb), (path, line_no, (r0,r1,r2,b), (*rr,bb))
        r = (r0, r1, r2)
        assert sum(r) + b < n
        assert 2*n <= 2*sum(r) + 3*b
        if kind == "small":
            assert n <= 12 and min(r) >= 1
        elif kind == "row1":
            assert n <= 27 and min(r) == 1 and 2*sum(r)+b <= 22
        elif kind == "row2":
            assert n <= 17 and min(r) == 2 and max(r) <= 7 and 2*sum(r)+b <= 22
        else:
            raise AssertionError(kind)
        # Reconstruct the full difference graph and check connectedness.
        S = set(U)
        todo = [U[0]]
        reached = {U[0]}
        for v in todo:
            for i in range(3):
                for j in range(3):
                    if i == j:
                        continue
                    w = list(v)
                    w[i] += 1
                    w[j] -= 1
                    w = tuple(w)
                    if w in S and w not in reached:
                        reached.add(w)
                        todo.append(w)
        assert len(reached) == n, (path, line_no, n, len(reached))
        shape = (tuple(a[:5]), tuple(sorted(U)))
        assert shape not in seen, (path, line_no, "duplicate oriented shape")
        seen.add(shape)
        count += 1
    print(f"{kind}: {count} independently checked records")
    return seen

if __name__ == "__main__":
    assert len(sys.argv) == 4
    a = verify(sys.argv[1], "small")
    b = verify(sys.argv[2], "row1")
    c = verify(sys.argv[3], "row2")
    assert (len(a), len(b), len(c)) == (1067, 6927, 6464)
    assert (len(a & b), len(a & c), len(b & c)) == (662, 387, 0)
    assert len(a | b | c) == 13409
    print(f"raw library records: {len(a)+len(b)+len(c)}")
    print(f"distinct library records: {len(a | b | c)}")
