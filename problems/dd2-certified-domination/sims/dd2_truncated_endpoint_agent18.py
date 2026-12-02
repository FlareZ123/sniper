#!/usr/bin/env python3
"""Bounded-demand / sparse weak-mark DP for bipartite certified domination.
Reproducible checks against the independent exact solver, and direct witnesses.
"""
from collections import Counter
from math import comb
from random import Random
from dd2_vertex_cover_agent18 import cert_vc, brute
from dd2_weak_support_agent18 import data, subs, feasible, gain, adj


def S(n,k):
    return sum(comb(n,j) for j in range(min(n,k)+1))


def truncated_threshold(g,A,q,audit=True):
    """Test saving >=q relative to C0; g has no K1 or K2 components."""
    RA,RB,UA,UB,ma,mb,c0,w=data(g,A)
    if q<=0: return True
    single=Counter(next(iter(e)) for e in ma if len(e)==1)
    multi=[e for e in ma if len(e)>=2]
    K=2*q+sum(single.values())
    us=sorted(UA); bits={x:1<<i for i,x in enumerate(us)}
    ds=sorted(sum(bits[x] for x in d) for d in subs(us,K))
    allm=(1<<len(multi))-1
    INF=len(g)+len(ma)+1
    # Each block stores minimum singleton penalty for covering AT LEAST D,
    # indexed by exact processed multi-mark mask and chosen cardinality.
    dp={(allm,0):{d:(0 if d==0 else INF) for d in ds}}
    for b in sorted(RB):
        nb=sum(bits[x] for x in g[b]&UA)
        mbits=sum(1<<j for j,e in enumerate(multi) if b in e)
        nd={}
        for (m,j),v in dp.items():
            target=(m&~mbits,j)
            if target not in nd: nd[target]={d:INF for d in ds}
            z=nd[target]
            for d in ds: z[d]=min(z[d],v[d])
            if j<q:
                target=(m,j+1)
                if target not in nd: nd[target]={d:INF for d in ds}
                z=nd[target]
                for d in ds: z[d]=min(z[d],v[d&~nb]+single[b])
        dp=nd
        if audit:
            assert len({m for m,j in dp})<=S(len(multi),q),(len(multi),q,dp)
    # g0[D] is the minimum optional B cost (selection and both mark penalties).
    # The weighted excess bound from the deletion identity permits filtering
    # by sum(|mark|-1) <= q-j. This is safe because the promised witness has it.
    g0={d:INF for d in ds}
    for (m,j),v in dp.items():
        excess=sum(len(e)-1 for k,e in enumerate(multi) if m>>k&1)
        if excess>q-j: continue
        for d in ds: g0[d]=min(g0[d],j+m.bit_count()+v[d])
    for I in subs(RA,K):
        F={b for b in UB if g[b]<=I}
        covered=set().union(*(g[b] for b in F)) if F else set()
        D=sum(bits[x] for x in (I&UA)-covered)
        h=sum(bool(e&I) for e in mb)
        if g0[D]<INF and len(I)-len(F)+h-g0[D]>=q: return True
    return False


def endpoint(g,A):
    """Handle every component type (A and B isolates and K2's included)."""
    V=set(range(len(g))); remove={v for v in V if not g[v]}
    for v in V-remove:
        if len(g[v])==1 and len(g[next(iter(g[v]))])==1: remove.add(v)
    keep=sorted(V-remove); idx={v:i for i,v in enumerate(keep)}
    gg=[{idx[x] for x in g[v]} for v in keep]
    AA={idx[v] for v in keep if v in A}
    *_,c0,w=data(gg,AA)
    q=c0+len(remove)-len(A)
    return truncated_threshold(gg,AA,q) and not truncated_threshold(gg,AA,q+1)


def sharp_direct(g,A,q):
    """Independent enumeration of the new strengthened witness theorem."""
    if q<=0:return True
    RA,RB,UA,UB,ma,mb,c0,w=data(g,A)
    K=2*q+sum(len(e)==1 for e in ma)
    for I in subs(RA,K):
        F={b for b in UB if g[b]<=I}
        for Z in subs(RB-F,q):
            if sum(len(e)-1 for e in ma if len(e)>=2 and e<=Z)>q-len(Z):continue
            J=Z|F
            if feasible(g,I,J,UA,UB) and gain(I,J,ma,mb)>=q:return True
    return False


def verify():
    import networkx as nx
    from time import monotonic
    rng=Random(1812); counts=Counter(); start=monotonic()
    def test(G,A,direct=False,kind='small'):
        g=adj(G); expected=brute(g) if len(g)<=11 else cert_vc(g,A)
        assert endpoint(g,A)==(expected==len(A)),('endpoint',kind,G.edges,A,expected)
        counts['endpoint']+=1
        if any(len(C)<3 for C in nx.connected_components(G)):return
        RA,RB,UA,UB,ma,mb,c0,w=data(g,A)
        for q in {c0-len(A),c0-len(A)+1,1,2,3,min(5,len(RA)+1)}:
            ans=expected<=c0-q
            got=truncated_threshold(g,A,q)
            assert got==ans,('threshold',kind,G.edges,A,q,expected,c0,got)
            counts['threshold']+=1
            if direct:
                assert sharp_direct(g,A,q)==ans,('sharp witness',kind,G.edges,A,q)
                counts['witness']+=1
        counts[kind]+=1
    for a in range(1,4):
        for b in range(a,5):
            for mask in range(1<<(a*b)):
                G=nx.Graph();G.add_nodes_from(range(a+b));A=set(range(a))
                G.add_edges_from((i,a+j) for i in range(a) for j in range(b) if mask>>(i*b+j)&1)
                test(G,A,True)
    print('small exhaustive',dict(counts),flush=True)
    for mask in range(1<<16):
        g=[set() for _ in range(8)]
        for i in range(4):
            for j in range(4):
                if mask>>(4*i+j)&1:g[i].add(4+j);g[4+j].add(i)
        A=set(range(4))
        assert endpoint(g,A)==(brute(g)==4),(mask,g)
        counts['4x4']+=1
    print('4x4 exhaustive',dict(counts),flush=True)
    # Random connected dense residual cores, deliberately including many
    # duplicate, nested and overlapping weak-support attachments on both sides.
    for _ in range(400):
        a,b=rng.randint(2,7),rng.randint(2,7)
        G=nx.complete_bipartite_graph(a,b);A=set(range(a));B=set(range(a,a+b))
        for u,v in list(G.edges):
            if G.degree(u)>2 and G.degree(v)>2 and rng.random()<.65:G.remove_edge(u,v)
        for side,opposite in [(A,B),(B,A)]:
            core0=[v for v in sorted(opposite) if G.degree(v)>=2]
            for _ in range(rng.randint(0,5)):
                s=len(G);leaf=s+1;G.add_edge(s,leaf);side.add(s);opposite.add(leaf)
                for x in rng.sample(core0,rng.randint(1,min(4,len(core0)))):G.add_edge(s,x)
        if len(A)>len(B):A,B=B,A
        test(G,A,len(G)<=12,'adversarial')
    print('all checks',dict(counts),'seconds',round(monotonic()-start,2),'PASS',flush=True)

if __name__=='__main__':verify()
