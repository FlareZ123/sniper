#!/usr/bin/env python3
"""Independent exact finite checks of the UST/two-forest route to even-regular Q3.
Not a finite proof of the high-degree limit. Requires networkx and sympy.
"""
from fractions import Fraction as F
from itertools import combinations
import math
import networkx as nx
import sympy as sp


def tree_components(n, edges):
    p=list(range(n));sz=[1]*n
    def root(a):
        while p[a]!=a:
            p[a]=p[p[a]];a=p[a]
        return a
    for a,b in edges:
        a=root(a);b=root(b)
        if a==b:return None
        if sz[a]<sz[b]:a,b=b,a
        p[b]=a;sz[a]+=sz[b]
    out={}
    for i in range(n):out.setdefault(root(i),set()).add(i)
    return list(out.values())


def cut_size(A, edges):
    return sum((a in A)!=(b in A) for a,b in edges)


def forest_count(n, edges):
    # Literal independent enumeration of n-2-edge acyclic spanning subgraphs.
    return sum(tree_components(n,fs) is not None for fs in combinations(edges,n-2))


def tree_cut_sums(n, edges, d):
    # Literal independent tree/edge enumeration; each tree cut weighed 1/c.
    cnt=0;ss=F(0);by_size=[0]*(n//2+1);low_total=0;low_checks=0
    for ts in combinations(edges,n-1):
        if tree_components(n,ts) is None:continue
        cnt+=1;low=[]
        for j in range(n-1):
            A,B=tree_components(n,ts[:j]+ts[j+1:]);s=min(len(A),len(B));c=cut_size(A,edges)
            assert s*(d+1-s)<=c<=s*d
            if d%2==0:assert c>=2 and c%2==0
            ss+=F(1,c);by_size[s]+=1
            if 2*c<d:low.append(ts[j])
        # eps=3/4, delta=1/2 is too large for the relaxed bound; use
        # all four exact thresholds and exact unrelaxed component inequality.
        for delta,eps in [(F(1,2),F(3,4)),(F(1,3),F(2,3)),(F(1,5),F(1,2)),(F(1,10),F(1,3))]:
            low=[]
            for j in range(n-1):
                A,B=tree_components(n,ts[:j]+ts[j+1:]);c=cut_size(A,edges)
                if c<delta*d:low.append(ts[j])
            cc=tree_components(n,[e for e in ts if e not in low]);k=len(cc)
            assert k==len(low)+1
            loc={v:i for i,B in enumerate(cc) for v in B};q=[0]*k
            for a,b in low:q[loc[a]]+=1;q[loc[b]]+=1
            assert sum(q)==2*(k-1)
            for j,B in enumerate(cc):
                c=cut_size(B,edges);s=len(B)
                assert s*(d+1-s)<=c<=delta*d*q[j]
                assert s>=(1-eps)*d*(1-delta*q[j]/eps)
            assert n>=(1-eps)*d*(k-2*delta*(k-1)/eps)
            low_checks+=1;low_total+=len(low)
    assert sum(by_size)==cnt*(n-1)
    return cnt,ss,by_size,low_checks,low_total


def electrical(n,es,d,forest,trees):
    L=sp.zeros(n,n)
    for a,b in es:L[a,a]+=1;L[b,b]+=1;L[a,b]-=1;L[b,a]-=1
    inv=L[:-1,:-1].inv(method='DM')
    G=[[F(inv[i,j]) if i<n-1 and j<n-1 else F(0) for j in range(n)] for i in range(n)]
    R=[[G[i][i]+G[j][j]-2*G[i][j] for j in range(n)] for i in range(n)]
    w=[R[a][b] for a,b in es];W=sum(x*x for x in w)
    assert sum(w)==n-1 and all(F(2,d+1)<=x<=1 for x in w)
    assert (d+1)*W<=3*n-d-3
    for s in range(n):
        z2=sum((R[s][a]-R[s][b])**2 for a,b in es)
        assert 4*F(forest,trees)==W+3*z2
    z=[sum((R[s][a]-R[s][b])/n for s in range(n)) for a,b in es]
    p=[(x+y)/2 for x,y in zip(w,z)];q=[(x-y)/2 for x,y in zip(w,z)]
    S=sum(x*x+y*y for x,y in zip(p,q));A=sum(sum(row) for row in R)/(n*n)
    assert 3*S==W+2*F(forest,trees)-3*A
    assert all(x>=0 for x in p+q)
    return S-F(n-1,n)**2*n/d,W,A


def arc_gap(n,es,d):
    """Direct original stationary vertex first-hit and projected arc trace.
    Neither electrical network nor forest formula is used here.
    """
    arcs=[(x,y) for a,b in es for x,y in [(a,b),(b,a)]];N=len(arcs)
    P=sp.zeros(N,N)
    for i,(a,b) in enumerate(arcs):
        for j,(c,e) in enumerate(arcs):
            if c==b and e!=a:P[i,j]=sp.Rational(1,d-1)
    assert all(sum(P.row(i))==1 and sum(P.col(i))==1 for i in range(N))
    Z=(sp.eye(N)-P+sp.ones(N,N)/N).inv(method='DM')
    Ktr=sum(Z[i,j] for i,(a,b) in enumerate(arcs) for j,(c,e) in enumerate(arcs) if a==c)/d-1
    hit=sp.Rational(0)
    for v in range(n):
        good=[i for i,(a,b) in enumerate(arcs) if b!=v]
        h=(sp.eye(len(good))-P.extract(good,good)).inv(method='DM')*sp.ones(len(good),1)
        # First step chosen uniformly: if initial vertex=v, time=0.
        # Otherwise first step counts one, and good head gives remaining h.
        H=sp.Rational(n-1,n)+sum(h[j] for j,i in enumerate(good) if arcs[i][0]!=v)/N
        hit+=H/n
    return F(hit-Ktr)


def main():
    cases=[]
    for n in range(4,8):cases.append((f'K{n}',nx.complete_graph(n)))
    cases.extend([('K33',nx.complete_bipartite_graph(3,3)),('K44',nx.complete_bipartite_graph(4,4)),
                  ('cube',nx.cubical_graph()),('octahedron',nx.octahedral_graph()),
                  ('triangular_prism',nx.circular_ladder_graph(3))])
    total=0;low=0;count=0
    for name,g in cases:
        g=nx.convert_node_labels_to_integers(g);n=len(g);d=next(iter(dict(g.degree()).values()));es=list(g.edges)
        assert nx.is_connected(g) and all(x==d for x in dict(g.degree()).values())
        T,C,_,checks,nlow=tree_cut_sums(n,es,d);F2=forest_count(n,es)
        assert C==F2 and T>0, (name,C,F2)
        bound,W,A=electrical(n,es,d,F2,T);gap=arc_gap(n,es,d)
        assert 0<=gap<=bound,(name,gap,bound)
        print(f'{name}: n={n} d={d} trees={T} twoforests={F2} F/T={F(F2,T)} Delta={gap} upper={bound}')
        total+=T;count+=checks;low+=nlow
    # A true low-cut example: two dense K_(d+1)-minus-edge blocks
    # joined by two distinct external edges. Check an explicit tree,
    # whose unique cross edge has fundamental cut exactly 2.
    for d in (6,20,100):
        b=d+1;n=2*b;es=[(i*b+a,i*b+c) for i in range(2) for a in range(b) for c in range(a+1,b) if (a,c)!=(0,1)]
        es += [(0,b),(1,b+1)]
        ts=[(2,x) for x in range(b) if x!=2]+[(b+2,b+x) for x in range(b) if x!=2]+[(0,b)]
        assert len(ts)==n-1 and tree_components(n,ts) is not None and cut_size(set(range(b)),es)==2
        for delta,eps in [(F(1,2),F(3,4)),(F(1,5),F(1,2)),(F(1,10),F(1,3))]:
            lowedges=[]
            for j in range(n-1):
                A,B=tree_components(n,ts[:j]+ts[j+1:]);c=cut_size(A,es)
                if c<delta*d:lowedges.append(ts[j])
            cc=tree_components(n,[e for e in ts if e not in lowedges]);k=len(cc)
            assert n>=(1-eps)*d*(k-2*delta*(k-1)/eps)
            if 2<delta*d:assert len(lowedges)==1
        print(f'low-cut two-block sample d={d}: true cut 2 PASS')
    # Exact complete-graph two-forest formula through n=1000. The expected
    # fraction of tree edges with smaller component a converges to Borel(a).
    for n in (10,30,100,300,1000):
        T=n**(n-2);Fc=0;small=0
        for a in range(1,n):
            term=math.comb(n,a)*(a**(a-2) if a>1 else 1)*((n-a)**(n-a-2) if n-a>1 else 1)
            Fc+=term
            if a<=10 and a<n-a:small+=term*a*(n-a)
            elif a<=10 and a==n-a:small+=term*a*(n-a)//2
        assert Fc%2==0
        print(f'K{n}: scaled F/T={float(F(Fc*(n-1),2*T*n)):.9f}; first ten side masses={float(F(small,T*n)):.9f}')
    print(f'PASS: {len(cases)} exact arc-chain/forest identities, {total} enumerated trees, {count} exact cut-partition audits, {low} small-cut instances plus explicit high-degree cut-2 examples.')

if __name__=='__main__':main()
