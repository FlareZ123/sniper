#!/usr/bin/env python3
"""Exact checks of the Laguerre density identity and finite quadrature.
No numerical root tests are used by the theorem.
"""
from math import comb, factorial

def p(e,d):
    return [(-1)**(d+j)*factorial(d)//factorial(j)*comb(d+e,d-j) for j in range(d+1)]

def jacobi_mom(a,L,t):
    # Nonsymmetric integer matrix similar to symmetric Jacobi.
    v=[1]+[0]*(L-1)
    for _ in range(t):
        u=[(a+2*j+1)*v[j] for j in range(L)]
        for j in range(L-1):
            u[j+1]+=v[j]
            u[j]+=(j+1)*(j+1+a)*v[j+1]
        v=u
    return v[0]*factorial(a)

def main():
    counts=[0,0,0]
    for e in range(13):
        for d in range(19):
            co=p(e,d)
            for t in range(e+d,e+d+17):
                assert sum(c*factorial(t+j) for j,c in enumerate(co)) == factorial(d)*factorial(t)*comb(t-e,d)
                counts[0]+=1
            if d:
                prev=p(e,d-1)
                prev2=p(e,d-2) if d>=2 else []
                rhs=[0]*(d+1)
                for j,c in enumerate(prev):
                    rhs[j+1]+=c
                    rhs[j]-=(2*(d-1)+e+1)*c
                for j,c in enumerate(prev2): rhs[j]-=(d-1)*(d-1+e)*c
                assert rhs==co
                counts[1]+=1
    for a in range(17):
        for L in range(1,13):
            for t in range(2*L):
                assert jacobi_mom(a,L,t)==factorial(a+t),(a,L,t)
                counts[2]+=1
    print('PASS exact signed moments, monic recurrences, finite Jacobi moments:',counts,'total',sum(counts))
if __name__=='__main__':main()
