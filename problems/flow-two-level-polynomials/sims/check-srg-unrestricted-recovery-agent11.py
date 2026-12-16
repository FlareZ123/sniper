#!/usr/bin/env python3
"""Unrestricted strongly regular six-count recovery, two final sparse rows.
Run alongside the three preceding Agent11 checkers (NetworkX + SymPy).
The first four rows are certified by check-srg-six-recovery-agent11.py.
"""
import importlib.util as il
from pathlib import Path
from fractions import Fraction
from itertools import combinations
from collections import Counter
from functools import lru_cache
import math
import networkx as nx
import sympy as S
spec=il.spec_from_file_location('z',Path(__file__).with_name('check-sparse-support-recovery-agent11.py'))
z=il.module_from_spec(spec);spec.loader.exec_module(z);b=z.base

# Complete labeled degree-three generation on eight vertices.
def cubic8():
    out=[]
    def go(ds,m):
        if not any(ds):out.append(m);return
        x=next(i for i,d in enumerate(ds) if d)
        for rr in combinations([i for i in range(x+1,8) if ds[i]],ds[x]):
            d=list(ds);d[x]=0
            for u in rr:d[u]-=1
            go(tuple(d),m|sum(1<<b.ep(8)[x,u] for u in rr))
    go((3,)*8,0);return out

def cycleparts(n,m=3):
    if n==0:yield ();return
    for k in range(m,n+1):
        for r in cycleparts(n-k,k):yield (k,)+r

def appendcycles(g,parts):
    g=g.copy()
    for k in parts:
        v=len(g);g.add_edges_from((v+i,v+(i+1)%k) for i in range(k))
    return g

def supports(n,r):
    # n=r: all disjoint cycles. r=n+1: also one theta or figure-eight
    # component and disjoint cycles. Suppress every degree-two vertex.
    assert r in (n,n+1)
    out=[b.mask(appendcycles(nx.Graph(),p)) for p in cycleparts(n)]
    if r==n+1:
        for rest in range(n-2):
            for cycs in cycleparts(rest):
                k=n+1-rest # sum of path lengths in the unique excess-one component
                for a in range(3,k//2+1):
                    # figure-eight, two loops of lengths a,k-a
                    g=nx.Graph();g.add_node(0)
                    for length in (a,k-a):
                        u=0
                        for _ in range(length-1):v=len(g);g.add_edge(u,v);u=v
                        g.add_edge(u,0)
                    out.append(b.mask(appendcycles(g,cycs)))
                for a in range(1,k//3+1):
                    for bb in range(max(a,2),(k-a)//2+1):
                        c=k-a-bb
                        if c<bb:continue
                        g=nx.Graph();g.add_nodes_from((0,1))
                        for length in (a,bb,c):
                            u=0
                            for _ in range(length-1):v=len(g);g.add_edge(u,v);u=v
                            g.add_edge(u,1)
                        out.append(b.mask(appendcycles(g,cycs)))
    U=z.unique(n,out)
    for m in U:
        G=z.graph(n,m);assert G.number_of_edges() in (n,r) and min(dict(G.degree()).values())>=2 and not list(nx.bridges(G))
    return U

def main():
    T=b.representatives();B,_=b.rows(T)
    W={(0,2),(0,3),(1,2),(1,3),(2,3)};P=b.sub(set(range(4)),{0,1},W);Q=b.sub(set(range(4)),{0,1},W|{(0,1)})
    M=S.Matrix(list(zip(*(b.flow(m) for m in T)))+[r for k,r in B.items() if k[0]<=2 and not(k[0]==2 and k[1] in (P,Q) and k[2] in (P,Q))]);assert M.rank()==56
    L=S.Matrix.hstack(*M.nullspace());L=L*S.diag(*[math.lcm(*[int(x.q) for x in L[:,j]]) for j in range(6)])
    K={m:tuple(int(c) for c in L[i,:]) for i,m in enumerate(T) if any(L[i,:])}
    # For <=12 edges, the only >=3 cores above order 6 have order 7
    # with <=12 edges or order 8 cubic. Certify the atlas slice and cubic census.
    atlas=[b.mask(g) for g in nx.graph_atlas_g() if len(g)==7 and g.number_of_edges()<=12]
    assert len(z.unique(7,atlas))==len(atlas)
    by=Counter()
    for m in atlas:by[m.bit_count()]+=5040//z.aut(7,m)
    assert all(by[e]==math.comb(21,e) for e in range(13))
    c8=cubic8();assert len(set(c8))==len(c8);U8=z.unique(8,c8);assert len(U8)==6
    assert sum(math.factorial(8)//z.aut(8,m) for m in U8)==len(c8)
    cores=[(7,m) for m in atlas if min(dict(z.graph(7,m).degree()).values())>=3]+[(8,m) for m in U8]
    assert len(cores)==28
    print('atlas slice',len(atlas),'cubic8 labeled',len(c8),'core variables',len(cores),flush=True)
    dim=6+len(cores);z.DIM=dim;z.ZERO=(0,)*dim;one=(0,0,0,0)
    @lru_cache(None)
    def ir(n,m):
        if n==6:return {one:tuple(z.aut(n,m)*x for x in K[m])+(0,)*len(cores)} if m in K else {}
        es=b.E(m,n);ds=[sum(u in e for e in es) for u in range(n)];k=min(ds);x=ds.index(k)
        if k>=3:
            i=next(i for i,(nn,h) in enumerate(cores) if n==nn and nx.is_isomorphic(z.graph(n,m),z.graph(n,h)))
            return {one:tuple(z.aut(n,m)*(j==6+i) for j in range(dim))}
        V=[v for v in range(n) if v!=x];d={v:j for j,v in enumerate(V)}
        h=sum(1<<b.ep(n-1)[tuple(sorted((d[u],d[v])))] for u,v in es if x not in (u,v))
        rr=tuple(sorted(d[v] for v in V if tuple(sorted((x,v))) in es));assert len(rr)==k
        out={};a=inj(n-1,h)
        if k==0:z.add(out,a,1,0);z.add(out,a,1-n)
        elif k==1:z.add(out,a,1,1)
        else:
            a2=inj(n-1,h|(1<<b.ep(n-1)[rr]))
            z.add(out,a2,1,2);z.add(out,a,1,3);z.add(out,a2,-1,3)
        if k:
            for w in set(range(n-1))-set(rr):
                hh=h|sum(1<<b.ep(n-1)[tuple(sorted((w,u)))] for u in rr)
                z.add(out,inj(n-1,hh),-1)
        return out
    def inj(n,m):return {} if n<=5 else ir(n,z.rep(n,m))
    v,d,l,m=S.symbols('v d l m');x=(v,d,l,m);R=[]
    for (n,r),num in [((11,12),47),((12,12),9)]:
        ts=supports(n,r);assert len(ts)==num
        print('support',n,r,dict(sorted(Counter(h.bit_count() for h in ts).items())),flush=True)
        p={}
        for h in ts:
            f=z.poly_coefficient(n,h,r)
            if f:z.add(p,inj(n,h),Fraction(f,z.aut(n,h)))
        row=[sum(c[i]*math.prod(u**k for u,k in zip(x,ex)) for ex,c in p.items()) for i in range(dim)]
        assert row[6:]==[0]*len(cores);R.append(row[:6]);print('row',n,r,row[:6],flush=True)
    expected=S.Matrix([[-9858*l+5970*m+8040,480*l-576*m+1656,-9906*l+6882*m+7368,-27870*l+18798*m+24264,-18228*l+12180*m+16464,-10956*l+17868*m-16272],[158,0,158,474,316,-316]])
    assert S.Matrix(R)==expected
    # Earlier exact certificate supplies the first four rows in this same basis.
    A=S.Matrix([[-492,0,12,36,24,600],[966,-24,870,2610,1740,-1356],
        [9480*l-8976*m-8424,-240*l+240*m-456,8520*l-8016*m-9360,25560*l-24048*m-29184,17040*l-16032*m-19824,-13200*l+12192*m+19824],
        [-1134,48,-1134,-3234,-2124,-612]]).col_join(expected)
    det=S.factor(A.det());assert S.expand(det-5032378368*(345*l+21965*m-738956))==0
    assert 738956%5!=0
    print('determinant',det,'; all exact checks PASS',flush=True)
if __name__=='__main__':main()
