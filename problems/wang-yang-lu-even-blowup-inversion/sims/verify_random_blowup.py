"""Exact GF(2) diagnostics for the random-blowup Schur decomposition.
No external libraries. Finite tests, not the proof of the probability theorem.
"""
from collections import Counter
from itertools import combinations
from random import Random


def rank(rows):
    piv = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j in piv:
                x ^= piv[j]
            else:
                piv[j] = x
                break
    return len(piv)


def kernel(rows, width):
    rows = list(rows)
    piv = []
    k = 0
    for j in range(width):
        p = next((p for p in range(k, len(rows)) if rows[p] >> j & 1), None)
        if p is None:
            continue
        rows[k], rows[p] = rows[p], rows[k]
        for p in range(len(rows)):
            if p != k and rows[p] >> j & 1:
                rows[p] ^= rows[k]
        piv.append(j)
        k += 1
    return [(1 << j) ^ sum((1 << p) for i, p in enumerate(piv)
                            if rows[i] >> j & 1)
            for j in range(width) if j not in piv]


def lincomb(v, basis):
    x = 0
    while v:
        bit = v & -v
        x ^= basis[bit.bit_length() - 1]
        v ^= bit
    return x


def gram(M, x, y):
    return (lincomb(x, M) & y).bit_count() & 1


def matrix(M, left, right):
    return [sum(gram(M, x, y) << j for j, y in enumerate(right))
            for x in left]


def make(n, perm, diag, mask):
    N = 3*n
    pos = [0]*N
    for i, v in enumerate(perm):
        pos[v] = i
    cross = {ij: mask >> k & 1 for k, ij in enumerate(combinations(range(n), 2))}
    M = [(diag >> i & 1) << i for i in range(N)]
    for i, j in combinations(range(N), 2):
        a, b = i//3, j//3
        forward = ((j-i) % 3 == 1) if a == b else not cross[a,b]
        if forward != (pos[i] < pos[j]):
            M[i] ^= 1 << j
            M[j] ^= 1 << i
    U = [1 << min(range(3*a, 3*a+3), key=pos.__getitem__) for a in range(n)]
    E = [u ^ (1 << v) for a, u in enumerate(U) for v in range(3*a, 3*a+3)
         if u != 1 << v]
    return M, U, E


def decompose(M, U, E):
    n, e = len(U), len(E)
    R = matrix(M, E, E)
    r = rank(R)
    kcoords = kernel(R, e)
    K = [lincomb(x,E) for x in kcoords]
    basis = kcoords[:]
    Q = []
    for i in range(e):
        if rank(basis+[1<<i]) > len(basis):
            basis.append(1<<i)
            Q.append(E[i])
    assert len(Q)==r
    Qmat = matrix(M, Q, Q)
    assert rank(Qmat)==r
    # Solve Q projection using kernel of [Qmat | target]; its sole
    # nonzero kernel vector has the appended bit set.
    Uproj = []
    for u in U:
        rhs = matrix(M, Q, [u])
        sol, = kernel([row | (b << r) for row,b in zip(Qmat,rhs)],r+1)
        assert sol >> r == 1
        Uproj.append(u ^ lincomb(sol & ((1<<r)-1),Q))
    C = matrix(M, K, Uproj)
    s = rank(C)
    U0 = [lincomb(x,Uproj) for x in kernel(C,n)]
    G = matrix(M,U0,U0)
    assert r+s >= n
    assert rank(matrix(M,E,E+U)) == r+s
    assert rank(M) == r+2*s+rank(G)
    return r,s,tuple(G)


def main():
    rng = Random(20261214)
    total, distributions = 0,0
    for n in range(1,5):
        for _ in range(12):
            perm=list(range(3*n)); rng.shuffle(perm)
            diag=rng.getrandbits(3*n)
            gs=Counter(); params=set(); diagonals=set()
            for a in range(1 << (n*(n-1)//2)):
                r,s,G=decompose(*make(n,perm,diag,a))
                gs[G]+=1; params.add((r,s)); diagonals.add(tuple(row>>i&1 for i,row in enumerate(G)))
                total+=1
            assert len(params)==len(diagonals)==1
            r,s=next(iter(params)); m=n-s
            assert len(gs)==1 << (m*(m-1)//2)
            assert len(set(gs.values()))==1
            distributions+=1
    for n in range(5,13):
        for _ in range(100):
            perm=list(range(3*n)); rng.shuffle(perm)
            decompose(*make(n,perm,rng.getrandbits(3*n),rng.getrandbits(n*(n-1)//2)))
            total+=1
    print(f'{total} exact rank identities; {distributions} exhaustive fixed-order residual distributions PASS')

if __name__=='__main__':
    main()
