#!/usr/bin/env python3
"""Exact polynomial certificates excluding complete Bernstein interpolation.

No numerical approximations or external dependencies. Coefficients in ascending
order; the recurrence is the reversed last-anchor recurrence.
"""
from fractions import Fraction as Q
from itertools import permutations

def poly(*v):
    v = list(map(Q, v))
    while len(v) > 1 and not v[-1]:
        v.pop()
    return v

def add(a, b):
    return poly(*((a[k] if k < len(a) else 0) +
                  (b[k] if k < len(b) else 0)
                  for k in range(max(len(a), len(b)))))

def scale(a, s):
    return poly(*(s*x for x in a))

def mul(a, b):
    v = [Q(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            v[i+j] += x*y
    return poly(*v)

def psum(xs):
    ans = poly(0)
    for x in xs:
        ans = add(ans, x)
    return ans

def power(a, k):
    ans = poly(1)
    for _ in range(k):
        ans = mul(ans, a)
    return ans

def evalp(p, x):
    v = Q(0)
    for a in reversed(p):
        v = x*v+a
    return v

def moments(N):
    H = [poly(1)]
    for k in range(1, N+1):
        H.append(scale(mul(H[-1], poly(k-1, 1)), Q(1,k)))
    F = [poly(1)]
    A = [poly(1)]
    for j in range(1, N+1):
        V = [mul(poly(j+1+k, j), F[k]) for k in range(j)]
        F = [scale(psum(mul(V[l], H[k-l])
                       for l in range(min(k,j-1)+1)), j+1-k)
             for k in range(j+1)]
        A.append(psum(F))
    return A

def determinant(M):
    n = len(M)
    terms = []
    for p in permutations(range(n)):
        sign = (-1)**sum(p[i] > p[j] for i in range(n) for j in range(i+1,n))
        v = poly(sign)
        for i in range(n):
            v = mul(v, M[i][p[i]])
        terms.append(v)
    return psum(terms)

def numerator(A, kind, n, r):
    I = list(range(r, r+2*n, 2))
    J = list(range(r+1, r+2*n+1, 2))
    B = [poly(0)] + [scale(mul(poly(k+1,k), A[k-1]), k if kind=='phi' else 1)
                     for k in range(1,len(A))]
    # Remove positive row and column denominators A_i and A_j.
    return determinant([[scale(add(mul(B[i],A[j]),scale(mul(B[j],A[i]),-1)),
                               Q(1 if kind=='g' else -1,j-i))
                         for j in J] for i in I])

def transform(P, l, u):
    d = len(P)-1
    if u is None:
        return psum(scale(power(poly(l,1),k),a) for k,a in enumerate(P))
    return psum(scale(mul(power(poly(l,u),k), power(poly(1,1),d-k)),a)
                for k,a in enumerate(P))

def main():
    A = moments(8)
    assert [evalp(a,3) for a in A[:6]] == [1,25,2100,373500,114435000,53727381000]
    D = numerator(A,'g',2,1)
    assert evalp(D,3)/evalp(mul(mul(A[1],A[2]),mul(A[3],A[4])),3) == Q(-593,110811225)
    rows = [('g',2,1,0,5), ('g',3,1,5,69), ('phi',2,5,69,73),
            ('phi',2,3,73,88), ('phi',2,2,88,150), ('phi',2,1,150,None)]
    for kind,n,r,l,u in rows:
        P = numerator(A,kind,n,r)
        T = transform(P,l,u)
        assert len(T)==len(P)
        assert T[-1]<0 and all(x<0 for x in T[1:])
        assert T[0]==0 if l==0 else T[0]<0
        print(kind,n,r,l,u,'degree',len(P)-1,'negative',sum(x<0 for x in T),'zero',sum(x==0 for x in T))
    print('All certificates exact; complete Bernstein interpolation excluded for every real c>0.')

if __name__ == '__main__':
    main()
