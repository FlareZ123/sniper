#!/usr/bin/env python3
"""Independent literal regression for matching-slot recovery rows."""
from collections import Counter
from itertools import combinations
from random import Random
from golden_recovery_rank_agent93 import (
    C, disjoint_cap, occupancy_bounds, slot_count,
)

def pc(x):return x.bit_count()

def masks(n):return range(1<<n)

def literal_coefficients():
    checks=0
    for q in range(1,5):
        for w in range(3):
            r=q+w
            for a in range(q+1):
                for i in range(q-a+1):
                    j=q-a-i
                    for h in range(min(i,w)+1):
                        if i-h+j>q:continue
                        L0=((1<<(i-h))-1)|(((1<<h)-1)<<q)
                        R0=((1<<j)-1)<<(i-h)
                        counts=Counter()
                        for L in masks(r):
                            if L&L0:continue
                            for R in masks(q):
                                if R&R0 or L&R:continue
                                b=r-pc(L)-pc(R)
                                if b>=0:counts[b,pc(R),pc(L>>q)]+=1
                        for b in range(r+1):
                            for s in range(q+1):
                                for k in range(w+1):
                                    assert disjoint_cap(r,q,a,b,i,h,s,k)==counts[b,s,k]
                                    checks+=1
    return checks

def literal_marked():
    checks=0
    for q in range(1,5):
        for w in range(3):
            r=q+w
            for L in masks(r):
                for R in masks(q):
                    u,v,p=pc(L),pc(R),pc(L&R)
                    counts=Counter()
                    l=L
                    while True:
                        z=R&~l
                        while True:
                            counts[pc(l),pc(z),pc(l>>q)]+=1
                            if not z:break
                            z=(z-1)&(R&~l)
                        if not l:break
                        l=(l-1)&L
                    for i in range(u+1):
                        for j in range(v+1):
                            H=tuple(range(min(i,w)+1))
                            for m in range(1,1<<len(H)):
                                hset=tuple(h for h in H if m>>h&1)
                                lo,hi=occupancy_bounds(r,q,u,v,p,i,j,hset)
                                n=sum(counts[i,j,h] for h in hset)
                                assert lo<=n<=hi
                                checks+=1
    return checks

def build_graph(r,q,t,missing,mark_edges):
    n=r+q+t;adj=[0]*n
    def add(i,j):adj[i]|=1<<j;adj[j]|=1<<i
    for X in (range(r),range(r,r+q)):
        for i,j in combinations(X,2):add(i,j)
    for i in range(q):
        for j in range(r):
            if (i,j) not in missing:add(r+i,j)
    for i,j in mark_edges:add(i,j)
    return adj

def all_cliques(adj):
    n=len(adj);cl=[True]*(1<<n)
    for X in range(1,1<<n):
        b=X&-X;i=b.bit_length()-1;Y=X^b
        cl[X]=cl[Y] and not(Y&~adj[i])
    return [X for X in range(1<<n) if cl[X]]

def profiles(cl,r,q,t,size):
    out=Counter();K=(1<<r)-1;Q=(1<<q)-1
    for X in cl:
        if pc(X)!=size:continue
        A=X>>(r+q);L=X&K;R=(X>>r)&Q
        out[A,pc(L),pc(L>>q)]+=1
    return out

def graph_rows(seed=9320261207,rounds=4000):
    rng=Random(seed);eligible=checks=0;slots=0;no_cut_checks=0
    for _ in range(rounds):
        q=rng.randrange(2,5);w=rng.randrange(1,3);r=q+w;t=rng.randrange(1,4)
        n=r+q+t
        missing={(i,i)for i in range(q)}
        missing.update((i,j)for i in range(q)for j in range(r)if rng.random()<0.45)
        medges=[(i,j) for j in range(r+q,n) for i in range(j) if rng.random()<0.5]
        adj=build_graph(r,q,t,missing,medges);cl=all_cliques(adj)
        if max(map(pc,cl))!=r:continue
        R=[X for X in cl if pc(X)==r];Q=[X for X in cl if pc(X)==q]
        # Check zero-cut component characterization independently.
        links=[set()for _ in range(r+q)]
        for i,j in missing:links[r+i].add(j);links[j].add(r+i)
        seen=set();balanced=[]
        for i in range(r+q):
            if i in seen:continue
            comp={i};stack=[i]
            while stack:
                x=stack.pop()
                for y in links[x]-comp:comp.add(y);stack.append(y)
            seen|=comp
            L={x for x in comp if x<r};T={x-r for x in comp if x>=r}
            if T and len(L)==len(T):balanced.append(sum(1<<x for x in T))
        zero={0}
        for z in balanced:zero|={s|z for s in zero}
        literal=set()
        for S in masks(q):
            full=all(not(S>>i&1) or (j<q and S>>j&1) for i,j in missing)
            if full and not any(not(S>>i&1) and j<q and S>>j&1 for i,j in missing):literal.add(S)
        assert literal==zero;no_cut_checks+=1
        if not all(any(not X&Y for Y in Q) for X in R):continue
        # The proof only needs exterior existence, not an upper bound q.
        eligible+=1
        rp=profiles(cl,r,q,t,r);qp=profiles(cl,r,q,t,q)
        for (B,i,k),nR in rp.items():
            b=pc(B);s=r-b-i
            upper=sum(nQ*disjoint_cap(r,q,pc(A),b,j,h,s,k)
                      for (A,j,h),nQ in qp.items() if not A&B)
            assert nR<=upper
            checks+=1
        # Unmarked full-switch positive demand, exact rank intervals.
        g=Counter();d=Counter()
        for S in masks(q):
            if any(S>>i&1 and not(j<q and S>>j&1) for i,j in missing):continue
            s=pc(S);g[s]+=1
            L=[(i,j)for i,j in missing if not(S>>i&1) and j<q and S>>j&1]
            # independent matching computation
            def mt(edges):
                if not edges:return 0
                i,j=edges[0]
                return max(mt(edges[1:]),1+mt([e for e in edges if e[0]!=i and e[1]!=j]))
            d[s,mt(L)]+=1
        for ell in range(1,q//2+1):
            ranks=tuple(range(ell,q-ell+1))
            for lo in range(len(ranks)):
                for hi in range(lo+1,len(ranks)+1):
                    I=ranks[lo:hi]
                    demand=sum(n for (s,m),n in d.items() if s in I and m>=ell)
                    upper=sum(nQ*sum(min(g[s],C(pc(A),s-i)) for s in I)
                              for (A,i,h),nQ in qp.items() if pc(A)>=ell and h==0)
                    assert demand<=upper
                    checks+=1
    return eligible,checks,no_cut_checks

def strict_example():
    r,q,t=4,3,1
    # Active SCC {0,1}, predecessor 2. Exactly one positive-demand
    # full switch S={0,1}. Both matrices have the same compressed poset.
    fixed={(0,0),(1,1),(2,2),(0,1),(1,0)}
    mark=[(0,7),(3,7),(6,7)] # K0, unmatched K3, Q2
    adj=build_graph(r,q,t,fixed|{(2,0)},mark)
    alt=build_graph(r,q,t,fixed|{(2,1)},mark)
    cl=all_cliques(adj);cl2=all_cliques(alt)
    assert max(map(pc,cl))==r and max(map(pc,cl2))==r
    S=(1<<0)|(1<<1)
    K_S=(1<<3)|(1<<2)|(1<<4)|(1<<5)
    assert K_S in cl and K_S in cl2
    assert not any(pc(X)==q and not X&K_S for X in cl)
    assert any(pc(X)==q and not X&K_S for X in cl2)
    qp=profiles(cl,r,q,t,q)
    old=sum(n*C(pc(A),2-i) for (A,i,h),n in qp.items() if A)
    new=sum(n*C(pc(A),2-i) for (A,i,h),n in qp.items() if A and h==0)
    assert old==2 and new==0
    # Actual mark has u=2, v=1, p=0; both matrices have same state.
    # The alternative admits the size-one cover T={1}, compatible with
    # this state, while the actual required q-clique has zero slot support.
    return old,new

if __name__=='__main__':
    print('EXACT disjoint coefficients',literal_coefficients())
    print('EXACT marked slot interval bounds',literal_marked())
    print('EXACT graph rows: eligible, inequalities, zero-cut checks',graph_rows())
    print('STRICT aggregate vs slot-aware',strict_example())
