#!/usr/bin/env python3
"""Exact diagnostic for Agent57's positive-gauge signed-mask theorem.
All-index validity follows from the symbolic proof, not finite prefixes."""
from collections import Counter

def poly(terms):
    out = Counter()
    for e, v in terms:
        out[e] += v
    return {e:v for e,v in out.items() if v}
def mul(a,b):
    return poly((i+j,u*v) for i,u in a.items() for j,v in b.items())
def radix_coeff(mask,L,nmax):
    residues=[[(d//L,w) for d,w in mask.items() if d%L==r] for r in range(L)]
    a=[1]+[0]*nmax
    for n in range(1,nmax+1):
        a[n]=sum(w*a[n//L-j] for j,w in residues[n%L] if n//L>=j)
    return a
def main():
    cases=0; coeffs=0
    for L in range(2,31):
        for t in (2*L,2*L+1,3*L+7):
            b=L*t
            A={i:1 for i in range(L)}
            R={0:1,t:1}
            W=poly([(0,1),(b,-1),(2*b,1),(b-1,1),(b+L-1,1)])
            U=mul(R,W); p=mul(A,U)
            V=mul({0:1,b:1},W)
            assert all(v==1 for v in p.values()) and len(p)==6*L and p[0]==1
            assert U[b]==-1
            assert all(v==1 for v in V.values()) and len(V)==6
            assert mul(U,{0:1,b:1})==mul(R,V)
            assert sum(p.values())==6*L
            nmax=4*max(p)+1000
            aa=radix_coeff(p,L,nmax)
            bb=radix_coeff(U,L,nmax)
            vv=radix_coeff(V,L,nmax)
            assert bb[0]==aa[0]==1
            for n in range(nmax+1):
                assert bb[n]==aa[n]-(aa[n-1] if n else 0)
                assert bb[n]==vv[n]+(vv[n-t] if n>=t else 0)
                assert bb[n]>=0
            cases+=1; coeffs+=nmax+1
    print(f"PASS {cases} parameter pairs; {coeffs} exact coefficient identities")
if __name__=="__main__":
    main()
