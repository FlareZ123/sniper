"""Finite diagnostics for the ordered-fold theorem. No asymptotic inference."""
from itertools import combinations
from universal_anchor_agent77 import Graph, quotient, pullback, copysets, maximize
from collections import Counter


def homs(F, R):
    n=len(F); candidates=[[v for v in range(len(R)) if F.colors[u]==R.colors[v]] for u in range(n)]
    order=sorted(range(n),key=lambda u:(len(candidates[u]),-sum(F.label(u,v)!=0 for v in range(n))))
    m={}
    def rec(i):
        if i==n:
            yield tuple(m[u] for u in range(n)); return
        u=order[i]
        for v in candidates[u]:
            if any(F.label(u,w) and F.label(u,w)!=R.label(v,z) for w,z in m.items()):continue
            m[u]=v;yield from rec(i+1);del m[u]
    yield from rec(0)


def certificate(F,R):
    fs=list(homs(F,R)); assert fs
    for f in fs:
        if f.count(0)!=1:return None,fs,'A'
        a=f.index(0)
        if any(f[u]==1 and not F.label(u,a) for u in range(len(F))):return None,fs,'P'
    S={0,1};order=[]
    while len(S)<len(R):
        v=next((v for v in range(2,len(R)) if v not in S and all(
            f[u]!=v or any(f[w] in S and F.label(u,w) for w in range(len(F)))
            for f in fs for u in range(len(F)))),None)
        if v is None:return None,fs,'O'
        S.add(v);order.append(v)
    return order,fs,'OK'


def check(F,a,x,y,expected):
    R=quotient(F,a,x,y)
    order,fs,reason=certificate(F,R); assert reason=='OK'
    s,slots,L=maximize(F,R); assert (s,len(L))==expected,(s,len(L),expected)
    # Reorder selected slots in certified order, and recompute literal template edge sets.
    slots=[v for v in order if v in slots]
    L=copysets(F,pullback(R,[0]+[1]*s+slots))
    R2=pullback(R,[0,1]+slots)
    order2,fs2,reason2=certificate(F,R2);assert reason2=='OK'
    b=len(slots);N=2**b;roles=[];component=[];blocks={};centers=[];leaves=[]
    for i in range(N):
        centers.append(len(roles));roles.append(0);component.append(i)
        ls=[]
        for _ in range(s+(i%2)):
            ls.append(len(roles));roles.append(1);component.append(i)
        leaves.append(ls)
    for t,slot in enumerate(slots,1):
        for start in range(0,N,2**t):
            v=len(roles);roles.append(slot);component.append(None);blocks[v]=set(range(start,start+2**t))
    def allow(i,j):
        if i not in blocks and j not in blocks:return component[i]==component[j]
        if i not in blocks:return component[i] in blocks[j]
        if j not in blocks:return component[j] in blocks[i]
        return blocks[i]<=blocks[j] or blocks[j]<=blocks[i]
    H=pullback(R,roles,allow);expected_sets=set();star_totals=[]
    for i in range(N):
        canonical=[next(v for v,B in blocks.items() if roles[v]==slot and i in B) for slot in slots]
        star_totals.append(len(list(combinations(leaves[i],s))))
        for ls in combinations(leaves[i],s):
            actual=[centers[i],*ls,*canonical]
            for _,edges in L:
                es=tuple(sorted((min(actual[u],actual[v]),max(actual[u],actual[v]),H.label(min(actual[u],actual[v]),max(actual[u],actual[v]))) for u,v,_ in edges))
                expected_sets.add((tuple(sorted(actual)),es))
    brute=copysets(F,H);assert brute==expected_sets
    degree=Counter(v for vs,_ in brute for v in vs)
    for i in range(N):assert degree[centers[i]]==len(L)*star_totals[i]
    for v,D in blocks.items():assert degree[v]==len(L)*sum(star_totals[i] for i in D)
    assert all(degree[v]>0 for v in range(len(H)))
    print(f'k={len(F)} homs={len(fs)} restricted={len(fs2)} s={s} slots={slots} lambda={len(L)} host={len(H)} copies={len(brute)} PASS')
    return len(H),len(brute)


def graph(colors,edges,oriented=False):
    F=Graph(colors)
    for u,v in edges:F.edge(u,v,1,oriented)
    return F


if __name__=='__main__':
    edges=[(0,1),(0,2),(0,3),(1,3),(3,4)]
    clique=[(0,1),(0,2),(0,3),(1,2),(1,3),(0,4),(1,5)]
    cases=[(graph('rbbbg',edges),0,1,2,(2,2)),(graph('rbbbg',edges,True),0,1,2,(2,2)),
           (graph('rrbbgy',clique),0,2,3,(2,1)),(graph('rrbbgy',clique,True),0,2,3,(2,1))]
    totaln=totalc=0
    for case in cases:
        n,c=check(*case);totaln+=n;totalc+=c
    # Negative control: height-one K2,2 folds, but neither a role is singleton.
    F=graph('bbbb',[(0,2),(0,3),(1,2),(1,3)],True)
    R=quotient(F,0,2,3);order,fs,reason=certificate(F,R)
    assert reason=='A' and any(f.count(0)==2 for f in fs)
    print(f'negative height-one K2,2: homs={len(fs)} rejects={reason} PASS')
    print(f'{len(cases)} positive cases, {totaln} vertices, {totalc} literal copy sets PASS')
