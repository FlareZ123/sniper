"""Exact local-orientation diagnostic; the analytic proofs are independent."""
import itertools as it
import math
import random
import networkx as nx
from sympy import nextprime

def key(u,v):
    return frozenset((u,v))

def coeff(a,b):
    return (a*a*b*b,2*a*b*(a+b),a*a+4*a*b+b*b,2*(a+b))

def square_colors(g):
    q=nx.Graph(); q.add_nodes_from(g)
    q.add_edges_from(g.edges())
    for v in g:
        q.add_edges_from(it.combinations(g[v],2))
    c=nx.coloring.greedy_color(q,strategy='largest_first')
    return {v:x+1 for v,x in c.items()}

def frugal_colors(g,h,rng):
    # Greedy for small diagnostics, not the LLL existence proof.
    c={}
    for v in g:
        forbidden={c[z] for z in g[v] if z in c}
        for z in g[v]:
            counts={}
            for x in g[z]:
                if x in c: counts[c[x]]=counts.get(c[x],0)+1
            forbidden.update(x for x,n in counts.items() if n>=h)
        opts=[i for i in range(1,1+max(len(forbidden)+1,3)) if i not in forbidden]
        c[v]=rng.choice(opts)
    assert all(c[u]!=c[v] for u,v in g.edges())
    assert all(max([0]+[sum(c[x]==i for x in g[v]) for i in set(c.values())])<=h for v in g)
    return c

def bipartite_direct(g,left):
    d=max(dict(g.degree()).values(),default=0)
    if not d: return {}
    c=square_colors(g); m=max(c.values())
    A=2*d*m*m+1; B=d*m+1
    ans={}
    for u,v in g.edges():
        if u not in left: u,v=v,u
        a,b=c[u],c[v]
        ans[key(u,v)]=a*a+m*m-b*b+A*(a+B*(b+B))
    return ans

def lower_digits(g,c,secondary,h):
    d=max(dict(g.degree()).values(),default=0)
    if not d:return {}
    m=max(c.values()); U=max(secondary.values()); B=(2*h+1)*U+1
    A0=d*(4*B*m**3+U)+1; A1=6*d*m*m+1; A2=4*d*m+1
    ans={}
    for u,v in g.edges():
        _,p1,p2,p3=coeff(c[u],c[v]); e=key(u,v)
        ans[e]=B*p1+secondary[e]+A0*(p2+A1*(p3+A2))
    return ans

def frugal_labels(g,h,rng):
    if not g.number_of_edges(): return {}
    c=frugal_colors(g,h,rng); pairs={}
    for u,v in g.edges():
        a,b=sorted((c[u],c[v])); pairs.setdefault((a,b),[]).append((u,v))
    z={}
    for (a,b),edges in pairs.items():
        q=nx.Graph(edges); left={v for v in q if c[v]==a}
        assert max(dict(q.degree()).values())<=h
        z.update(bipartite_direct(q,left))
    return lower_digits(g,c,z,h)

def power_above(b,x):
    q=1
    while q<=x:q*=b
    return q

def crt_labels(g):
    if not g.number_of_edges():return {}
    d=max(dict(g.degree()).values());c=square_colors(g);m=max(c.values())
    p=int(nextprime(max(5,2*d*(m-1)**2,m)));qs=(p,power_above(2,6*d*m*m),power_above(3,4*d*m),power_above(5,d));Q=math.prod(qs)
    parts=[(Q//q)*pow(Q//q,-1,q) for q in qs]
    ans={}
    for u,v in g.edges():
        _,a,b,c3=coeff(c[u],c[v]);w=sum(x*y for x,y in zip((a,b,c3,1),parts))%Q
        assert w>0;ans[key(u,v)]=w
    return ans

def subset_sums(ws):
    s={0}
    for w in ws:s|={x+w for x in s}
    return s

def verify(g,w):
    for u,v in g.edges():
        e=key(u,v);A=subset_sums(w[key(u,z)] for z in g[u] if z!=v);B=subset_sums(w[key(v,z)] for z in g[v] if z!=u)
        assert not ({x+w[e] for x in A}&B),(u,v,w)
        assert not ({x+w[e] for x in B}&A),(u,v,w)
    return 2*g.number_of_edges()

if __name__=='__main__':
    rng=random.Random(801);graphs=checks=0
    for g in nx.graph_atlas_g():
        if not g.number_of_edges():continue
        graphs+=1
        checks+=verify(g,crt_labels(g))
        for h in (1,2,3):checks+=verify(g,frugal_labels(g,h,rng))
        if nx.is_bipartite(g):
            c=nx.algorithms.bipartite.color(g); checks+=verify(g,bipartite_direct(g,{v for v in c if c[v]}))
    # Explicit nontrivial bichromatic subgraphs, including cycles and complete bipartite graphs.
    for h in range(2,9):
        g=nx.complete_bipartite_graph(h,h);left=set(range(h));c={v:1 if v in left else 2 for v in g}
        checks+=verify(g,lower_digits(g,c,bipartite_direct(g,left),h));graphs+=1
    print('PASS',graphs,'graphs,',checks,'exact local orientation-side disjointness checks')
