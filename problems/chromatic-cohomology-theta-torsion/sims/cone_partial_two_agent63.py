#!/usr/bin/env python3
"""Exact recurrence and independent integer presentation checks.
Dependencies: networkx, sympy. Run --max-states 4000 --max-m 6.
No floating point. A block reduction failure means the graph is not included.
"""
from collections import Counter, defaultdict
from itertools import product
import argparse
import networkx as nx
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

# Sparse nonnegative polynomials (Counter indexed by degree).
def one(): return Counter({0: 1})
def geom(n): return Counter({i: 1 for i in range(max(0,n))})
def shift(p,k): return Counter({i+k:a for i,a in p.items() if a})
def add(*ps):
    out=Counter()
    for p in ps: out.update(p)
    return +out

def mul(p,q):
    z=Counter()
    for i,a in p.items():
        for j,b in q.items(): z[i+j]+=a*b
    return +z

def power(p,n):
    z=one()
    for _ in range(n): z=mul(z,p)
    return z

def subtract(p,q):
    z=p.copy(); z.subtract(q)
    assert all(v>=0 for v in z.values()),(p,q,z)
    return +z

# Terminal modules indexed by U, P, D (diagonal); all are symmetric.
# The coefficient ring and polynomial f may be arbitrary, monic of degree r.
def series(p,q,r):
    W,V,L,s=geom(r),geom(r-1),geom(r-2),shift(one(),r-2)
    out=[Counter(),Counter(),Counter()]
    table={(0,0):[(0,W)],(0,1):[(0,V)],(0,2):[(0,one())],
           (1,0):[(0,V)],(1,1):[(0,L),(2,s)],(1,2):[(1,one())],
           (2,0):[(0,one())],(2,1):[(1,one())],(2,2):[(2,one())]}
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            c=mul(a,b)
            for k,f in table[i,j]: out[k].update(mul(c,f))
    return out

def parallel(p,q):
    out=[Counter(),Counter(),Counter()]
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            if not a or not b: continue
            assert {i,j}!={1,2},'opposite-parity terminals'
            out[max(i,j)].update(mul(a,b))
    return out

def block_module(H,r):
    G=nx.Graph(H); u,v=next(iter(G.edges()))
    mods={frozenset(e):[Counter(),one(),Counter()] for e in G.edges()}
    while len(G)>2:
        w=next((x for x in G if x not in (u,v) and G.degree(x)==2),None)
        if w is None: raise ValueError('not a reducible width-two block')
        a,b=list(G[w]); p=mods.pop(frozenset((a,w)));q=mods.pop(frozenset((b,w)))
        f=series(p,q,r);G.remove_node(w); key=frozenset((a,b))
        if key in mods: f=parallel(mods[key],f)
        G.add_edge(a,b);mods[key]=f
    assert len(mods)==1
    return next(iter(mods.values()))

def graph_poly(H,r):
    if r==1: return Counter() if H.number_of_edges() else one()
    assert r>=2 and nx.is_bipartite(H)
    z=power(geom(r),nx.number_connected_components(H))
    for S in nx.biconnected_components(H):
        u,p,d=block_module(H.subgraph(S),r)
        z=mul(z,add(mul(u,geom(r)),mul(p,geom(r-1)),d))
    return z

def cone_polys(H,m):
    d=m-1;U=graph_poly(H,d);D=Counter();nodes=list(H)
    for mask in range(1<<len(nodes)):
        S=[v for i,v in enumerate(nodes) if mask>>i&1]
        D.update(shift(graph_poly(H.subgraph(S),d-1),len(S)))
    V=subtract(D,U)
    return add(mul(U,geom(m)),mul(V,geom(m-1))),shift(V,d)

# Independent literal Q_r(G) matrix, without the support or TTSP recurrence.
# Each relation is a monomial multiple of the divided difference of X^r.
def direct_ring(G,r):
    vs=list(G); N=len(vs);pos={v:i for i,v in enumerate(vs)}
    mon=defaultdict(list)
    for e in product(range(r),repeat=N): mon[sum(e)].append(e)
    rows=defaultdict(list)
    lookup={g:{e:i for i,e in enumerate(vs0)} for g,vs0 in mon.items()}
    for uv in G.edges():
        i,j=(pos[v] for v in uv); rest=[k for k in range(N) if k not in (i,j)]
        for ext in product(range(r),repeat=N-2):
            base=[0]*N
            for k,e in zip(rest,ext): base[k]=e
            for b in range(r):
                degree=sum(ext)+r-1+b; row={}
                for e in range(b,r):
                    base[i]=e;base[j]=r-1+b-e
                    row[lookup[degree][tuple(base)]]=1
                rows[degree].append(row)
    free=Counter();tors=defaultdict(list)
    for g,vs0 in mon.items():
        # Exact unimodular unit pivots; residual Smith matrix can be small.
        rr=rows[g]; nc=len(vs0); active=set(range(nc)); piv=0
        while True:
            cand=[(len(v),i,k,a) for i,v in enumerate(rr) for k,a in v.items() if abs(a)==1]
            if not cand: break
            _,i,k,a=min(cand); row=rr.pop(i);active.remove(k);piv+=1
            for v in rr:
                c=v.pop(k,0)*a
                if c:
                    for col,val in row.items():
                        if col==k:continue
                        t=v.get(col,0)-c*val
                        if t:v[col]=t
                        else:v.pop(col,None)
            rr=[v for v in rr if v]
        nz=[]
        if rr and active:
            cols=sorted(set().union(*(set(row) for row in rr)))
            M=Matrix([[row.get(k,0) for k in cols] for row in rr])
            S=smith_normal_form(M,domain=ZZ)
            nz=[abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]]
        free[g]=nc-piv-len(nz);tors[g]=[a for a in nz if a>1]
    return +free,{g:sorted(v) for g,v in tors.items() if v}

def cycle_poly(n,r):
    if r==1:return Counter()
    W,V,L,s=geom(r),geom(r-1),geom(r-2),shift(one(),r-2);k=n//2-1
    a=Counter()
    for j in range(k):a.update(mul(power(V,2*(k-1-j)),power(s,j)))
    return mul(mul(W,V),add(power(s,k),mul(mul(L,V),a)))

def cycle_support(n,r):
    W,V=geom(r),geom(r-1)
    mat=[[one(),shift(W,1)],[one(),shift(V,1)]]
    T=[[one(),Counter()],[Counter(),one()]]
    for _ in range(n):T=[[add(*(mul(T[i][k],mat[k][j]) for k in range(2))) for j in range(2)] for i in range(2)]
    return add(subtract(add(T[0][0],T[1][1]),power(shift(V,1),n)),shift(cycle_poly(n,r),n))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-states',type=int,default=3000);ap.add_argument('--max-m',type=int,default=5);ap.add_argument('--max-atlas-n',type=int,default=5);a=ap.parse_args()
    counts=Counter()
    for H in nx.graph_atlas_g():
        N=len(H)
        if N>a.max_atlas_n or not nx.is_bipartite(H):continue
        try:graph_poly(H,3)
        except ValueError:continue
        counts['graphs']+=1
        for m in range(3,a.max_m+1):
            r=m-1
            U=graph_poly(H,r)
            if r**N<=a.max_states:
                f,t=direct_ring(H,r);assert f==U and not t,(H.edges(),r,f,U,t);counts['monic']+=1
            f,t=cone_polys(H,m)
            if H.number_of_edges():
                assert min(t)==2*m-3
                assert set(t)==set(range(min(t),max(t)+1))
                assert t[min(t)]==(H.number_of_edges() if m>=4 else N-nx.number_connected_components(H))
            else:assert not t
            if m**(N+1)>a.max_states:continue
            G=H.copy();hub=N;G.add_node(hub);G.add_edges_from((hub,v) for v in H)
            df,dt=direct_ring(G,m);expected={i:[m]*v for i,v in t.items()}
            assert (df,dt)==(f,expected),(H.edges(),m,df,dt,f,expected);counts['cones']+=1
    for n in range(4,18,2):
        H=nx.cycle_graph(n)
        for m in range(3,10):
            U=cycle_poly(n,m-1);D=cycle_support(n,m-2);Z=shift(subtract(D,U),m-1)
            assert U==graph_poly(H,m-1)
            if n<=8:assert cone_polys(H,m)[1]==Z
            top=(n//2+2 if m==3 else n+4 if m==4 else 4*m-8 if n==4 else n*(m-3)+3)
            # A3: delta max=2+alpha; A4: delta max=n+4.
            assert max(Z)==top,(n,m,max(Z),top)
            assert min(Z)==2*m-3 and set(Z)==set(range(min(Z),max(Z)+1))
            counts['cycles']+=1
    print('PASS',dict(counts),flush=True)
if __name__=='__main__':main()
