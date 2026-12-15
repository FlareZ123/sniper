"""Exact rational construction checks for signed nonnegative rank budgets.
Requires sympy. These are finite regression checks, not the proof.
"""
from itertools import combinations, product
from random import Random
import sympy as s


def cols(M):
    return [M[:, j] for j in range(M.cols)]


def basis(vectors, k):
    out = []
    for v in vectors:
        if len(out) == k:
            break
        if s.Matrix.hstack(*out, v).rank() > len(out):
            out.append(v)
    assert len(out) == k
    return s.Matrix.hstack(*out)


def rays(H):
    """Extreme rays of pointed cone {x:H*x>=0}; H has full col rank."""
    k = H.cols
    assert H.rank() == k
    result = set()
    for inds in combinations(range(H.rows), k - 1):
        null = H[list(inds), :].nullspace()
        if len(null) != 1:
            continue
        for x in [null[0], -null[0]]:
            if all(y >= 0 for y in H*x):
                x /= next(abs(t) for t in x if t != 0)
                result.add(tuple(x))
    return [s.Matrix(x) for x in sorted(result)]


def strict_point(H, rr):
    u = sum(rr, s.zeros(H.cols, 1))
    return u if all(y > 0 for y in H*u) else None


def prepare(M):
    k = M.rank()
    B = basis(cols(M), k)
    X = B.gauss_jordan_solve(M)[0]
    invs = []
    for inds in combinations(range(X.cols), k):
        Y = X[:, list(inds)]
        if Y.det() != 0:
            invs.append(Y.inv())
    def contains(v):
        return any(all(x >= 0 for x in Yi*v) for Yi in invs)
    rr = rays(B)
    u = strict_point(B, rr)
    rho = strict_point(X.T, rays(X.T))
    ell = None
    if u is not None and rho is not None and any(not contains(v) for v in rr) and any(not contains(-v) for v in rr):
        def outside(sign):
            v = next(v for v in rr if not contains(sign*v))
            for i in range(1, 200):
                y = v + u / (2**i)
                if not contains(sign*y):
                    return y
            raise AssertionError('interior perturbation search')
        l, r = outside(1), outside(-1)
        if not contains(-l):
            u = l
        elif not contains(r):
            u = r
        else:
            for i in range(200):
                y = (l+r)/2
                if contains(y):
                    r = y
                elif contains(-y):
                    l = y
                else:
                    u = y
                    break
            else:
                raise AssertionError('segment search')
        N = s.Matrix.hstack(*u.T.nullspace())
        d = strict_point(X.T*N, rays(X.T*N))
        assert d is not None
        ell = (N*d).T
        assert (ell*u)[0] == 0 and all(x > 0 for x in ell*X)
    return B, X, u, rho, ell


def projection(k, a, u, ell=None):
    eye = s.eye(k)
    pool = cols(eye) if ell is None else ell.nullspace()
    S = basis([u]+pool, a)
    C = basis(cols(S)+cols(eye), k)
    P = C[:, :a]*C.inv()[:a, :]
    assert P*P == P and P.rank() == a
    return P


def lift(A, B, R):
    assert all(x > 0 for x in R)
    t = max([s.S.One]+[-x/y+1 for T in (A, B) for x, y in zip(T, R)])
    return A+t*R, B+t*R


def witness(M, a, b, data):
    C, X, u, rho, ell = data
    k = C.cols
    if a == 0:
        return (s.zeros(*M.shape), -M) if b >= k and all(x <= 0 for x in M) else None
    if b == 0:
        return (M, s.zeros(*M.shape)) if a >= k and all(x >= 0 for x in M) else None
    if a+b < k:
        return None
    if a+b == k:
        if ell is None:
            return None
        P = projection(k, a, u, ell)
        A = C*P*X
        R = C*u*ell*X
        return lift(A, A-M, R)
    if a+b == k+1:
        if u is not None:
            P = projection(k, a, u)
            A = C*P*X
            return lift(A, A-M, C*u*s.ones(1, M.cols))
        if rho is not None:
            ans = witness(M.T, a, b, prepare(M.T))
            assert ans is not None
            return tuple(T.T for T in ans)
        return None
    cut = min(a-1, k)
    A = C[:, :cut]*X[:cut, :]
    return lift(A, A-M, s.ones(*M.shape))


def run(M):
    rows = [i for i in range(M.rows) if any(M[i, j] != 0 for j in range(M.cols))]
    cc = [j for j in range(M.cols) if any(M[i, j] != 0 for i in range(M.rows))]
    if not rows:
        return 0
    T = M[rows, cc]
    k = T.rank()
    data = prepare(T)
    C, X, u, rho, ell = data
    if T.rows == T.cols == k and k >= 2:
        I = T.inv()
        expect = any(x < 0 for x in I) and any(x > 0 for x in I)
        assert (ell is not None) == expect
    if k >= 2:
        assert (ell is not None) == (prepare(T.T)[-1] is not None)
    count = 0
    for a in range(k+2):
        for b in range(k+2):
            ans = witness(T, a, b, data)
            if ans is None:
                continue
            A, B = ans
            assert A-B == T and all(x >= 0 for x in A) and all(x >= 0 for x in B)
            assert A.rank() <= a and B.rank() <= b
            if a and b and a+b in [k, k+1] and u is not None and (a+b>k or ell is not None):
                assert all(x > 0 for x in A) and all(x > 0 for x in B)
            count += 1
    return count


def main():
    test = [s.Matrix(2, 2, t) for t in product(range(-1, 2), repeat=4)]
    rng = Random(290383)
    test += [s.Matrix(m,n,[rng.randrange(-2,3) for _ in range(m*n)]) for m,n in [(3,3),(3,4),(4,3),(4,4)] for _ in range(12)]
    test += [s.eye(3), s.eye(4), -s.eye(3), s.ones(3,3), s.Matrix([[1,-1],[-1,1]]), s.Matrix([[1,-1,0],[0,1,-1],[-1,0,1]]), s.Matrix([[1,0,0],[0,1,1],[1,1,1]]), s.Matrix([[1,0,1,0],[1,0,0,1],[0,1,1,0],[0,1,0,1]])]
    count = sum(run(M) for M in test)
    print(f'{len(test)} matrices; {count} exact feasible rank-budget witnesses')
    assert (len(test),count)==(137,1459)


if __name__ == '__main__':
    main()
