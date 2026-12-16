#!/usr/bin/env python3
"""Exact diagnostics for square transfer and bounded-deletion regularity.
No external dependency except networkx graph atlas. Integer indices, finite-field ranks.
"""
from itertools import combinations
from collections import defaultdict
import random

def rank_mod(columns, p):
    if p == 2:
        basis={}
        for col in columns:
            x=0
            for i,c in col.items():
                if c&1:x^=1<<i
            while x:
                i=x.bit_length()-1
                if i in basis:x^=basis[i]
                else:basis[i]=x;break
        return len(basis)
    basis={}
    for col in columns:
        x={i:c%p for i,c in col.items() if c%p}
        while x:
            i=max(x);c=x[i]
            if i not in basis:
                a=pow(c,-1,p);basis[i]={j:v*a%p for j,v in x.items()};break
            for j,v in basis[i].items():
                q=(x.get(j,0)-c*v)%p
                if q:x[j]=q
                else:x.pop(j,None)
    return len(basis)

def edges_from(adj):
    return [(i,j) for i in range(len(adj)) for j in range(i+1,len(adj)) if j in adj[i]]

def faces_d2(adj):
    """H=G complement, triangle-free. Return all D2 triangles/tetrahedra."""
    n=len(adj);tri=[];tet=[]
    for a,b,c in combinations(range(n),3):
        if (int(b in adj[a])+int(c in adj[a])+int(c in adj[b]))==2:tri.append((a,b,c))
    for a,b,c,d in combinations(range(n),4):
        S={a,b,c,d}
        if all(len(adj[x]&S)==2 for x in S):tet.append((a,b,c,d))
    return tri,tet

def ranks_d2(adj,p):
    n=len(adj);tri,tet=faces_d2(adj);pairs={e:i for i,e in enumerate(combinations(range(n),2))};it={t:i for i,t in enumerate(tri)}
    r2=rank_mod(({pairs[t[:k]+t[k+1:]]:(-1)**k for k in range(3)} for t in tri),p)
    r3=rank_mod(({it[t[:k]+t[k+1:]]:(-1)**k for k in range(4)} for t in tet),p)
    return len(tri)-r2-r3,len(tet)-r3

def square_formula(adj,p):
    n=len(adj);ed={e:i for i,e in enumerate(edges_from(adj))};sq=[]
    for a,b,c,d in faces_d2(adj)[1]:
        S={a,b,c,d};u,v=sorted(adj[a]&S);w=next(iter(S-{a,u,v}));sq.append((a,u,w,v))
    cols=[];diag_cols=defaultdict(list);idx=defaultdict(dict)
    for si,s in enumerate(sq):
        col={}
        for k in range(4):
            a,b=s[k],s[(k+1)%4];col[ed[tuple(sorted((a,b)))]]=1 if a<b else -1
        cols.append(col)
        for k in (0,1):
            a,w,b,z=s[k],s[(k+1)%4],s[(k+2)%4],s[(k+3)%4]
            if a>b:w,z=z,w
            d=tuple(sorted((a,b)))
            for u,sgn in ((w,1),(z,-1)):
                if u not in idx[d]:idx[d][u]=len(idx[d])
                diag_cols[d].append((si,idx[d][u],sgn))
    marks=sum(len(vals)//2 for vals in diag_cols.values())
    rank_phi=sum(max(0,len(idx[d])-1) for d in idx)
    dim_L=marks-rank_phi
    # In tetrahedron boundary the two oriented triangulations have opposite signs.
    rows=[{} for s in sq];offsets={};offset=0
    for d in idx:offsets[d]=offset;offset+=len(idx[d])
    for si,s in enumerate(sq):
        for k in (0,1):
            a,w,b,z=s[k],s[(k+1)%4],s[(k+2)%4],s[(k+3)%4]
            if a>b:w,z=z,w
            d=tuple(sorted((a,b)));sign=1 if k==0 else -1
            for u,sgn in ((w,sign),(z,-sign)):rows[si][offsets[d]+idx[d][u]]=sgn
    b3=len(sq)-rank_mod(rows,p)
    b2=len(sq)-rank_mod(cols,p)-dim_L+b3
    return b2,b3

def restrict(adj,W):
    W=list(W);m={v:i for i,v in enumerate(W)}
    return [set(m[u] for u in adj[v] if u in m) for v in W]

def triangle_free(adj):
    return all(not (adj[i]&adj[j]) for i,j in edges_from(adj))

def from_edges(n,E):
    A=[set() for _ in range(n)]
    for i,j in E:A[i].add(j);A[j].add(i)
    return A

def random_H(n,rng):
    A=[set() for _ in range(n)];pairs=list(combinations(range(n),2));rng.shuffle(pairs);p=rng.random()
    for i,j in pairs:
        if not (A[i]&A[j]) and rng.random()<p:A[i].add(j);A[j].add(i)
    return A

def incidence_quadrangulation(F):
    V=sorted(set(v for f in F for v in f));E=sorted(set(e for f in F for e in combinations(sorted(f),2)));F=list(map(tuple,F))
    iv={v:i for i,v in enumerate(V)};ie={e:len(V)+len(F)+i for i,e in enumerate(E)}
    edges=[]
    for e in E:
        for v in e:edges.append((iv[v],ie[e]))
    for j,f in enumerate(F):
        for e in combinations(sorted(f),2):edges.append((len(V)+j,ie[e]))
    return from_edges(len(V)+len(E)+len(F),edges)

def moore(d):
    F=[];N=3*d;c=N+3
    for i in range(N):
        j=i%3;k=(i+1)%3;u=3+i;v=3+(i+1)%N
        F.extend([(u,v,k),(u,k,j),(c,v,u)])
    return F

def test():
    rng=random.Random(3107);checks=0;bounded=0;transfers=0
    import networkx as nx
    graphs=[from_edges(len(G),G.edges()) for G in nx.graph_atlas_g() if nx.triangles(G)=={v:0 for v in G}]
    graphs += [random_H(n,rng) for n in range(8,12) for _ in range(80)]
    for A in graphs:
        assert triangle_free(A)
        n=len(A)
        for p in (2,3,5):
            assert ranks_d2(A,p)==square_formula(A,p),(A,p,ranks_d2(A,p),square_formula(A,p));checks+=1
        if n<=9:
            pred=max((max((i+2 for i,x in enumerate(ranks_d2(restrict(A,W),2)) if x),default=0) for W in [list(range(n))]+[[u for u in range(n) if u!=v] for v in range(n)]),default=0)
            true=max(max((i+2 for i,x in enumerate(ranks_d2(restrict(A,[v for v in range(n) if S>>v&1]),2)) if x),default=0) for S in range(1<<n))
            assert pred==true,(A,pred,true);bounded+=1
    for d in (2,3,5,6,7,10):
        A=incidence_quadrangulation(moore(d));assert all(len(A[i]&A[j])<=2 for i,j in combinations(range(len(A)),2));
        for p in (2,3,5,7,11):
            ed={e:i for i,e in enumerate(edges_from(A))};squares=[]
            for i,j in combinations(range(len(A)),2):
                C=sorted(A[i]&A[j])
                if len(C)==2 and i<min(C):
                    u,v=C;squares.append((i,u,j,v))
            cols=[]
            for S in squares:
                col={}
                for k in range(4):
                    a,b=S[k],S[(k+1)%4];col[ed[tuple(sorted((a,b)))]]=1 if a<b else -1
                cols.append(col)
            beta=len(cols)-rank_mod(cols,p)
            assert beta==int(d%p==0),(d,p,beta);transfers+=1
        print('Moore',d,'vertices',len(A),'squares',len(squares))
    F=[(0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),(1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5)]
    A=from_edges(16,[(v,6+i) for i,f in enumerate(F) for v in f]);assert all(len(A[i]&A[j])<=2 for i,j in combinations(range(len(A)),2))
    assert ranks_d2(A,2)==(1,0) and ranks_d2(A,3)==(0,0) and ranks_d2(A,5)==(0,0)
    assert all(ranks_d2(restrict(A,[i for i in range(16) if i!=v]),2)==(0,0) for v in range(16))
    print('PASS',len(graphs),'triangle-free complements;',checks,'square formula;',bounded,'bounded deletion;',transfers,'Moore field checks; RP2 minimal deletion PASS')

if __name__=='__main__':test()
