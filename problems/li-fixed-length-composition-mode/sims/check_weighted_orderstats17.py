#!/usr/bin/env python3
"""Exact diagnostics of conditioned log-concave weighted order statistics."""
from functools import lru_cache
from itertools import product
from math import comb, factorial, prod

@lru_cache(None)
def interval_product(f, bounds):
    p=[1]
    for a,b in bounds:
        if a>b or a<0 or b>=len(f): return ()
        q=[0]*(len(p)+b)
        for i,c in enumerate(p):
            for k in range(a,b+1): q[i+k]+=c*f[k]
        p=q
    return tuple(p)

def coeff(p,k): return p[k] if 0<=k<len(p) else 0
def term(f,n,r,S,k,a,u):
    U=len(f)-1; m=n-r
    bounds=tuple(sorted(((k+1,U),)*u+((k,U),)*(r-1-u)+((0,k-1),)*a+((0,k),)*(m-a)))
    return coeff(interval_product(f,bounds),S-k)

def row(f,n,r,S):
    U=len(f)-1; m=n-r
    return [sum(comb(r-1-u+a,a)*comb(m-a+u,u)*term(f,n,r,S,k,a,u)
                for a in range(m+1) for u in range(r)) for k in range(U+1)]

def is_lc(f): return all(f[k]**2>=f[k-1]*f[k+1] for k in range(1,len(f)-1))

def main():
    literal=lc=strict=cross=ulc=clip=layers=0
    for U in range(1,7):
        weights=set([(1,)*(U+1), tuple(2**k for k in range(U+1)),
            tuple(comb(U,k) for k in range(U+1)),tuple(factorial(U)//factorial(k) for k in range(U+1)),
            tuple(2**(k*(U-k)) for k in range(U+1)),tuple((k+1) for k in range(U+1))])
        for f in weights:
            assert is_lc(f)
            for e in range(2*U+1):
                g=[f[x]*f[e-x] if x<=U and e-x<=U else 0 for x in range(e+1)]
                a=[g[d]-(g[d-1] if d else 0) for d in range(e//2+1)]
                assert min(a)>=0
                assert all(g[x]==sum(a[:min(x,e-x)+1]) for x in range(e+1));layers+=1
            for n in range(1,6):
                brute=[[[0]*(U+1) for r in range(n)] for S in range(n*U+1)]
                for x in product(range(U+1),repeat=n):
                    w=prod(f[k] for k in x)
                    for r,k in enumerate(sorted(x,reverse=True)): brute[sum(x)][r][k]+=w
                for S in range(n*U+1):
                    for r in range(1,n+1):
                        g=row(f,n,r,S); p=[g[k]*f[k] for k in range(U+1)]
                        assert p==brute[S][r-1];literal+=1
                        for k,c in enumerate(g):
                            assert bool(c)==(r*k<=S<=(r-1)*U+(n-r+1)*k)
                            lr=coeff(g,k-1)*coeff(g,k+1)
                            assert c*c>=lr;lc+=1
                            if n>=3 and c:assert c*c>lr;strict+=1
                            if k>=1 and is_lc([factorial(i)*f[i] for i in range(U+1)]):
                                lhs=k*p[k]**2;rhs=(k+1)*coeff(p,k-1)*coeff(p,k+1)
                                assert lhs>=rhs
                                if n>=3 and p[k]:assert lhs>rhs
                                ulc+=1
                            if 0<k<U and n<=4:
                                for a,u in product(range(n-r+1),range(r)):
                                    for b,v in product(range(n-r+1),range(r)):
                                        assert term(f,n,r,S,k-1,a,u)*term(f,n,r,S,k+1,b,v)<=term(f,n,r,S,k,a,u)*term(f,n,r,S,k,b,v)
                                        cross+=1
    for e in range(19):
        for l,u,lp,up in product(range(e+1),repeat=4):
            if not (l<=u and l<=lp and u<=up and lp-l<=up-u and lp+u<=e):continue
            for d in range(e//2+1):
                L,V,Lp,Vp=max(l,d),min(u,e-d),max(lp,d),min(up,e-d)
                assert L<=Lp and V<=Vp and Lp-L<=Vp-V and Lp+V<=e;clip+=1
    print('weighted literal rows',literal,'LC',lc,'strict',strict,'ULC',ulc,'cross',cross,'clipped intervals',clip,'layers',layers)
if __name__=='__main__':main()
