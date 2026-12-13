"""Exact degree-cut coefficient spectra for fixed diameter excess r=n-D-1.

All score vectors at D>=6r+1 are already attained at D0=6r+1 by the
central-bridge suppression/subdivision theorem.  This program enumerates
all labeled path attachments and the induced outside graph at D0.
For strictly increasing f, vector v means sum_j v[j-2]*(f(j)-f(j-1)).
No floating point and no external dependencies.
"""
from itertools import product, combinations
from collections import deque
from argparse import ArgumentParser


def neighbors(D):
    yield ()
    yield from ((i,) for i in range(D+1))
    yield from ((i,i+1) for i in range(D))
    yield from ((i,i+2) for i in range(D-1))
    yield from ((i,i+1,i+2) for i in range(D-1))


def distances(adj, src):
    dist=[-1]*len(adj)
    dist[src]=0
    queue=deque([src])
    while queue:
        u=queue.popleft()
        for v in adj[u]:
            if dist[v]<0:
                dist[v]=dist[u]+1
                queue.append(v)
    return dist


def spectrum(D,r):
    assert D>=2 and r>=0
    D=min(D,6*r+1) if r else D
    n=D+1+r
    outside=list(range(D+1,n))
    pairs=list(combinations(outside,2))
    pat=list(neighbors(D))
    out={}
    for mask in range(1<<len(pairs)):
        base=[(i,i+1) for i in range(D)]+[p for i,p in enumerate(pairs) if mask>>i&1]
        for att in product(pat,repeat=r):
            edges=base+[(v,u) for v,S in zip(outside,att) for u in S]
            adj=[[] for _ in range(n)]
            for u,v in edges:
                adj[u].append(v)
                adj[v].append(u)
            d0=distances(adj,0)
            if -1 in d0 or d0[D]!=D or max(d0)>D:
                continue
            if any(max(distances(adj,v))>D for v in range(1,n)):
                continue
            deg=list(map(len,adj))
            assert max(deg)<=r+2
            coeff=[0]*(r+1)
            for u,v in edges:
                a,b=sorted((deg[u],deg[v]))
                for j in range(a+1,b+1):
                    coeff[j-2]+=1
            out.setdefault(tuple(coeff),(mask,att))
    return out


def pareto(vectors,upper=True):
    vs=list(vectors)
    return sorted(v for v in vs if not any(w!=v and all((a>=b if upper else a<=b) for a,b in zip(w,v)) for w in vs))


def main():
    p=ArgumentParser()
    p.add_argument('--excess',type=int,default=2)
    p.add_argument('--diameter',type=int,default=13)
    p.add_argument('--all-small',action='store_true')
    a=p.parse_args()
    Ds=range(2,min(a.diameter,6*a.excess+1)+1) if a.all_small else [a.diameter]
    for D in Ds:
        s=spectrum(D,a.excess)
        print('D',D,'r',a.excess,'vectors',len(s),'min',pareto(s,False),'max',pareto(s,True))
        if not a.all_small:
            for v in pareto(s,False)+pareto(s,True):
                print(v,s[v])

if __name__=='__main__':
    main()
