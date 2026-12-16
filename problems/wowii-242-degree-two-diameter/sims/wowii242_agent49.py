#!/usr/bin/env python3
"""Exact tree DP, path-gap charging checks, and sharp families; requires networkx."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
import networkx as nx
import sys

def opt(T, forbid_leaves=False):
    @lru_cache(None)
    def dp(v,p,a,b):
        if a and forbid_leaves and T.degree(v)==1:return 10**9,frozenset()
        ch=[w for w in T[v] if w!=p]
        if not ch and not b:return 10**9,frozenset()
        opts=[[dp(w,v,s,a) for s in (0,1)] for w in ch]
        choices=[int(x[1][0]<x[0][0]) for x in opts]
        if not b and not any(choices):choices[min(range(len(ch)),key=lambda i:opts[i][1][0]-opts[i][0][0])]=1
        cost=a+sum(opts[i][s][0] for i,s in enumerate(choices))
        wit=(frozenset([v]) if a else frozenset()).union(*(opts[i][s][1] for i,s in enumerate(choices)))
        return cost,wit
    root=next(iter(T));k,S=min([dp(root,None,a,0) for a in (0,1)],key=lambda x:x[0])
    assert k==len(S) and all(any(w in S for w in T[v]) for v in T)
    return k,S

def verify(T):
    n=len(T);H={v for v in T if T.degree(v)>=2};k,_=opt(T)
    U={v for v in T if T.degree(v)==2};N=U|{w for v in U for w in T[v]}
    comps=list(nx.connected_components(T.subgraph(N)));c=len(comps)
    x=max(nx.single_source_shortest_path_length(T,next(iter(T))).items(),key=lambda x:x[1])[0]
    y=max(nx.single_source_shortest_path_length(T,x).items(),key=lambda x:x[1])[0]
    P=nx.shortest_path(T,x,y);D=len(P)-1;pset=set(P)
    assert c+D<=2*k and (k>=c+1 if c else k>=2)
    if n<=9:assert not any(all(any(w in S for w in T[v]) for v in T) for j in range(k) for S in combinations(T,j))
    if len(H)<2:return c,k,D,0,0,0
    k2,S=opt(T,True);assert k2==k and S<=H
    sc=list(nx.connected_components(T.subgraph(S)));a=len(sc);assert len(H)<=k+2*a-2
    off=[C for C in comps if not C&pset];used={next(iter(C&U)) for C in off}
    assert used<=H-pset and len(used)==len(off)
    intervals=sorted((min(P.index(v) for v in C&pset),max(P.index(v) for v in C&pset)) for C in comps if C&pset)
    gaps=[hi+1 for (_,hi),(lo,_) in zip(intervals,intervals[1:])];assert all(b-a>=2 for a,b in zip(gaps,gaps[1:]))
    charges=Counter();alls=Counter();double=0
    for g in gaps:
        assert 1<g<D-1 and P[g] not in N
        tr=P[g-1:g+2];assert all(T.degree(v)>=3 for v in tr)
        if all(v in S for v in tr):
            i=next(i for i,C in enumerate(sc) if tr[0] in C);assert set(tr)<=sc[i];alls[i]+=1
        else:charges[next(v for v in tr if v not in S)]+=1
    assert all(q<=len(sc[i])-2 for i,q in alls.items())
    for v,q in charges.items():
        assert q<=2
        if q==1:
            w=next(w for w in T[v] if w not in pset);assert w in H and w not in used;used.add(w)
        else:
            double+=1;w=next(w for w in T[v] if w not in pset and w in U);z=next(z for z in T[w] if z!=v)
            assert w in H-pset and z in H-pset and w not in used and z not in used;used.update([w,z])
    assert len(used)==len(off)+sum(charges.values()) and len(used)<=len(H)-D+1
    assert sum(alls.values())<=k-2*a and c<=len(H)-D+2+k-2*a
    return c,k,D,len(gaps),sum(alls.values()),double

def sharp(t,extra):
    blocks=[2]+[3]*t+[2];h=sum(blocks)+2*(len(blocks)-1);T=nx.path_graph(h);S=set();i=0
    for b in blocks:
        S.update(range(i,i+b))
        if b==3:
            for v in range(i,i+b):T.add_edge(v,len(T))
        i+=b+2
    for v in (0,h-1):
        for _ in range(extra+1):T.add_edge(v,len(T))
    return T,S

if __name__=='__main__':
    nmax=int(sys.argv[1]) if len(sys.argv)>1 else 16
    count=eq=gap=alls=double=0
    for n in range(2,nmax+1):
        for T in nx.nonisomorphic_trees(n):
            c,k,D,g,s,d=verify(T);count+=1;eq+=c+D==2*k;gap+=g;alls+=s;double+=d
        print(n,count,eq,gap,alls,double,flush=True)
    print('census:',count,'equality:',eq,'gap charges:',gap,'all-selected charges:',alls,'double charges:',double,flush=True)
    for t in range(51):
        for extra in (0,1,7):
            T,S=sharp(t,extra);c,k,D,*_=verify(T);assert (c,k,D)==(t+1,3*t+4,5*t+7) and len(S)==k
    print('153 sharp family cases PASS')
