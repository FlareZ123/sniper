#!/usr/bin/env python3
"""Degree-three characteristic jump in the whiskered jet coloring algebra."""
from itertools import combinations
from collections import defaultdict

RP2 = [(1,2,3),(1,2,4),(1,3,5),(1,4,6),(1,5,6),
       (2,3,6),(2,4,5),(2,5,6),(3,4,5),(3,4,6)]

def rank_mod(rows,p):
    pivots={}
    for row in rows:
        row={j:v%p for j,v in row.items() if v%p}
        while row:
            j=min(row); c=row[j]
            if j not in pivots:
                z=pow(c,-1,p)
                pivots[j]={i:v*z%p for i,v in row.items()}
                break
            for i,v in pivots[j].items():
                a=(row.get(i,0)-c*v)%p
                if a: row[i]=a
                else: row.pop(i,None)
    return len(pivots)

def moore(p):
    N=3*p; c=N+3
    b=lambda j:N+j%3
    out=[]
    for i in range(N):
        u=(i+1)%N
        out.extend([(i,u,b(i+1)), (i,b(i+1),b(i)), (c,u,i)])
    assert len({tuple(sorted(t)) for t in out})==len(out)
    return out

def quadrangulate(facets):
    facets=[tuple(t) for t in facets]
    verts=sorted({v for t in facets for v in t})
    edges=sorted({e for t in facets for e in combinations(sorted(t),2)})
    ids={v:i for i,v in enumerate(verts)}
    mid={e:len(verts)+i for i,e in enumerate(edges)}
    centers=[len(verts)+len(edges)+i for i in range(len(facets))]
    adj=defaultdict(set)
    squares=[]
    for t,f in zip(facets,centers):
        for i,v in enumerate(t):
            prev=t[(i-1)%3]; nex=t[(i+1)%3]
            a=mid[tuple(sorted((v,nex)))]; b=mid[tuple(sorted((v,prev)))]; u=ids[v]
            squares.append((u,a,f,b))
            for x,y in ((u,a),(a,f),(f,b),(b,u)):
                adj[x].add(y);adj[y].add(x)
    n=len(verts)+len(edges)+len(facets)
    graph_edges=sorted((u,v) for u in adj for v in adj[u] if u<v)
    idx={e:i for i,e in enumerate(graph_edges)}
    def boundary(s):
        return {idx[tuple(sorted((u,v)))]:1 if u<v else -1 for u,v in zip(s,s[1:]+s[:1])}
    left=list(ids.values())+centers
    sq_count=sum(len(adj[u]&adj[v])*(len(adj[u]&adj[v])-1)//2 for u,v in combinations(left,2))
    assert sq_count==len(squares)
    return n,graph_edges,adj,[boundary(s) for s in squares]

def degree3_matrix(n,edges):
    a={(i,j):i*(n-1)+j-(j>i) for i in range(n) for j in range(n) if i!=j}
    b={t:n*(n-1)+i for i,t in enumerate(combinations(range(n),3))}
    rows=[]
    for u,v in edges:
        rows.append({a[u,v]:1,a[v,u]:1})
        for w in range(n):
            if w not in (u,v):
                rows.append({a[u,w]:1,a[v,w]:1,b[tuple(sorted((u,v,w)))]:1})
    return n*(n-1)+len(b),rows

def check(facets,p,q,full=False):
    n,edges,adj,rows=quadrangulate(facets)
    rp,rq=rank_mod(rows,p),rank_mod(rows,q)
    assert rp==len(rows)-1 and rq==len(rows), (p,rp,rq,len(rows))
    indep=sum(v not in adj[u] and w not in adj[u] and w not in adj[v]
              for u,v,w in combinations(range(n),3))
    d2=sum(bool(adj[u]&adj[v]) for u,v in combinations(range(n),2))
    const=n*(n-1)-len(edges)-d2+indep
    print(f'n={n} edges={len(edges)} squares={len(rows)} ranks F{p}={rp} F{q}={rq}; degree3 dims {const-rp}, {const-rq}')
    if full:
        d,m=degree3_matrix(n,edges)
        assert d-rank_mod(m,p)==const-rp
        assert d-rank_mod(m,q)==const-rq

if __name__=='__main__':
    check(RP2,2,3,True)
    for p,q in [(2,3),(3,2),(5,2),(7,2),(11,2)]:
        check(moore(p),p,q,full=p<=3)
    print('PASS: all square-rank and direct degree-three checks')
