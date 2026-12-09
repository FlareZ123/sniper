"""Finite diagnostics for clean-low-mark and sphere curvature theorems."""
import itertools as it
import random
from collections import Counter
from functools import lru_cache
import networkx as nx

def neighbors(G,x): return set(G[x]) | {x}
def ball(G,x): return set().union(*(neighbors(G,y) for y in neighbors(G,x)))
def cover(G,C): return set().union(*(neighbors(G,y) for y in C)) if C else set()

def optimum(G,X):
    X=tuple(sorted(X,key=repr));n=len(X);full=(1<<n)-1
    masks=[sum(1<<j for j,x in enumerate(X) if x==v or G.has_edge(x,v)) for v in G]
    opts=[tuple(m for m in set(masks) if m>>j&1) for j in range(n)]
    conf=[0]*n
    for j in range(n):
        for m in opts[j]:conf[j]|=m
    @lru_cache(None)
    def gamma(m):
        if not m:return 0
        j=(m&-m).bit_length()-1
        return 1+min(gamma(m&~c) for c in opts[j])
    @lru_cache(None)
    def rho(m):
        if not m:return 0
        j=(m&-m).bit_length()-1
        return max(rho(m&~(1<<j)),1+rho(m&~conf[j]))
    return gamma(full),rho(full)

def subdivide_targets(G,X):
    H=G.copy()
    for i,(u,v) in enumerate(list(G.edges)):
        if u in X and v in X:
            H.remove_edge(u,v);H.add_edges_from([(u,('split',i)),(('split',i),v)])
    return H

def low_reduction(G,E,X):
    X=set(X);D=set();P=set();rem=X.copy()
    while rem:
        choice=None
        for x in rem:
            d=G.degree(x);ring=list(E.neighbors_cw_order(x));idx={v:i for i,v in enumerate(ring)}
            if d<=3:choice=(x,set(ring) or {x});break
            M=set(ring)&rem
            if d==4 and M:
                choice=(x,set(ring)-{next(iter(M))});break
            if d==5:
                pairs=[(u,v) for u,v in it.combinations(M,2) if (idx[u]-idx[v])%5 not in (1,4)]
                if pairs:choice=(x,set(ring)-set(pairs[0]));break
        if choice is None:break
        x,C=choice;Y=ball(G,x)&rem
        assert len(C)<=3 and Y<=cover(G,C),(G.edges,x,rem,C,Y-cover(G,C))
        P.add(x);D|=C;rem-=Y
    for comp in nx.connected_components(G.subgraph(rem)):
        assert len(comp)<=3 and G.subgraph(comp).number_of_edges()==len(comp)*(len(comp)-1)//2
    H=subdivide_targets(G,rem)
    assert nx.check_planarity(H)[0]
    for x in rem:assert ball(G,x)&rem==ball(H,x)&rem
    for v in H:
        A=neighbors(H,v)&rem
        assert any(A<=neighbors(G,u) for u in G)
    assert all(v not in ball(G,u) for u,v in it.combinations(P,2))
    assert all(v not in ball(G,u) for u in P for v in rem)
    if len(X)<=16:
        g,r=optimum(G,X);assert g<=3*r
        gr,rr=optimum(G,rem);assert gr<=3*rr-(bool(rem))
        assert len(D)+gr<=3*r
    return len(P),len(rem)

def curvature(G,E):
    good=set()
    for x in G:
        d=G.degree(x);ring=list(E.neighbors_cw_order(x))
        if d<=4:good.add(x);continue
        if d!=5:continue
        y=next((v for v in ring if G.degree(v)<=5),None)
        if y is not None:
            C=set(ring)-{y};assert ball(G,x)<=cover(G,C);good.add(x);continue
        for i,u in enumerate(ring):
            v=ring[(i+1)%5]
            if G.degree(u)<=6 and G.degree(v)<=6:
                z=next(w for w in set(G[u])&set(G[v]) if w!=x and
                       (E.next_face_half_edge(u,v)[1]==w or E.next_face_half_edge(v,u)[1]==w))
                C=(set(ring)-{u,v})|{z};assert ball(G,x)<=cover(G,C);good.add(x);break
    assert sum(6-G.degree(x) for x in good)>=12
    return len(good)

def ico(k):
    G=nx.icosahedral_graph();E=nx.check_planarity(G)[1];faces=[];seen=set()
    for a,b in E.edges:
        if (a,b) not in seen:faces.append(E.traverse_face(a,b,seen))
    H=nx.Graph();ids={}
    for face in faces:
        ps={}
        for a in range(k+1):
            for b in range(k-a+1):
                c=k-a-b;key=tuple(sorted((v,t) for v,t in zip(face,(a,b,c)) if t))
                i=ids.setdefault(key,len(ids));ps[(a,b)]=i;H.add_node(i)
        for (a,b),i in ps.items():
            for da,db in [(1,0),(0,1),(1,-1)]:
                if (a+da,b+db) in ps:H.add_edge(i,ps[(a+da,b+db)])
    assert len(H)==10*k*k+2 and H.number_of_edges()==3*len(H)-6
    return H

def flip(G,rng,min_degree=3,max_degree=13):
    for _ in range(20):
        x,y=rng.choice(list(G.edges))
        if min(G.degree(x),G.degree(y))<=min_degree:continue
        c=list(set(G[x])&set(G[y]))
        if len(c)!=2:continue
        a,b=c
        if G.has_edge(a,b) or max(G.degree(a),G.degree(b))>=max_degree:continue
        G.remove_edge(x,y);G.add_edge(a,b);return True
    return False

def main():
    rng=random.Random(3145322);atlas=0;random_tests=0;triangulations=0;residual=0
    for G in nx.graph_atlas_g():
        if len(G)<4 or G.number_of_edges()!=3*len(G)-6:continue
        ok,E=nx.check_planarity(G)
        if not ok:continue
        triangulations+=1;curvature(G,E)
        L=[x for x in G if G.degree(x)<=5]
        for m in range(1,1<<len(L)):
            a,b=low_reduction(G,E,{x for i,x in enumerate(L) if m>>i&1});atlas+=1;residual+=bool(b)
    for k in (1,2,3,4):
        G=ico(k)
        for _ in range(120):
            for __ in range(rng.randrange(1,12)):flip(G,rng)
            ok,E=nx.check_planarity(G);assert ok;triangulations+=1;curvature(G,E)
            L=[x for x in G if G.degree(x)<=5]
            for __ in range(4):
                X=set(rng.sample(L,rng.randrange(1,min(16,len(L))+1)))
                a,b=low_reduction(G,E,X);random_tests+=1;residual+=bool(b)
    G=ico(2);h=Counter()
    for x in G:
        S=ball(G,x)-neighbors(G,x);hist=Counter(len(neighbors(G,y)&S) for y in G)
        assert len(S)==10 and max(hist)==3
        h[(G.degree(x),tuple(sorted(hist.items())))]+=1
    print('triangulations',triangulations,'atlas subsets',atlas,'random subsets',random_tests,'nonempty clustered residuals',residual)
    print('42-vertex obstruction shell histograms',dict(h))
if __name__=='__main__':main()
