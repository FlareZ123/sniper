#!/usr/bin/env python3
"""Exact directed intervals for C5 n<=3, borrowing C4 primitives."""
from itertools import combinations_with_replacement,product
from c4_certificate_perspective import I,S,one,zero,pow_small,log_interval
from math import comb

def profiles(n):
    seen=set()
    for a in combinations_with_replacement(range(1,5),n):
        a=min(tuple(sorted((r*g)%5 for g in a)) for r in range(1,5))
        if a in seen:continue
        seen.add(a)
        table=[[0]*(n+1) for _ in range(5)]
        for b in product((0,1),repeat=n):
            table[sum(x*y for x,y in zip(a,b))%5][sum(b)]+=1
        yield a,[c for c in table if any(c)]

def check(p,n,tab):
    q=one-p
    pp=[pow_small(p,k) for k in range(n+1)]
    qq=[pow_small(q,k) for k in range(n+1)]
    total=0
    for c in tab:
        f=zero;g=zero;h=zero
        for k,r in enumerate(c):
            if not r:continue
            j=n-k
            f+=r*pp[k]*qq[j]
            if k:g+=r*k*pp[k-1]*qq[j]
            if j:g-=r*j*pp[k]*qq[j-1]
            if k>=2:h+=r*k*(k-1)*pp[k-2]*qq[j]
            if k and j:h-=2*r*k*j*pp[k-1]*qq[j-1]
            if j>=2:h+=r*j*(j-1)*pp[k]*qq[j-2]
        if f.l<=0:return False
        total+=(-g.sq()/f-h*log_interval(f)).u
    return total<0

def run(n,a,tab):
    stack=[(I(S//(16*n),S//2),0)];nodes=leaves=depth=0
    while stack:
        p,d=stack.pop();nodes+=1;depth=max(d,depth)
        if check(p,n,tab):leaves+=1;continue
        assert d<64 and nodes<100000,(a,p,d,nodes)
        mid=(p.l+p.u)//2
        assert p.l<mid<p.u
        stack.extend(((I(p.l,mid),d+1),(I(mid,p.u),d+1)))
    assert nodes==2*leaves-1
    print('PASS',n,a,nodes,leaves,depth,flush=True)
    return nodes,leaves,depth
if __name__=='__main__':
    vals=[]
    for n in range(1,4):
        for a,tab in profiles(n):vals.append(run(n,a,tab))
    print('TOTAL',len(vals),sum(v[0] for v in vals),sum(v[1] for v in vals),max(v[2] for v in vals))
