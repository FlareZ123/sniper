"""Diagnostic for the lane-potential sharpening; imports the independent schedule code."""
from psd_interval_cells_agent40 import ordinary,psd,minimum_ordinary
from fractions import Fraction as F
from itertools import combinations
import random,networkx as nx
A=F(3,2); B=3

def check(G,S,p,o,P):
    intervals,lane,end=o;tree,t=P;k=len(S)
    active={j:{v for v,(l,r) in intervals.items() if l<=j<r} for j in range(end)}
    roots=[frozenset(c) for c in nx.connected_components(G.subgraph(set(G)-set(S)))]
    cuts=sorted({0,end}|{i for v in S for i in intervals[v]})
    items=[]
    for l,r in zip(cuts,cuts[1:]):
        occ=[c for c in roots if c&active[l]]
        available=frozenset(S)
        q=len(available&active[l]); subtotal=F(0)
        for c in occ or [None]:
            w=len(c&active[l]) if c else 0
            h=A**q*B**w if c else F(1)
            items.append((c,l,r,available,h));subtotal+=h
        assert subtotal<=B**p
    W0=sum(x[-1] for x in items);assert W0<=(2*k+1)*B**p
    count=k;transitions=0
    for j in range(1,t+1):
        new=[];covered=set()
        for c,l,r,avail,h in items:
            if c is None:new.append((c,l,r,avail,h));continue
            targets,children=tree[c]
            assert set(targets.values())<=avail
            q=len(avail&active[l]);w=len(c&active[l]);assert h==A**q*B**w
            assert all(len(avail&active[i])==q and len(c&active[i])==w for i in range(l,r))
            inner=[v for v in targets if l<intervals[v][0]<intervals[v][1]<r]
            assert all(targets[v] in active[l] for v in inner)
            m=len(inner);assert q>=m
            avail2=frozenset((set(avail)-set(targets.values()))|set(targets))
            cuts=sorted({l,r}|{i for v in targets for i in intervals[v] if l<i<r})
            subtotal=F(0)
            for a,b in zip(cuts,cuts[1:]):
                births=set(targets)&active[a];d=len(births);covered.update(births)
                q2=len(avail2&active[a]);assert d<=q2<=q-m+d
                occ=[c2 for c2 in children if c2&active[a]]
                ws=[len(c2&active[a]) for c2 in occ];assert sum(ws)==w-d
                sub=F(0)
                for c2,w2 in zip(occ,ws):
                    h2=A**q2*B**w2;new.append((c2,a,b,avail2,h2));sub+=h2;transitions+=1
                if not occ:
                    h2=A**d;new.append((None,a,b,avail2,h2));sub+=h2;transitions+=1
                assert d<=sub<=A**(q-m+d)*B**(w-d)
                subtotal+=sub
            assert subtotal<=3*h
        count+=len(covered);items=new
        total=sum(x[-1] for x in items)
        assert len(covered)<=total<=W0*3**j
    assert count==len(G)
    assert len(G)<=k+(2*k+1)*B**p*sum(3**j for j in range(1,t+1))
    return transitions

def run():
    rng=random.Random(400);cases=0;cells=0
    graphs=[g for g in nx.graph_atlas_g() if len(g) and len(g)<=6]
    graphs += [nx.gnp_random_graph(n,rng.uniform(.15,.65),seed=rng.randrange(2**32)) for n in range(7,11) for _ in range(6)]
    for G in graphs:
        p,o=minimum_ordinary(G);n=len(G)
        for k in range(1,n+1):
            good=[]
            for S in combinations(sorted(G),k):
                P=psd(G,S)
                if P:good.append((S,P))
            if good:
                for S,P in good:cells+=check(G,S,p,o,P);cases+=1
                break
    print('PASS:',len(graphs),'graphs,',cases,'minimum PSD sets,',cells,'cell transitions; base=3')
if __name__=='__main__':run()
