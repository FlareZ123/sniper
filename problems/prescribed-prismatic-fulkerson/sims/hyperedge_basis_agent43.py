"""Three-type defect assignment via independent even-neighbour columns.
Graph is a list of adjacency bitmasks; S independent; T even target mask.
All arithmetic exact. Run this file to reproduce the constructor checks.
"""
from itertools import combinations, product
from random import Random


def indices(z):
    while z:
        b = z & -z
        yield b.bit_length() - 1
        z ^= b


def parity(z):
    return z.bit_count() & 1


def defect(A, c):
    return sum((sum(c[v] != c[w] for w in indices(a)) & 1) << v
               for v, a in enumerate(A))


def reduce(z, piv):
    co = 0
    for h in sorted(piv, reverse=True):
        if z >> h & 1:
            b, k = piv[h]
            z ^= b
            co ^= k
    return z, co


def echelon(columns):
    piv = {}
    chosen = []
    for z, label in columns:
        z, co = reduce(z, piv)
        if z:
            piv[z.bit_length() - 1] = (z, co ^ (1 << label))
            chosen.append(label)
    return chosen, piv


def basis(A, S, T):
    E = [v for v in indices(S) if not parity(A[v])]
    return echelon((A[v], v) for v in sorted(E, key=lambda v: not(T >> v & 1)))


def affine(rows, n, U):
    rows = list(rows)
    piv = []
    for i in indices(U):
        r = len(piv)
        j = next((j for j in range(r, len(rows)) if rows[j] >> i & 1), None)
        if j is None:
            continue
        rows[r], rows[j] = rows[j], rows[r]
        for k in range(len(rows)):
            if k != r and rows[k] >> i & 1:
                rows[k] ^= rows[r]
        piv.append(i)
    if (1 << n) in rows:
        return
    free = sorted(set(indices(U)) - set(piv))
    for y in range(1 << len(free)):
        x = sum(((y >> j) & 1) << i for j, i in enumerate(free))
        for r, i in enumerate(piv):
            x |= (((rows[r] >> n) & 1) ^ parity(rows[r] & x)) << i
        yield x


def solve(A, S, T, max_deficiency=None):
    """Find witness under canonical basis restrictions; None may be inconclusive.
    Full rank |V-S|-1: exact for all assignments with <=2 colours on V-S.
    Otherwise exact only within the stated basis and core-colour restrictions.
    """
    n = len(A)
    U = ((1 << n) - 1) ^ S
    assert U and not parity(T) and T < 1 << n
    assert all(not (A[v] & S) for v in indices(S))
    B, piv = basis(A, S, T)
    d = U.bit_count() - 1 - len(B)
    if max_deficiency is not None and d > max_deficiency:
        return None
    rows = [A[v] | ((T >> v & 1) << n) for v in B]
    rows += [A[v] | (1 << n) for v in indices(S & T) if not parity(A[v])]
    rows.append(U & -U)  # global exchange: one core vertex has colour zero
    for x in affine(rows, n, U):
        c = [0] * n
        for v in indices(U):
            c[v] = x >> v & 1
        alts = []
        for v in indices(S):
            a = parity(A[v] & x)
            b = parity(A[v])
            t = T >> v & 1
            opts = [i for i, z in enumerate((a, a ^ b, b))
                    if z == t and (v not in B or i < 2)]
            assert opts
            c[v] = opts[0]
            f = [A[v] & x, A[v] & ~x, A[v]]
            changes = {}
            for k in opts[1:]:
                delta, _ = reduce(f[k] ^ f[c[v]], piv)
                if delta:
                    changes[delta] = k
            assert len(changes) <= 1
            if changes:
                delta, k = next(iter(changes.items()))
                alts.append((delta, v, k))
        z = defect(A, c) ^ T
        assert not(z & S) and not parity(z)
        r, _ = reduce(z, piv)
        _, Q = echelon((delta, i) for i, (delta, _, _) in enumerate(alts))
        r, choice = reduce(r, Q)
        if r:
            continue
        for i in indices(choice):
            _, v, k = alts[i]
            c[v] = k
        r, choice = reduce(defect(A, c) ^ T, piv)
        assert not r
        for v in indices(choice):
            assert v in B and c[v] < 2
            c[v] ^= 1
        assert defect(A, c) == T
        return c
    return None


def graph(n, centers, core=()):
    A = [0] * (n + len(centers))
    for u, v in core:
        A[u] |= 1 << v
        A[v] |= 1 << u
    for j, N in enumerate(centers, n):
        for u in N:
            A[j] |= 1 << u
            A[u] |= 1 << j
    return A, ((1 << len(A)) - 1) ^ ((1 << n) - 1)


def brute(A, S, T, canonical):
    n = len(A)
    B, _ = basis(A, S, T)
    U = ((1 << n) - 1) ^ S
    for c in product(*(range(3) if S >> i & 1 else range(2) for i in range(n))):
        if c[(U & -U).bit_length() - 1]:
            continue
        if canonical and any(c[v] == 2 or parity(sum((c[w] == 1) << w for w in indices(A[v]))) != (T >> v & 1) for v in B):
            continue
        if defect(A, c) == T:
            return c
    return None


def tests():
    A, S = graph(8, list(combinations(range(8), 4)))
    assert min(a.bit_count() for a in A) >= 4
    assert len(basis(A, S, 0)[0]) == 7
    pairs = 0
    for u, v in combinations(range(len(A)), 2):
        assert solve(A, S, (1 << u) | (1 << v)) is not None
        pairs += 1
    rng = Random(434350)
    seeded = 0
    for _ in range(1000):
        n = rng.randrange(5, 20)
        centers = []
        for u in range(1, n):
            shared = rng.sample([v for v in range(n) if v not in (0,u)], 3)
            centers += [(0, *shared), (u, *shared)]
        centers += [tuple(rng.sample(range(n), rng.randrange(1,n+1))) for _ in range(5)]
        core = [(u,v) for u,v in combinations(range(n),2) if rng.randrange(5)==0]
        A, S = graph(n, centers, core)
        for p,q in [rng.sample(range(len(A)),2) for _ in range(3)]:
            assert solve(A,S,(1<<p)|(1<<q)) is not None
            seeded += 1
        x = rng.randrange(1 << n)
        allowed = [v for v in range(len(A)) if v < n or parity(A[v]) or parity(A[v]&x)]
        T = sum(1 << v for v in rng.sample(allowed, 2*rng.randrange(len(allowed)//2+1)))
        assert solve(A,S,T) is not None
        seeded += 1
    exact = 0
    for _ in range(100):
        n, m = rng.randrange(1,5), rng.randrange(1,5)
        A, S = graph(n,[tuple(v for v in range(n) if rng.randrange(2)) for _ in range(m)],
                     [(u,v) for u,v in combinations(range(n),2) if rng.randrange(2)])
        for T in range(1 << len(A)):
            if parity(T):
                continue
            full = len(basis(A,S,T)[0]) == n-1
            assert (solve(A,S,T) is not None) == (brute(A,S,T,not full) is not None)
            exact += 1
    print('PASS',pairs,'degree-four incidence pair witnesses;',seeded,'seeded witnesses;',exact,'exact restricted-palette comparisons')


if __name__ == '__main__':
    tests()
