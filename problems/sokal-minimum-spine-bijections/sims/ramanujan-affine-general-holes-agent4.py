"""Exact diagnostics for the general complementary Pascal-bridge theorem."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial, prod


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def inverse(A):
    n = len(A)
    B = [[F(x) for x in row] + [F(i == j) for j in range(n)]
         for i, row in enumerate(A)]
    for i in range(n):
        p = next(j for j in range(i, n) if B[j][i])
        B[i], B[p] = B[p], B[i]
        v = B[i][i]
        B[i] = [x / v for x in B[i]]
        for j in range(n):
            if i != j:
                v = B[j][i]
                B[j] = [x-v*y for x, y in zip(B[j], B[i])]
    return [row[n:] for row in B]


def bridge(r, A):
    w = len(A)
    V = [[C(r, a-d) for a in A] for d in range(w)]
    I = inverse(V)
    W = [[(-1)**(w+1+d) * sum(I[b][d]*C(i, A[b]-w)
          for b in range(w)) for i in range(r)] for d in range(w)]
    for d in range(w):
        for _ in range(w-d-1):
            total = F(0)
            for i in reversed(range(r)):
                total += W[d][i]
                W[d][i] = total
    T = [[sum(W[d][j:]) for j in range(r+1)] for d in range(w)]
    for d in range(w):
        for j in range(r+1):
            assert T[d][j] == 1-sum(I[b][d]*C(j, A[b]-d)
                                     for b in range(w))
    assert all(v >= 0 for v in W[0]) and sum(W[0]) == 1
    return W, T


def ratio_check():
    count = 0
    for w in range(2, 7):
        for t in range(0, 9):
            R = t+w-1
            for B in combinations(range(R+1), w):
                I = inverse([[C(t, b-d) for b in B] for d in range(w)])
                T = []
                for d in range(w):
                    P = I[B.index(d)][d] if d in B else F(0)
                    if d in B and t:
                        L = lambda l: prod(F(l-b, d-b) for b in B if b != d)
                        p = sum((-1)**(d-l)*F(C(t+d-l-1, d-l)*C(R,l),
                            C(R,d))*L(l) for l in range(d+1))
                        assert P == p
                        q = B.index(d)
                        assert (-1)**(d-q)*P >= 0
                        if q == d:
                            assert P == 1
                        if q == d-1:
                            assert 0 <= 1-P <= C(w,d)
                    T.append(1-P)
                    count += 1
                if all(B[i] <= i+1 for i in range(w-2)):
                    assert all(0 <= T[d] <= C(w,d) for d in range(w))
                if w == 4 and B[0] <= 1:
                    assert all(abs(T[d]) <= C(w,d) for d in range(w))
                    assert all(sum(T[:d+1]) >= 0 for d in range(w))
    return count


def rising(x, n):
    return prod(x+j for j in range(n))


def lag(n, y):
    return [(-1)**(n-j)*C(n,j)*rising(y+j,n-j) for j in range(n+1)]


def G(r, i, s, x, Cm):
    p, q = lag(r,x+s), lag(i,x+s+1)
    return F((-1)**(r-i+1)*sum(p[j]*q[k]*Cm[s+j+k]
                 for j in range(r+1) for k in range(i+1)),
             factorial(r)*factorial(i))


def boundary(r,s,M,R,Cm):
    I = inverse([[R[s+i+j] for j in M] for i in range(r)])
    return -sum(I[j][i]*Cm[s+i+k] for i in range(r) for j,k in enumerate(M))


def projection_check():
    count = tails = 0
    for w in range(2, 7):
        for r in range(2, 6):
            for A in combinations(range(1,r+w-1), w):
                M = [m for m in range(r+w) if m not in A]
                W, T = bridge(r,A)
                tails += w*(r+1)
                if A[:w-2] == tuple(range(1,w-1)):
                    assert all(0 <= T[d][j] <= C(w,d)
                               for d in range(w) for j in range(r+1))
                if w == 4 and A[0] == 1:
                    assert all(sum(T[k][j] for k in range(d+1)) >= 0
                               for d in range(w) for j in range(r+1))
                for s in (0,1,3):
                    x = 2
                    L = s+2*r+w-2
                    R = [rising(x,j) for j in range(L+1)]
                    Cm = [sum(factorial(k-1)*R[j-k] for k in range(1,j+1))
                          for j in range(L+1)]
                    direct = boundary(r,s,M,R,Cm)-boundary(r,s,range(w,r+w),R,Cm)
                    pred = sum(F(factorial(r),R[s+r+d])*sum(W[d][i]*G(r,i,s+d,x,Cm)
                               for i in range(r)) for d in range(w))
                    assert direct == pred, (r,w,A,s,direct,pred)
                    count += 1
    return count,tails


def zero_shift_check():
    count = 0
    for r in range(1,11):
        for i in range(r):
            for x in (1,2,5):
                R = [rising(x,j) for j in range(2*r+1)]
                Cm = [sum(factorial(k-1)*R[j-k] for k in range(1,j+1))
                      for j in range(2*r+1)]
                full = sum(F(C(delta+k-1,k),C(r-1,k))*F(R[k],factorial(k))
                           *F(R[i-delta+1],factorial(i-delta+1))
                           for delta in range(1,i+2) for k in range(r-delta+1))
                assert full == r*G(r,i,0,x,Cm)
                count += 1
    return count


if __name__ == '__main__':
    print('prefix ratio comparisons',ratio_check(),flush=True)
    print('projection and tail checks',projection_check(),flush=True)
    print('zero-shift residual decompositions',zero_shift_check(),flush=True)
    A = (2,3,4,5)
    _, T = bridge(100,A)
    assert T[2][0] < 0 and T[3][0] < 0 and sum(row[0] for row in T) < 0
    print('width-four obstruction T(0)',[row[0] for row in T],flush=True)
    assert F(1,4)+F(7,64)+F(1,16) < F(49,100)
    print('PASS')
