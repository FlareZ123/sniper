#!/usr/bin/env python3
"""Exact diagnostics for sharp edge-budget gap laws (not their analytic proof).
Uses nbbridgeless_check4.py for independent rational electrical minimization.
Networkx is optional, for graph constraints/outerplanarity via the cone test.
"""
from fractions import Fraction as Q
from math import isqrt
from nbbridgeless_check4 import flow


def balanced(total,h):
    a,r=divmod(total,h)
    assert a>=1
    return [a+1]*r+[a]*(h-r)


def cycle(q):
    return [(v,(v+1)%q) for v in range(q)]


def cactus(h,lengths):
    q=max(h,3); edges=cycle(q); n=q; arms=[]
    for i,L in enumerate(lengths):
        start=n
        path=[i]+list(range(n,n+L+1))
        n+=L+1
        tip=path[-1]; tri=[tip,n,n+1]; n+=2
        edges+=list(zip(path,path[1:]))+[(tri[j],tri[(j+1)%3]) for j in range(3)]
        arms.append((set(range(start,n)),path[1:-1],i))
    assert n==q+3*h+sum(lengths) and len(edges)==n+h
    return n,edges,arms


def triangular_ears(h,t,lengths):
    n=2*h;edges=cycle(n);arms=[]
    for i,L in enumerate(lengths):
        a,b=2*i,2*i+1; start=n;prev=b
        for _ in range(t):
            x,y,z=range(n,n+3);n+=3
            edges += [(prev,x),(x,y),(y,z),(z,x)];prev=y
        path=[prev]+list(range(n,n+L))+[a]; n+=L
        edges+=list(zip(path,path[1:]))
        arms.append((set(range(start,n)),path[1:-1],prev))
    assert n==2*h+3*h*t+sum(lengths) and len(edges)==n+h*(t+1)
    return n,edges,arms


def check(n,edges,arms,lengths,t=None):
    m=len(edges);deg=[0]*n;adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        deg[u]+=1;deg[v]+=1
        adj[u].append((v,i,-1));adj[v].append((u,i,1))
    assert min(deg)==2 and max(deg)==3 and len(set(tuple(sorted(e)) for e in edges))==m
    try:
        import networkx as nx
        G=nx.Graph();G.add_edges_from(edges)
        assert nx.is_connected(G)
        if t is not None:assert nx.is_biconnected(G)
        H=G.copy();H.add_edges_from((n,i) for i in range(n))
        assert nx.check_planarity(H)[0]  # cone planar iff original outerplanar
    except ImportError:
        pass
    pi=[Q(d,2*m) for d in deg];rho=[Q(1,2)-Q(1,d) for d in deg]
    R=[rho[u]+rho[v] for u,v in edges];gaps=[];checked=0
    for v in range(n):
        d=pi.copy();d[v]-=1
        E,I,_=flow(n,edges,R,d)
        Ep,_,_=flow(n,edges,[r+(Q(1,deg[v]) if v in e else 0) for r,e in zip(R,edges)],d)
        g=deg[v]*(Ep-E)-(1-pi[v])**2/deg[v]
        assert 0<=g<1;gaps.append(g)
        if deg[v]!=2:continue
        incoming={a:sgn*I[i] for a,i,sgn in adj[v]}
        assert min(incoming.values())>=0 and sum(incoming.values())==1-Q(1,m)
        for (private,path,tip),L in zip(arms,lengths):
            if v not in path:continue
            j=path.index(v)
            if t is None:
                # Cactus path order is core -> triangle. Take triangle-side port.
                beta=next(incoming[a] for a in incoming if a in private and (a==path[j+1] if j+1<len(path) else a not in path))
                assert beta<=Q(L+4,m)
                assert g==(sum(incoming.values())-2*beta)**2/2
                assert Q(1,2)-g<=Q(2*L+9,m)
            else:
                a=path[j-1] if j else tip;beta=incoming[a]
                assert beta<=Q(9,t)+Q(4*t+L+1,m)
                (u,e1,_),(w,e2,_)=adj[v]
                dd=[Q(0)]*n;dd[u]=1;dd[w]=-1
                alt,_,_=flow(n,edges,R,dd,omit=v);r=alt+R[e1]+R[e2]
                assert r>=Q(t,6) and g==(sum(incoming.values())-2*beta)**2*r/(2*(1+r))
                assert Q(1,2)-g<=Q(21,t)+Q(8*t+2*L+3,m)
            checked+=1
    h=len(arms);F=Q(n,2)-sum(gaps)
    if t is None:
        q=max(h,3);bound=Q(q+3*h,2)+Q(sum(2*L*L+9*L for L in lengths),m)
    else:
        bound=Q(2*h+3*h*t,2)+Q(21*n,t)+Q((8*t+3)*n+2*sum(L*L for L in lengths),m)
    assert F<=bound and checked==sum(lengths)
    print(f'PASS {"cactus" if t is None else "triangle ears"}: n={n}, m={m}, h={h}, t={t}, arm targets={checked}')
    return checked


def root_int(x,d):
    lo,hi=0,1
    while hi**d<=x:hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**d<=x:lo=mid
        else:hi=mid
    return lo


def square_sum(L,h):
    a,r=divmod(L,h)
    assert a>=1
    return (h-r)*a*a+r*(a+1)**2


def audit_parameters(n,k):
    if n>=16:
        h=min(k,isqrt(n)//4);q=max(h,3);L=n-q-3*h
        assert 1<=h<=k and L>=h
        ss=square_sum(L,h)
        bound=Q(q+3*h,2)+Q(2*ss+9*L,n+h)
        assert bound<=Q(4*n,h)
    if k<=n:
        s=min(isqrt(k//2),root_int(n,3)//2)
        if s<2:return 'fallback'
        h=t=s;L=n-2*h-3*h*t;m=n+h*(t+1)
        assert L>=h and m<=n+k
        ss=square_sum(L,h)
        bound=Q(2*h+3*h*t,2)+Q(21*n,t)+Q((8*t+3)*n+2*ss,m)
        assert bound<=Q(25*n,s)
        return 'sparse'
    if n<512:return 'fallback'
    K=min(k,root_int(n**6,5));q=isqrt(K)//2;t=root_int(K,3)
    h=root_int(n**3//(K*K),3);L=n-q-3*h*t
    m=q*(q-1)//2+h*(4*t+1)+L
    assert q>=3 and t>=1 and h>=1 and L>=h and m<=n+k
    ss=square_sum(L,h)
    bound=Q(q+3*h*t,2)+Q(21*n,t)+Q((8*t+3)*n+2*ss,m)
    assert K*bound**3<=(1200*n)**3
    return 'dense'


if __name__=='__main__':
    total=0
    for h,lengths in [(1,[2]),(2,[1,3]),(3,[3,3,4]),(4,[1,3,4,5])]:
        total+=check(*cactus(h,lengths),lengths)
    for h,t,lengths in [(2,1,[1,2]),(2,2,[2,3]),(3,1,[1,3,3]),(3,2,[2,2,4]),(4,1,[1,1,2,3])]:
        total+=check(*triangular_ears(h,t,lengths),lengths,t)
    counts={}
    for n in list(range(4,1001))+[1024,3125,10000,100000,1000000,10**9,10**12]:
        ks=set([1,2,3,7,8,9,root_int(n*n,3),max(1,n-1),n,n+1,root_int(n**6,5),n*n])
        if n<130:ks.update(range(1,2*n+1))
        for k in ks:
            regime=audit_parameters(n,k);counts[regime]=counts.get(regime,0)+1
    print('PASS exact parameter budget/loss audits:',counts,'total',sum(counts.values()))
    print('PASS arm target identities:',total)
