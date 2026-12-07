#!/usr/bin/env python3
"""Exact polynomial formulas, plus independently generated prime-field relation ranks.
Requires networkx. No random inference or floating-point arithmetic.
"""
from collections import Counter, defaultdict
from itertools import product
import networkx as nx


def one(): return Counter({0:1})
def tpower(k): return Counter({k:1})
def geom(n): return Counter({i:1 for i in range(max(n,0))})
def plus(*ps):
    z=Counter()
    for p in ps:z.update(p)
    return +z

def times(p,q):
    z=Counter()
    for i,a in p.items():
        for j,b in q.items():z[i+j]+=a*b
    return +z

def power(p,n):
    z=one()
    for _ in range(n):z=times(z,p)
    return z

def prod(*ps):
    z=one()
    for p in ps:z=times(z,p)
    return z

def minus(p,q):
    z=p.copy();z.subtract(q)
    assert min(z.values(),default=0)>=0,(p,q,z)
    return +z

def subsets(seq):
    seq=list(seq)
    for mask in range(1<<len(seq)):
        yield [a for i,a in enumerate(seq) if mask>>i&1]

def random_cluster(vertices,edges,W,L,s):
    out=Counter()
    for F in subsets(edges):
        g=nx.Graph();g.add_nodes_from(vertices);g.add_edges_from(F)
        out.update(prod(power(L,len(edges)-len(F)),power(s,len(F)),power(W,nx.number_connected_components(g))))
    return out

def subdivided(G):
    H=nx.Graph();H.add_nodes_from(G)
    for i,(u,v) in enumerate(G.edges()):
        w=len(G)+i;H.add_edges_from(((u,w),(v,w)))
    return H

def subdiv_poly(G,r):
    if r==1:return one() if not G.number_of_edges() else Counter()
    return random_cluster(list(G),list(G.edges()),geom(r),geom(r-2),tpower(r-2))

def support_poly(G,r):
    out=Counter()
    for U in subsets(G):
        U=set(U);E0,E1,E2=[],[],[]
        for u,v in G.edges():[E0,E1,E2][int(u in U)+int(v in U)].append((u,v))
        if r==1:
            out.update(prod(tpower(len(U)),power(geom(2),len(E0))))
        else:
            W,V,L,s=geom(r),geom(r-1),geom(r-2),tpower(r-2)
            out.update(prod(tpower(len(U)),power(plus(one(),times(tpower(1),W)),len(E0)),power(plus(one(),times(tpower(1),V)),len(E1)),random_cluster(U,E2,W,plus(one(),times(tpower(1),L)),times(tpower(1),s))))
    return out

def top(G,m):
    r=m-2;e=G.number_of_edges();degrees=[d for _,d in G.degree()]
    if r==1:
        tree=sum(nx.is_tree(G.subgraph(S)) for S in nx.connected_components(G))
        return 2+e+tree
    z=r*e+sum(max(0,r-d) for d in degrees)
    if r==2:
        cyc=sum(all(G.degree(v)==2 for v in S) for S in nx.connected_components(G))
        return 3+z+cyc
    return r+1+z-max(0,min(r-2,r-max(degrees)))

# Literal graph ring over a prime field (not the recurrence).
def rankmod(rows,p):
    piv={}
    for row in rows:
        row={k:a%p for k,a in row.items() if a%p}
        while row:
            j=min(row);a=row[j]
            if j not in piv:
                inv=pow(a,-1,p);piv[j]={k:b*inv%p for k,b in row.items()};break
            for k,b in piv[j].items():
                c=(row.get(k,0)-a*b)%p
                if c:row[k]=c
                else:row.pop(k,None)
    return len(piv)

def literal(G,r,p):
    G=nx.convert_node_labels_to_integers(G);n=len(G);W=[r**j for j in range(n)]
    counts=Counter(sum(e) for e in product(range(r),repeat=n));rows=defaultdict(list)
    for u,v in G.edges():
        rest=[k for k in range(n) if k not in (u,v)]
        for e in product(range(r),repeat=n-2):
            b=sum(W[k]*a for k,a in zip(rest,e));s=sum(e)
            for k in range(r):
                rows[s+r-1+k].append({b+i*W[u]+(r-1+k-i)*W[v]:1 for i in range(k,r)})
    return +Counter({g:c-rankmod(rows[g],p) for g,c in counts.items()})

# Anchor recurrence for graphs to which it applies. It decreases r and
# handles every bipartite graph at r=2, edgeless graphs, and components.
def anchor(G,r):
    if r==1:return one() if not G.number_of_edges() else Counter()
    if r==2:return power(geom(2),nx.number_connected_components(G))
    if not G.number_of_edges():return power(geom(r),len(G))
    if not nx.is_connected(G):return prod(*(anchor(G.subgraph(S),r) for S in nx.connected_components(G)))
    color=nx.bipartite.color(G);A=[v for v in G if not color[v]];B=[v for v in G if color[v]]
    if not any(G.degree(v)==len(B) for v in A):A,B=B,A
    x=next((v for v in A if G.degree(v)==len(B)),None)
    if x is None:raise ValueError('no anchor')
    out=Counter()
    for S in subsets(v for v in A if v!=x):
        out.update(times(tpower(len(S)),anchor(G.subgraph(list(S)+B),r-1)))
    return times(geom(r),out)


def main():
    counts=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>5:continue
        H=subdivided(G)
        if not G.number_of_edges():continue
        for m in range(3,10):
            D=support_poly(G,m-2);U=subdiv_poly(G,m-1);V=minus(D,U)
            Z=times(tpower(m-1),V)
            assert min(Z)==2*m-3 and set(Z)==set(range(min(Z),max(Z)+1))
            assert max(Z)==top(G,m),(list(G.edges()),m,max(Z),top(G,m))
            assert Z[min(Z)]==(H.number_of_edges() if m>=4 else len(H)-nx.number_connected_components(H))
            counts['endpoint']+=1
            if (m-1)**len(H)<=1500:
                for p in [2,3,101]:assert literal(H,m-1,p)==U
                counts['ordinary']+=1
            if m**(len(H)+1)<=1500:
                C=H.copy();hub=len(H);C.add_node(hub);C.add_edges_from((hub,v) for v in H)
                # No selected graph rings have hidden torsion if the theorem holds.
                free=plus(times(U,geom(m)),times(V,geom(m-1)))
                for p in [2,3,5,101]:assert literal(C,m,p)==(plus(free,Z) if m%p==0 else free)
                counts['cone']+=1
    for G in nx.graph_atlas_g():
        if len(G)>6 or not nx.is_bipartite(G):continue
        for r in range(2,6):
            if r**len(G)>2000:continue
            try:P=anchor(G,r)
            except ValueError:continue
            for p in [2,3,101]:assert literal(G,r,p)==P,(G.edges(),r,p)
            counts['anchor']+=1
    print('PASS',dict(counts),flush=True)
if __name__=='__main__':main()
