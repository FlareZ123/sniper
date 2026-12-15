#!/usr/bin/env python3
"""Exact sparse three-job construction for the sharp marginal envelope.
No external libraries. Every baseline cycle, star, flow and subset check is exact.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import deque


def construct(m,D,s):
    assert m>=3 and D>=s>0
    D,s=F(D),F(s)
    edges=[(i,m+(i+d)%m) for i in range(m) for d in (-1,0,1)]
    assert len(set(edges))==3*m
    adj=[[] for _ in range(2*m)]
    for i,(u,v) in enumerate(edges):
        adj[u].append((v,i));adj[v].append((u,i))
    par=[None]*(2*m);par[0]=(-1,-1);q=deque([0]);order=[]
    while q:
        u=q.popleft();order.append(u)
        for v,i in adj[u]:
            if par[v] is None:par[v]=(u,i);q.append(v)
    assert len(order)==2*m
    tree={i for u,i in par[1:]};basis=[]
    # Add a unit on each non-tree oriented edge and cancel divergence on tree.
    for j,(u,v) in enumerate(edges):
        if j in tree:continue
        b=[0]*(2*m);b[u]=-1;b[v]=1;c=[0]*len(edges);c[j]=1
        for x in reversed(order[1:]):
            y,i=par[x];c[i]=b[x] if edges[i][0]==x else -b[x];b[y]+=b[x]
        assert b[0]==0
        assert all(abs(z)<=1 for z in c)
        assert all(sum(c[i] for v,i in A)==0 for A in adj)
        basis.append(c)
    assert len(basis)==m+1
    radix=m+1;C=radix**len(basis)
    W=[C+sum(radix**k*c[i] for k,c in enumerate(basis)) for i in range(len(edges))]
    stars={tuple(sorted(i for _,i in A)) for A in adj}
    assert len(stars)==2*m and min(W)>0 and len(set(W))==3*m
    assert all(sum(W[i] for _,i in A)==3*C for A in adj)
    # Only cardinality-three subsets can have weight 3*C by the uniform
    # radix deviation bound. Independently enumerate that entire layer.
    equal={I for I in combinations(range(len(edges)),3) if sum(W[i] for i in I)==3*C}
    assert equal==stars
    if D<=2*s:ds=[s,D-s]+[F(0)]*(m-2)
    else:ds=[D/2,D/2]+[F(0)]*(m-2)
    b=[D/m]*m+[-d for d in ds];z=[F(0)]*len(edges)
    for x in reversed(order[1:]):
        y,i=par[x];z[i]=b[x] if edges[i][0]==x else -b[x];b[y]+=b[x]
    assert b[0]==0 and max(map(abs,z))<=D
    assert all(sum(z[i] for _,i in adj[u])==D/m for u in range(m))
    assert all(sum(z[i] for _,i in adj[m+v])==ds[v] for v in range(m))
    K=(3*m+1)*D+2*s+1;T=3*K*C
    jobs=[K*w-v for w,v in zip(W,z)]
    assert min(jobs)>s and len(set(jobs))==3*m
    row=[sum(jobs[i] for _,i in adj[u]) for u in range(m)]
    col=[sum(jobs[i] for _,i in adj[m+v]) for v in range(m)]
    assert row==[T-D/m]*m and col==[T-d for d in ds]
    assert K-3*m*D-s>D+s
    E0=D*D/m
    Erow=E0+s*s-2*s*D/m
    Ecol=sum(d*d for d in ds)+s*s-2*s*max(ds)
    envelope=min(s*s-2*s*D/m,(D-s)**2-D*D/m)
    assert min(Erow,Ecol)-E0==envelope
    return dict(m=m,T=T,D=D,s=s,jobs=jobs,E0=E0,E1=min(Erow,Ecol),stars=stars,edges=edges)


def check_cuts(m):
    edges=[(i,m+(i+d)%m) for i in range(m) for d in (-1,0,1)]
    for mask in range(1,(1<<(2*m))-1):
        cut=sum(((mask>>u)^(mask>>v))&1 for u,v in edges)
        assert cut>=3
        if cut==3:assert mask.bit_count() in (1,2*m-1)
    return (1<<(2*m))-2


def main():
    cuts=sum(check_cuts(m) for m in range(3,10));cases=0;triples=0
    for m in range(3,13):
        for D,s in [(1,1),(3,2),(2,1),(5,2),(10,1),(F(5,3),F(2,3))]:
            r=construct(m,D,s);cases+=1;triples+=(3*m)*(3*m-1)*(3*m-2)//6
            if D==2*s:assert r['E1']-r['E0']==F(m-4,m)*s*s
    print('nontrivial cuts:',cuts,'constructed envelopes:',cases,'exact triple subsets:',triples)
    r=construct(5,10,5);print('m=5 smallest insertion excess:',r['E1']-r['E0'],'old jobs:',len(r['jobs']),'T:',r['T'])
if __name__=='__main__':main()
