"""Check kernel polynomials, pendant-path concentration and rooted contractions.
Python 3 + NetworkX; imports the independent fixed-cycle diagnostics in same directory.
"""
import itertools as it
import random
import networkx as nx
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location('fixed_cycle_extrema',Path(__file__).with_name('fixed-cycle-extrema-agent46.py'))
_mod=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_mod)
counts,cycles=_mod.counts,_mod.cycles


def kernel(g,mark=None):
    V=[v for v in g if g.degree(v)!=2 or v==mark]
    if not V:raise ValueError('cycle without marked vertex')
    Vset=set(V);ix={v:i for i,v in enumerate(V)};seen=set();E=[]
    for u in V:
        for v in g[u]:
            if frozenset((u,v)) in seen:continue
            p=u;q=v;t=0
            seen.add(frozenset((p,q)))
            while q not in Vset:
                t+=1
                (w,)=set(g[q])-{p};p,q=q,w
                seen.add(frozenset((p,q)))
            E.append((ix[u],ix[q],t))
    assert len(seen)==g.number_of_edges()
    return len(V),E,None if mark is None else ix[mark]


def polynomial(k,E,mark=None):
    N=sum(t*(t+1)//2 for _,_,t in E);h=0
    for W in range(1,1<<k):
        inside=[];forced=[];factor=1
        for u,v,t in E:
            a=W>>u&1;b=W>>v&1;f=t*(t+1)//2
            if u==v:
                if a:factor*=1+f
            elif a and b:
                if f:inside.append((u,v,f))
                else:forced.append((u,v))
            elif a or b:factor*=t+1
        coeff=0
        for F in range(1<<len(inside)):
            adj=[0]*k;prod=1
            for u,v in forced:adj[u]|=1<<v;adj[v]|=1<<u
            for j,(u,v,f) in enumerate(inside):
                if F>>j&1:adj[u]|=1<<v;adj[v]|=1<<u
                else:prod*=f
            reach=W&-W
            while True:
                x=reach;nr=reach
                while x:
                    b=x&-x;x-=b;nr|=adj[b.bit_length()-1]
                if nr==reach:break
                reach=nr
            if reach==W:coeff+=prod
        N+=factor*coeff
        if mark is not None and W>>mark&1:h+=factor*coeff
    return N,h


def add_path(g,v,t):
    a=v;w=max(g)+1
    for j in range(t):g.add_edge(a,w+j);a=w+j


def leaf_path(g,w):
    assert g.degree(w)==1
    out=[w];p=w;(q,)=g[w]
    while g.degree(q)==2:
        out.append(q);(z,)=set(g[q])-{p};p,q=q,z
    return q,out


def main():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_connected(g) and cycles(g)>0]
    n_poly=n_leaf=n_bridge=n_suppress=n_mark=n_q=0
    for g in atlas:
        N,_=counts(g);d=cycles(g)
        for r in g:
            k,E,m=kernel(g,r);p,h=polynomial(k,E,m)
            assert (p,h)==counts(g,r)
            n_mark+=1
            e=h-len(g)
            assert 0<=e and N-len(g)*(len(g)+1)//2<=len(g)*e
            n_q+=1
        if d>1:
            k,E,m=kernel(g);assert polynomial(k,E)[0]==N;n_poly+=1
        leaves=[v for v in g if g.degree(v)==1]
        for a,b in it.combinations(leaves,2):
            u,A=leaf_path(g,a);v,B=leaf_path(g,b)
            assert not set(A)&set(B)
            h=g.copy();h.remove_nodes_from(A+B)
            assert nx.is_connected(h) and cycles(h)==d
            u=min((u,v),key=lambda r:counts(h,r)[1]);add_path(h,u,len(A)+len(B))
            assert len(h)==len(g) and cycles(h)==d and counts(h)[0]<N
            n_leaf+=1
        for u,v in nx.bridges(g):
            h=nx.contracted_nodes(g,u,v,self_loops=False)
            assert cycles(h)==d
            for r in g:
                s=u if r==v else r
                e0=counts(g,r)[1]-len(g);e1=counts(h,s)[1]-len(h)
                assert e0>=e1
                if g.degree(r)>=2:assert e0>e1
                n_bridge+=1
        for vs in nx.biconnected_components(g):
            if len(vs)<3:continue
            B=g.subgraph(vs)
            for v in B:
                if B.degree(v)!=2:continue
                a,b=B[v]
                if B.has_edge(a,b):continue
                h=nx.contracted_nodes(g,a,v,self_loops=False)
                assert cycles(h)==d and len(h)==len(g)-1
                for r in g:
                    s=a if r==v else r
                    assert counts(g,r)[1]-len(g)>counts(h,s)[1]-len(h)
                    n_suppress+=1
    rng=random.Random(4612041)
    random_graphs=0
    for _ in range(250):
        g=rng.choice(atlas).copy()
        for u,v in rng.sample(list(g.edges),min(2,g.number_of_edges())):
            t=rng.randrange(4)
            if t:
                g.remove_edge(u,v);a=u;w=max(g)+1
                for j in range(t):g.add_edge(a,w+j);a=w+j
                g.add_edge(a,v)
        r=rng.choice(list(g));k,E,m=kernel(g,r)
        assert polynomial(k,E,m)==counts(g,r)
        random_graphs+=1
    print('atlas cyclic graphs:',len(atlas),'unmarked polynomials:',n_poly,'marked polynomials:',n_mark)
    print('leaf-pair improvements:',n_leaf,'bridge/root contractions:',n_bridge,'cyclic-block/root contractions:',n_suppress,'root excess upper bounds:',n_q)
    print('random subdivisions:',random_graphs,'PASS')

if __name__=='__main__':main()
