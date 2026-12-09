"""Exact small checks supporting the independent audit of Agent 8, Sections 1-5.

Standard-library only. These finite checks support, but do not replace, the
analytic arguments in the accompanying review. The six-vertex census checks
the partition obstruction only; it does not test Q-polynomiality or Schur
nonclosure.
"""
from itertools import product


def equitable(A, cells):
    n = len(A)
    owner = {v: i for i, cell in enumerate(cells) for v in cell}
    if len(owner) != n:
        return False
    for cell in cells:
        for target in cells:
            counts = {sum(A[v][w] for w in target) for v in cell}
            if len(counts) != 1:
                return False
    return True


def pairings(vertices):
    if not vertices:
        yield ()
        return
    a = vertices[0]
    for pos in range(1, len(vertices)):
        b = vertices[pos]
        rest = vertices[1:pos] + vertices[pos + 1:]
        for tail in pairings(rest):
            yield ((a, b),) + tail


def signed_quotient_witness(A):
    """Find F and a balanced sign eigenvector f with f(Fv)=-f(v).

    For representatives x_i of the F-orbits, the anti-invariant restriction is
    the symmetric signed quotient B_ij=A[x_i,x_j]-A[x_i,F(x_j)].
    """
    n = len(A)
    if n % 2:
        return None
    for pairs in pairings(tuple(range(n))):
        mate = list(range(n))
        for a, b in pairs:
            mate[a], mate[b] = b, a
        if not all(A[i][j] == A[mate[i]][mate[j]]
                   for i in range(n) for j in range(n)):
            continue
        reps = [a for a, _ in pairs]
        p = len(reps)
        B = [[A[reps[i]][reps[j]] - A[reps[i]][mate[reps[j]]]
              for j in range(p)] for i in range(p)]
        assert all(B[i][j] == B[j][i] for i in range(p) for j in range(p))
        for tail in product((1, -1), repeat=p - 1):
            s = (1,) + tail
            Bs = [sum(B[i][j] * s[j] for j in range(p)) for i in range(p)]
            lam = Bs[0] * s[0]
            if not all(Bs[i] == lam * s[i] for i in range(p)):
                continue
            f = [0] * n
            for i, (a, b) in enumerate(pairs):
                f[a], f[b] = s[i], -s[i]
            Af = [sum(A[i][j] * f[j] for j in range(n)) for i in range(n)]
            assert Af == [lam * z for z in f]
            assert all(f[mate[i]] == -f[i] for i in range(n))
            return pairs, tuple(f), lam, tuple(tuple(row) for row in B)
    return None


def test_s3_factorization():
    G = [
        (0, 1, 2), (0, 2, 1), (1, 0, 2),
        (1, 2, 0), (2, 0, 1), (2, 1, 0),
    ]
    e = (0, 1, 2)

    def comp(p, q):
        return tuple(p[q[i]] for i in range(3))

    c = (1, 2, 0)
    H = [e, c, comp(c, c)]
    t = (1, 0, 2)
    K = [e, t]
    products = [comp(k, h) for k in K for h in H]
    assert len(set(products)) == 6 and set(products) == set(G)
    S = [(0, 2, 1), (1, 0, 2), (2, 1, 0)]
    index = {g: i for i, g in enumerate(G)}
    A = [[0] * 6 for _ in range(6)]
    for i, g in enumerate(G):
        for s in S:
            A[i][index[comp(g, s)]] = 1

    def orbit_partition(L):
        unseen = set(G)
        cells = []
        while unseen:
            g = next(iter(unseen))
            cell = {comp(h, g) for h in L}
            cells.append(cell)
            unseen -= cell
        return cells

    PH, PK = orbit_partition(H), orbit_partition(K)
    assert len(PH) == 2 and len(PK) == 3
    PH = [{index[g] for g in cell} for cell in PH]
    PK = [{index[g] for g in cell} for cell in PK]
    assert equitable(A, PH) and equitable(A, PK)
    assert all(len(x & y) == 1 for x in PH for y in PK)
    return len(PH), len(PK)


def test_q8_layer_switch():
    vertices = [(a, e) for e in range(2) for a in range(4)]
    idx = {g: i for i, g in enumerate(vertices)}

    def mul(x, y):
        a, e = x
        b, f = y
        return ((a + (-1 if e else 1) * b + 2 * e * f) % 4, (e + f) % 2)

    S = [(1, 0), (3, 0), (0, 1), (2, 1)]
    A = [[0] * 8 for _ in range(8)]
    for i, g in enumerate(vertices):
        for s in S:
            A[i][idx[mul(g, s)]] = 1

    def F(g):
        a, e = g
        return ((-a) % 4, 1 - e)

    assert all(F(F(g)) == g for g in vertices)
    assert all(A[idx[g]][idx[h]] == A[idx[F(g)]][idx[F(h)]]
               for g in vertices for h in vertices)
    layers = [{idx[g] for g in vertices if g[1] == e} for e in range(2)]
    unseen = set(vertices)
    pairs = []
    while unseen:
        g = next(iter(unseen))
        cell = {g, F(g)}
        pairs.append({idx[x] for x in cell})
        unseen -= cell
    assert equitable(A, layers) and equitable(A, pairs)
    assert all(len(x & y) == 1 for x in layers for y in pairs)
    return len(layers), len(pairs)


def test_k33():
    n = 6
    A = [[0] * n for _ in range(n)]
    for i in range(3):
        for j in range(3, 6):
            A[i][j] = A[j][i] = 1
    pairs = [{0, 3}, {1, 4}, {2, 5}]
    f = [1, 1, 1, -1, -1, -1]
    Af = [sum(A[i][j] * f[j] for j in range(n)) for i in range(n)]
    assert Af == [-3 * x for x in f]
    assert equitable(A, pairs)
    assert all(len(pair & side) == 1 for pair in pairs for side in
               [{0, 1, 2}, {3, 4, 5}])
    witness = signed_quotient_witness(A)
    assert witness is not None
    return witness[2]


def connected(A):
    n = len(A)
    seen, todo = {0}, [0]
    while todo:
        x = todo.pop()
        for y in range(n):
            if A[x][y] and y not in seen:
                seen.add(y)
                todo.append(y)
    return len(seen) == n


def exhaustive_six_vertices():
    n = 6
    edges = [(i, j) for i in range(n) for j in range(i + 1, n)]
    counts, no_grid = {}, 0
    for mask in range(1 << len(edges)):
        A = [[0] * n for _ in range(n)]
        for bit, (i, j) in enumerate(edges):
            if (mask >> bit) & 1:
                A[i][j] = A[j][i] = 1
        degrees = [sum(row) for row in A]
        if len(set(degrees)) != 1 or not connected(A):
            continue
        k = degrees[0]
        counts[k] = counts.get(k, 0) + 1
        if signed_quotient_witness(A) is None:
            no_grid += 1
    return counts, sum(counts.values()), no_grid


def test_c4_complement():
    n = 4
    A = [[0] * n for _ in range(n)]
    for i in range(n):
        j = (i + 1) % n
        A[i][j] = A[j][i] = 1
    A2 = [[sum(A[i][k] * A[k][j] for k in range(n)) for j in range(n)]
          for i in range(n)]
    J = [[1] * n for _ in range(n)]
    assert all(A2[i][j] == 2 * J[i][j] - 2 * A[i][j]
               for i in range(n) for j in range(n))
    complement_edges = [(i, j) for i in range(n) for j in range(i + 1, n)
                        if not A[i][j]]
    assert complement_edges == [(0, 2), (1, 3)]
    return complement_edges


if __name__ == "__main__":
    print("S3 exact factorization / right Cayley graph:", test_s3_factorization(), "cells; PASS")
    print("Q8 generalized-dicyclic layer switch:", test_q8_layer_switch(), "cells; PASS")
    print("K3,3 order-2p sign eigenvalue:", test_k33(), "; PASS")
    counts, total, failures = exhaustive_six_vertices()
    print("six-vertex connected regular labeled counts:", dict(sorted(counts.items())))
    print("six-vertex connected regular total:", total, "; without singleton grid:", failures)
    print("C4 complement edges / adjacency-algebra identity:", test_c4_complement(), "; PASS")
    print("C_p boundary: Phi(C_p)=1 and a generator has order p, but the only maximal subgroup is 1.")
