"""Literal tests of the direct active radical bounds (not a proof)."""
from itertools import combinations, product
from collections import Counter
from random import Random
from test_radical143 import rank,dot,apply,all_forms,restriction_rank,all_graph_intersections
from active49 import *

def spaces(d):
    for k in range(d+1):
        for piv in combinations(range(d),k):
            free=[(i,j) for i in range(k) for j in range(piv[i]+1,d) if j not in piv]
            for mask in range(1<<len(free)):
                rows=[1<<i for i in piv]
                for bit,(i,j) in enumerate(free):rows[i]|=((mask>>bit)&1)<<j
                yield tuple(rows)

def check(d,r,limit):
    m=(d-r)//2;omega=[0]*r+[1<<(r+m+i) for i in range(m)]+[1<<(r+i) for i in range(m)]
    U=[(K,len(K),len(K)-rank([x>>r for x in K])) for K in spaces(d) if restriction_rank(omega,K)==0]
    checks=0
    for h in all_forms(d,omega,Random(49+d*10+r),limit):
        a=d-rank(h);s0=r-rank(h[:r]);c=rank([x&((1<<r)-1) for x in h[:r]]);alt=not any(h[i]>>i&1 for i in range(r))
        counts=Counter((t,ar) for K,t,ar in U if restriction_rank(h,K)==0)
        for (t,ar),v in counts.items():
            old=pure_ar(d,r,t,a,s0,c,alt,ar);new=active_pure_ar(d,r,t,a,s0,c,alt,ar)
            assert v<=new<=old,(d,r,h,t,ar,a,s0,c,alt,v,new,old)
            checks+=1
    print('PASS',d,r,'checks',checks,flush=True)

if __name__=='__main__':
    for d in range(0,7):
        for r in range(d%2,d+1,2):check(d,r,2**(d*(d+1)//2) if d<=4 else 160)
    rng=Random(49)
    checks=0
    for n in range(1,5):
        for r in range(n+1):
            for m in range(n-r+1):
                d=r+2*m
                omega=[0]*r+[1<<(r+m+i) for i in range(m)]+[1<<(r+i) for i in range(m)]
                Ks=Counter(tuple(K) for K in all_graph_intersections(n,m,r))
                for h in all_forms(d,omega,rng,40 if n>=3 else 1000):
                    a=d-rank(h);s0=r-rank(h[:r]);c=rank([x&((1<<r)-1) for x in h[:r]]);alt=not any(h[i]>>i&1 for i in range(r))
                    vals=Counter()
                    for K,num in Ks.items():vals[len(K),len(K)-rank([x>>r for x in K]),restriction_rank(h,K)]+=num
                    for t,ar,cap in vals:
                        obs=sum(vals[t,ar,k] for k in range(cap+1))
                        bd=lowrank_ar(n,d,r,t,a,s0,c,alt,ar,cap)
                        assert obs<=bd,(n,d,r,t,ar,cap,h,a,s0,c,alt,obs,bd)
                        checks+=1
        print('GRAPH PASS',n,'cumulative checks',checks,flush=True)
