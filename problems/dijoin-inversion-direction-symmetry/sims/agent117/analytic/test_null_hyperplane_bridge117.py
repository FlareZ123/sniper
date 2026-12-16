#!/usr/bin/env python3
"""Literal diagnostics for pure null-subspace, cap2, and odd-cap3 counts."""
from collections import Counter
from random import Random
from test_radical143 import rank,all_graph_intersections,all_forms,restriction_rank,dot,apply
from null_hyperplane_bridge117 import null_subspace_ar,bridge_ar,odd_three_fixed,lowrank_ar,odd_cap_fixed

def all_isotropic_subspaces(d,r,m):
    omega=[0]*r+[1<<(r+m+i) for i in range(m)]+[1<<(r+i) for i in range(m)]
    current={frozenset([0])};ans=[]
    for k in range(m+r+1):
        bases=[]
        for space in current:
            basis=[]
            for x in sorted(space):
                if rank(basis+[x])>len(basis):basis.append(x)
            bases.append(basis)
        ans.extend(bases)
        if k==m+r:break
        nxt=set()
        for space in current:
            for x in range(1,1<<d):
                if x not in space and all(dot(x,apply(omega,y))==0 for y in space):
                    nxt.add(space|frozenset(x^y for y in space))
        current=nxt
    return ans

def test(maxn=4,samples=35):
    rng=Random(11720261216);graphchecks=0;purechecks=0
    for n in range(1,maxn+1):
        for r in range(n+1):
            for m in range(n-r+1):
                d=r+2*m
                if not d:continue
                omega=[0]*r+[1<<(r+m+i) for i in range(m)]+[1<<(r+i) for i in range(m)]
                Ks=Counter(tuple(K) for K in all_graph_intersections(n,m,r))
                subs=all_isotropic_subspaces(d,r,m) if n<=3 else None
                for h in all_forms(d,omega,rng,samples if n>=3 else 1000):
                    a=d-rank(h);s=r-rank(h[:r]);C=[v&((1<<r)-1) for v in h[:r]];c=rank(C)
                    qr=sum(((h[i]>>i)&1)<<i for i in range(r));alt=not qr
                    cap2=Counter();alt2=Counter();cap3=Counter()
                    for U,cnt in Ks.items():
                        t=len(U);ar=t-rank([x>>r for x in U]);rk=restriction_rank(h,U)
                        if rk<=2:cap2[t,ar]+=cnt
                        if rk<=2 and all(dot(x,apply(h,x))==0 for x in U):alt2[t,ar]+=cnt
                        if rk<=3:cap3[t]+=cnt
                    for t in range(1,min(n,m+r)+1):
                        for ar in range(max(0,t-m),min(t,r)+1):
                            bd=bridge_ar(n,d,r,t,a,s,c,ar,alt,False)
                            ad=bridge_ar(n,d,r,t,a,s,c,ar,alt,True)
                            assert cap2[t,ar]<=bd,('cap2',n,d,r,t,ar,h,cap2[t,ar],bd)
                            assert alt2[t,ar]<=ad,('alt2',n,d,r,t,ar,h,alt2[t,ar],ad)
                            graphchecks+=2
                        od=odd_three_fixed(n,d,r,t,a,s,c)
                        assert cap3[t]<=od,('cap3',n,d,r,t,h,cap3[t],od)
                        graphchecks+=1
                    if subs is not None:
                        observed=Counter()
                        for U in subs:
                            if restriction_rank(h,U)==0:
                                observed[len(U),len(U)-rank([x>>r for x in U])]+=1
                        for k in range(m+r+1):
                            for ar in range(max(0,k-m),min(k,r)+1):
                                bd=null_subspace_ar(d,r,k,a,s,c,ar,alt)
                                assert observed[k,ar]<=bd,('pure',n,d,r,k,ar,h,observed[k,ar],bd)
                                purechecks+=1
        print('PASS n',n,'cumulative graph checks',graphchecks,'pure-subspace checks',purechecks,flush=True)

def test_general(maxn=4,samples=12):
    rng=Random(11732026);checks=0;oddchecks=0
    for n in range(1,maxn+1):
        for r in range(n+1):
            for m in range(n-r+1):
                d=r+2*m
                if not d:continue
                omega=[0]*r+[1<<(r+m+i) for i in range(m)]+[1<<(r+i) for i in range(m)]
                Ks=Counter(tuple(K) for K in all_graph_intersections(n,m,r))
                for h in all_forms(d,omega,rng,samples):
                    a=d-rank(h);s=r-rank(h[:r]);C=[v&((1<<r)-1) for v in h[:r]];c=rank(C)
                    alt=all(not((h[i]>>i)&1) for i in range(r));obs=Counter()
                    for U,cnt in Ks.items():
                        obs[len(U),len(U)-rank([x>>r for x in U]),restriction_rank(h,U)]+=cnt
                    for t in range(min(n,m+r)+1):
                        for ar in range(max(0,t-m),min(t,r)+1):
                            for cap in range(t+1):
                                v=sum(obs[t,ar,k] for k in range(cap+1))
                                bd=lowrank_ar(n,d,r,t,cap,a,s,c,ar,alt)
                                assert v<=bd,('general',n,d,r,t,ar,cap,h,v,bd)
                                checks+=1
                        for cap in (1,3,5):
                            v=sum(count for (tt,ar,rr),count in obs.items() if tt==t and rr<=cap)
                            bd=odd_cap_fixed(n,d,r,t,cap,a,s,c)
                            assert v<=bd,('odd',n,d,r,t,cap,h,v,bd)
                            oddchecks+=1
        print('general bridge PASS n',n,'cumulative inequalities',checks,'odd-cap inequalities',oddchecks,flush=True)

if __name__=='__main__':
    import sys
    test_general() if 'general' in sys.argv else test()
