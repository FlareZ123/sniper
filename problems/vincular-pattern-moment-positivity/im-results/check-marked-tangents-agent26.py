#!/usr/bin/env python3
"""Exact certificate for marked-adjacency factorial tangent decompositions."""
from fractions import Fraction
from math import comb, factorial
import sys

def moments(K, cls):
    z = [0] * ((K+1)**2); z[0] = 1
    p = [z[:], z[:]]
    v = [z[:]]
    for n in range(2, 3*K+2):
        W = [sum(a[i] for a in v) for i in range(len(z))]
        v2 = []
        if cls == 1:
            for k in range(n):
                v2.append(W[:])
                if k < len(v):
                    for j in range(1, min(K,k)+1):
                        b = comb(k,j)
                        for e in range(K):
                            for d in range(e,K-j+1):
                                W[(e+1)*(K+1)+d+j] += b*v[k][e*(K+1)+d]
        else:
            T = W[:]
            for k in range(n):
                v2.append(W[:])
                for j in range(1,min(K,k)+1):
                    b = comb(k,j)
                    for e in range(K):
                        for d in range(e,K-j+1):
                            v2[-1][(e+1)*(K+1)+d+j] += b*T[e*(K+1)+d]
                if k < len(v):
                    T = [x-y for x,y in zip(T,v[k])]
        v = v2
        p.append([sum(a[i] for a in v) for i in range(len(z))])
    return p

def verify(K,cls):
    p = moments(K,cls)
    tested = dense = packed = 0
    for k in range(1,K+1):
        for e in range(1,k+1):
            i = e*(K+1)+k
            assert all(p[n][i] == 0 for n in range(e))
            a = [Fraction(p[n][i],factorial(n)) for n in range(e,len(p))]
            A = []
            while a:
                A.append(a[0]); a = [v-u for u,v in zip(a,a[1:])]
            assert all(x >= 0 for x in A)
            assert all(x == 0 for x in A[e+k+1:])
            orig = A[:]
            terms = []
            for d in range(e-1):
                if A[d]:
                    assert A[d] > 0
                    t = (e-d)//2
                    v = A[d]
                    assert 1 <= e-t and d+t >= e-t-1
                    for j in range(t+1):
                        A[d+j] -= v*comb(t,j)
                    assert all(x >= 0 for x in A), (cls,k,e,d)
                    terms.append((t,d,v))
                    packed += 1
            dense += bool(terms)
            assert all(A[d] == 0 for d in range(e-1))
            reconstructed = A[:]
            for t,d,v in terms:
                for j in range(t+1):
                    reconstructed[d+j] += v*comb(t,j)
            assert reconstructed == orig
            tested += 1
    print('class',cls,'directions',tested,'dense directions',dense,'Pascal terms',packed,flush=True)

if __name__ == '__main__':
    K = int(sys.argv[1]) if len(sys.argv)>1 else 28
    assert K>=1
    for cls in (1,2):verify(K,cls)
