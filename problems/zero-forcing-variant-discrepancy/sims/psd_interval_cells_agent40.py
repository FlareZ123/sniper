"""Exact diagnostics for interval-cell PSD forcing count (not proof premises)."""
from fractions import Fraction as F
from itertools import combinations
import random, networkx as nx
B=F(31,20); C=F(221,100); BASE=B*C
LAM=2/B*(C+1)/(C-1)
assert B>=2-1/C and B>=F(3,2) and LAM<=BASE

def ordinary(G,S):
    n=len(G); blue=set(S); intervals={v:[0,None] for v in S}; lane={v:i for i,v in enumerate(S)}; step=0
    while len(blue)<n:
        found=None
        for u in sorted(blue):
            white=set(G[u])-blue
            if len(white)==1:
                found=(u,next(iter(white)));break
        if found is None:return None
        u,v=found;step+=1
        intervals[u][1]=step;intervals[v]=[step,None];lane[v]=lane[u];blue.add(v)
    for I in intervals.values():
        if I[1] is None:I[1]=step+1
    return intervals,lane,step+1

def psd(G,S):
    blue=set(S); frontier=[frozenset(c) for c in nx.connected_components(G.subgraph(set(G)-blue))]; tree={}; depth=0
    while frontier:
        nxt=[];depth+=1
        for c in frontier:
            targets={}
            for u in sorted(blue):
                white=set(G[u])&c
                if len(white)==1:targets.setdefault(next(iter(white)),u)
            if not targets:return None
            children=[frozenset(d) for d in nx.connected_components(G.subgraph(c-set(targets)))]
            tree[c]=(targets,children);nxt.extend(children)
        blue.update(v for c in frontier for v in tree[c][0]);frontier=nxt
    return tree,depth

def minimum_ordinary(G):
    for k in range(1,len(G)+1):
        for S in combinations(sorted(G),k):
            result=ordinary(G,S)
            if result:return k,result

def check(G,S,p,ord_result,psd_result):
    intervals,lane,end=ord_result;tree,t=psd_result;k=len(S)
    for u,v in G.edges():
        assert max(intervals[u][0],intervals[v][0])<=min(intervals[u][1],intervals[v][1])
    act={j: {v for v,(l,r) in intervals.items() if l<=j<r} for j in range(end)}
    assert all(len(a)==p and len({lane[v] for v in a})==p for a in act.values())
    cuts=sorted({0,end}|{i for v in S for i in intervals[v]})
    roots=[frozenset(c) for c in nx.connected_components(G.subgraph(set(G)-set(S)))]
    items=[]
    for l,r in zip(cuts,cuts[1:]):
        occ=[c for c in roots if c&act[l]]
        items.extend((c,l,r,F(1),frozenset(),frozenset(),frozenset()) for c in occ or [None])
    W0=len(items);assert W0<=p*(2*k+1)
    count=k;cells=0
    for j in range(1,t+1):
        new=[];covered=set();refined=0
        for c,l,r,w,U,D,V in items:
            if c is None:new.append((c,l,r,w,U,D,V));continue
            targets,children=tree[c]
            lanes={lane[v] for v in c&act[l]}
            assert all({lane[v] for v in c&act[q]}==lanes for q in range(l,r))
            inner=[v for v in targets if l<intervals[v][0]<intervals[v][1]<r]
            src={targets[v] for v in inner};assert len(src)==len(inner)
            assert not (src&U) and all(intervals[u][0]<=l<r<=intervals[u][1] for u in src)
            cuts=sorted({l,r}|{q for v in targets for q in intervals[v] if l<q<r})
            local=F(0);refined+=len(cuts)-1
            for a,b in zip(cuts,cuts[1:]):
                births=set(targets)&act[a];covered.update(births)
                assert all(set(targets)&act[q]==births for q in range(a,b))
                occ=[d for d in children if d&act[a]]
                assert all([d for d in children if d&act[q]]==occ for q in range(a,b))
                for d in occ or [None]:
                    # Witness vertex can vary inside a span, so verify disjoint component sets instead.
                    sibling=set().union(*(e for e in occ if e!=d)) if occ else set()
                    assert not (sibling&D or sibling&V or sibling&U or sibling&src)
                    u1=U|src;v1=V|births;d1=D|sibling
                    w1=w*B**(-len(src)-max(0,len(occ)-1))*C**(-len(births))
                    assert w1>=BASE**(-p)
                    assert not (u1&d1 or v1&d1)
                    local+=w1;new.append((d,a,b,w1,u1,d1,v1));cells+=1
            assert local<=LAM*w
        expected={v for c,(targets,_) in tree.items() for v in targets if any(item[0]==c for item in items)}
        assert covered==expected
        assert len(covered)<=p*refined
        count+=len(covered);items=new
        assert sum(item[3] for item in items)<=W0*LAM**j
        assert len(items)<=W0*BASE**(p+j)
    assert count==len(G)
    assert len(G)<=k+p*p*(2*k+1)*BASE**p*sum(BASE**j for j in range(1,t+1))
    return cells

def run():
    rng=random.Random(40);cases=0;cells=0
    graphs=[g for g in nx.graph_atlas_g() if len(g) and len(g)<=6]
    graphs += [nx.gnp_random_graph(n,rng.uniform(.15,.6),seed=rng.randrange(2**32)) for n in range(7,11) for _ in range(6)]
    for G in graphs:
        p,o=minimum_ordinary(G);n=len(G)
        for k in range(1,n+1):
            good=[]
            for S in combinations(sorted(G),k):
                P=psd(G,S)
                if P:good.append((S,P))
            if good:
                for S,P in good:
                    cells+=check(G,S,p,o,P);cases+=1
                break
    print('PASS:',len(graphs),'graphs,',cases,'minimum PSD sets,',cells,'cell transitions; B=',BASE,'lambda=',LAM)
if __name__=='__main__':run()
