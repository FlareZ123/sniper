#!/usr/bin/env python3
"""Independent exact regressions for bounded-gap strictness and failed proof routes."""
from math import comb
from itertools import product
import argparse

def check(d,n):
    for k in range(1,n):
        a=d[k]**2*comb(n,k-1)*comb(n,k+1)
        b=d[k-1]*d[k+1]*comb(n,k)**2
        assert a>=b,(n,d,k)
        if d[k]>0:
            assert (a==b)==(d[k-1]==comb(n,k-1)),(n,d,k,a,b)

def poly_conv_uniform(a,L,n,shift=0):
    out=[0]*(n+1);s=0
    for j in range(n+1-shift):
        s+=a[j]
        if j>L:s-=a[j-L-1]
        out[j+shift]=s
    return out

def run(limit):
    cases=ineq=0
    for n in range(1,limit+1):
        for r in range(1,n+1):
            a=[1]+[0]*n;d=[0]*(n+1);powers=[a]
            for k in range(1,n+1):
                a=poly_conv_uniform(a,r-1,n,1);powers.append(a)
                assert (n*a[n])%k==0
                d[k]=n*a[n]//k
            check(d,n);cases+=1;ineq+=n-1
            for L in range(min(r,n)):
                for R in range(L,min(r,n)):
                    d=[0]*(n+1)
                    for k in range(1,n+1):
                        a=poly_conv_uniform(powers[k-1],L,n)
                        d[k]=sum(a[n-1-j] for j in range(min(R,n-1)+1))
                    check(d,n);cases+=1;ineq+=n-1
    print('rank-family checks',cases,'inequalities',ineq,'max order',limit)
    def census(E):
        counts=[0]*7
        for x in range(1<<6):
            if all(c<=(x>>i&((1<<(j-i))-1)).bit_count()<=j-i-c for i,j,c in E):
                counts[x.bit_count()]+=1
        return counts
    a=census([(1,5,1),(0,4,1)])
    b=census([(1,5,1),(0,4,1),(1,3,1)])
    assert (a[3],a[2],b[3],b[2])==(20,13,12,8)
    assert b[2]*a[3]>a[2]*b[3]
    print('nonmonotone tightening:',a,b)
    # Large endpoint cap example.
    assert 1*1*comb(3,1)*comb(3,3)<1*1*comb(3,2)**2
    # Strong simultaneous contraction coupling: each mountain needs a source.
    def heights(w):
        h=[0]
        for x in w:h.append(h[-1]+x)
        return h
    adj=[heights(w) for w in product((1,-1),repeat=4) if sum(w)==-2]
    for h in (heights((1,1,-1,-1)),heights((-1,-1,1,1))):
        assert not any(all(abs(h[i]-h[j])<=abs(g[i]-g[j]) for i in range(5) for j in range(5)) for g in adj)
    print('mountain contraction obstruction verified')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--limit',type=int,default=35);run(p.parse_args().limit)
