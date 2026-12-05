#!/usr/bin/env python3
"""Independent exact one-turn cube-kernel diagnostic, no proof premise."""
from fractions import Fraction
from math import comb
from functools import lru_cache

@lru_cache(None)
def layer(n,r):
    return [x for x in range(1<<n) if x.bit_count()==r]

def advance(n,r,nextr,fun):
    up=nextr>r
    deg=n-r if up else r
    return {x:sum((fun[x^(1<<i)] for i in range(n)
                  if bool(x&(1<<i)) != up), Fraction(0))/deg
            for x in layer(n,r)}

def check():
    up_cases=down_cases=mixed_cases=atoms=0
    for n in range(3,10):
        for k in range(1,n):
            for l in range(1,2*k):
                ranks=[j if j<=k else 2*k-j for j in range(l+2)]
                r=ranks[l]
                target_rank=ranks[l+1]
                if target_rank<0 or target_rank>n: continue
                T=(1<<target_rank)-1
                H={x:Fraction((x^T).bit_count()==1) for x in layer(n,r)}
                f=H
                for j in range(l-1,-1,-1):
                    f=advance(n,ranks[j],ranks[j+1],f)
                    M=max(f.values()); t=l-j
                    if l<k:
                        want=Fraction(t+1,comb(n-l+t,t)); up_cases+=1
                    elif j>=k:
                        want=Fraction(t+1,comb(r+t,t)); down_cases+=1
                    else:
                        v=l-k; u=k-j
                        want=Fraction(v+1,comb(k,v))
                        if u>v+1:
                            want*=Fraction(comb(n-k+v+1,v+1),comb(n-k+u,u))
                        mixed_cases+=1
                    assert M==want,(n,k,l,j,M,want)
                    if l==k and j==k-1:
                        assert f[T]==1
                        g={x:z-Fraction(x==T) for x,z in f.items()}
                        assert min(g.values())>=0
                        assert max(g.values())<=Fraction(1,n-k+1)
                        atoms+=1
    print(f'PASS {up_cases} pure-up, {down_cases} pure-down, {mixed_cases} mixed exact maxima; {atoms} reversal atoms')

if __name__=='__main__': check()
