"""Finite exact regressions; the dimension and polynomial proofs are in the manuscript."""
from itertools import combinations


def mul(q, a, b):
    if q == 2:
        return a & b
    assert q == 4
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & 4:
            a ^= 7  # x^2+x+1
    return z


def make_core(q, m):
    r = q**m
    coords = [tuple((x//q**j) % q for j in range(m)) for x in range(r)]
    if q == 2:
        even = sum(1 << j for j in range(0, m, 2))
        odd = even << 1
        sw = [((x & even) << 1) | ((x & odd) >> 1) for x in range(r)]
        def form(x, y):
            return (sw[x] & y).bit_count() & 1
    else:
        def form(x, y):
            a, b = coords[x], coords[y]
            z = 0
            for j in range(0, m, 2):
                z ^= mul(q, a[j], b[j+1]) ^ mul(q, a[j+1], b[j])
            return z
    rows = [0]*r
    for x in range(1, r):
        assert form(x, x) == 0
        rows[x] = sum(1 << y for y in range(1, r) if form(x, y) == 1)
        assert rows[x].bit_count() == r//q
        assert not (rows[x] >> x) & 1
    for x in range(1, r):
        for y in range(1, r):
            assert ((rows[x] >> y) & 1) == ((rows[y] >> x) & 1)
            if q == 2 and x != y:
                assert (rows[x] & rows[y]).bit_count() == r//4
    return rows


def make_graph(q, m, rows):
    r = q**m
    n = 2*q*r
    adj = [0]*n
    connectors = sum(1 << (i*r) for i in range(2*q))
    for i in range(2*q):
        side = i//q
        a = side*q
        other = (1-side)*q
        adj[i*r] = ((1 << r)-2) << (i*r)
        adj[i*r] |= 1 << ((i ^ 1)*r)
        adj[i*r] |= sum(1 << ((other+j)*r) for j in range(q))
        for x in range(1, r):
            cover = rows[x] | (1 << x)
            ns = sum(cover << ((a+j)*r) for j in range(q))
            adj[i*r+x] = (ns ^ (1 << (i*r+x))) | (1 << (i*r))
    assert all(v.bit_count() == r+q for v in adj)
    for u, row in enumerate(adj):
        assert not (row >> u) & 1
        while row:
            bit = row & -row
            row -= bit
            assert (adj[bit.bit_length()-1] >> u) & 1
    return adj, connectors


def union_neighbors(adj, bits):
    ans = 0
    while bits:
        bit = bits & -bits
        bits -= bit
        ans |= adj[bit.bit_length()-1]
    return ans


def connected(adj, alive):
    if not alive:
        return False
    reached = frontier = alive & -alive
    while frontier:
        frontier = union_neighbors(adj, frontier) & alive & ~reached
        reached |= frontier
    return reached == alive


def test(q, m):
    r = q**m
    rows = make_core(q, m)
    adj, connectors = make_graph(q, m, rows)
    n = len(adj)
    full = (1 << n)-1
    assert connected(adj, full)
    assert union_neighbors(adj, connectors) == full
    assert (2*q-1)*(r+q+1) < n
    assert (6*q-1)*(r+q+1) < 3*n or (q,m) == (2,4)
    assert not connected(adj, full ^ sum(1 << (i*r) for i in range(q)))
    labels = [a*q**j for j in [0,*range(2,m)] for a in range(1,q)]
    assert len(labels) == len(set(labels)) == (q-1)*(m-1)
    chosen = sum(1 << ((side*q+(j % q))*r+x)
                 for side in range(2) for j,x in enumerate(labels))
    assert chosen.bit_count() == 2*(q-1)*(m-1)
    assert union_neighbors(adj, chosen) | chosen == full
    assert connected(adj, full ^ chosen)
    if q == 2:
        for u in range(n):
            assert connected(adj, full ^ (1 << u))
    if q == 2 and m <= 6:
        # Every smaller label set fails to cover a layer, using monotonicity.
        full_labels = (1 << r)-2
        covers = [rows[x] | (1 << x) for x in range(1, r)]
        tested = 0
        for c in combinations(covers, m-2):
            v = 0
            for a in c:
                v |= a
            assert v != full_labels
            tested += 1
        print(f"q={q}, m={m}: {tested} smaller label sets rejected")
    print(f"q={q}, m={m}: n={n}, d={r+q}, TD={2*q}, OCD witness={chosen.bit_count()}")


if __name__ == '__main__':
    for q,m in [(2,4),(2,6),(2,8),(4,4)]:
        test(q,m)
