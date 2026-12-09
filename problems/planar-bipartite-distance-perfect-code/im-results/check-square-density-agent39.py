#!/usr/bin/env python3
"""Finite diagnostics for the square-density theorem (not its proof)."""
from fractions import Fraction
from math import gcd,lcm
import networkx as nx

def forward(h,t):
    m=2*h+1
    assert 1<=t<=h and gcd(m,t)==1
    return [3]+[2 if (i*t)%m<=h else 1 for i in range(1,m)]+[0]

def sizes(f):
    z=[Fraction(1)]
    for r,s in zip(f,f[1:]): z.append(z[-1]*r/(3-s))
    q=lcm(*(x.denominator for x in z))
    n=[int(q*x) for x in z]
    while any(n[i]<3-f[i+1] or n[i+1]<f[i] for i in range(len(f)-1)):
        n=[2*x for x in n]
    return n

def matching_bounds(f,n):
    out=[]
    for i in range(1,len(f)-2):
        if f[i:i+2]!=[1,2]:continue
        a=b=1
        while f[i-a]==1:a+=1
        while f[i+1+b]==2:b+=1
        assert n[i]==n[i+1]
        out.append((i,a,b,6+(a+b-2)*n[i]))
    return out

def annular(f,n):
    G=nx.Graph(); V=[[(i,j) for j in range(q)] for i,q in enumerate(n)]
    G.add_nodes_from(v for layer in V for v in layer)
    ring_indices=[i for i in range(len(f)-1) if f[i]==3-f[i+1]==2]
    for i in range(len(f)-1):
        r,s=f[i],3-f[i+1];A,B=V[i],V[i+1]
        if r==s==2:
            G.add_edges_from((x,B[(j+k)%len(B)]) for j,x in enumerate(A) for k in (0,1))
        elif s==1:
            G.add_edges_from((x,B[r*j+k]) for j,x in enumerate(A) for k in range(r))
        elif r==1:
            shift=2 if len(ring_indices)==1 and i==ring_indices[0]+1 else 0
            G.add_edges_from((A[(s*j+k+shift)%len(A)],x) for j,x in enumerate(B) for k in range(s))
        else: raise AssertionError((r,s))
    return G

def faces(G):
    ok,em=nx.check_planarity(G);assert ok
    seen=set();fs=[]
    for u,v in em.edges():
        if (u,v) not in seen:fs.append(em.traverse_face(u,v,seen))
    assert sum(map(len,fs))==2*G.number_of_edges()
    assert len(fs)==2+G.number_of_edges()-len(G)
    return fs

def verify(G,f,n,h,t,connectivity=True):
    assert len(G)==sum(n) and nx.is_bipartite(G) and nx.is_connected(G)
    for v in G:
        i=v[0];adj=[w[0] for w in G[v]]
        assert len(adj)==3 and adj.count(i+1)==f[i] and adj.count(i-1)==3-f[i]
    if connectivity:assert nx.edge_connectivity(G)==3
    fs=faces(G);assert all(len(p)==len(set(p)) and len(p)%2==0 and len(p)>=4 for p in fs)
    s=sum(len(p)==4 for p in fs);E=sum(max(0,len(p)-6) for p in fs)
    assert E==2*s-12
    for i,a,b,bd in matching_bounds(f,n):
        assert s>=bd
        for p in fs:
            k=sum({x[0],y[0]}=={i,i+1} for x,y in zip(p,p[1:]+p[:1]))
            if k:assert k%2==0 and len(p)>=(1+a+b)*k
    R=n[0]+n[-1]
    if t==1:
        if h>=3:assert s>=6+3*(h-2)*R
        else:assert h==2 and R<=2*s-10
    if t==h:assert s>=2*n[0]+4
    return s,fs

def sharp(h,a):
    m=3*a;f=forward(h,h);n=[a]+[m]*(2*h)+[a]
    G=annular(f,n)
    W=[i for i in range(a-1) for _ in range(2)]+[a-1]*3+list(range(a-2,-1,-1))
    assert len(W)==m
    for i,j in [(0,1),(2*h+1,2*h)]:
        G.remove_edges_from((u,v) for u,v in list(G.edges()) if u[0]==i or v[0]==i)
        G.add_edges_from(((i,W[k]),(j,k)) for k in range(m))
    return G,f,n

def exact_state_count(G,h,t):
    from itertools import combinations
    p=[0]+[1 if (j*t)%(2*h+1)<=h else 2 for j in range(1,h+1)]
    count=0
    for R in combinations(G,2):
        d=nx.multi_source_dijkstra_path_length(G,R)
        if max(d.values())!=h:continue
        if all((d[v]==0 and all(d[w]==1 for w in G[v])) or
               (d[v]>0 and sum(d[w]==d[v]-1 for w in G[v])==p[d[v]] and
                sum(d[w]==min(h,d[v]+1) for w in G[v])==3-p[d[v]]) for v in G):count+=1
    return count

if __name__=='__main__':
    nwords=0
    for h in range(2,151):
        for t in range(1,h+1):
            if gcd(t,2*h+1)!=1:continue
            f=forward(h,t);n=sizes(f);B=matching_bounds(f,n)
            assert sum(x==2 and y==1 for x,y in zip(f,f[1:]))==t
            assert len(B)==t-1
            assert (not any(a+b>2 for i,a,b,bd in B))==(t in (1,h))
            nwords+=1
    print('sign words',nwords)
    ngraphs=nskip=0
    for h in range(2,17):
        for t in range(1,h+1):
            if gcd(t,2*h+1)!=1:continue
            f=forward(h,t);n=sizes(f)
            for k in (1,2):
                z=[k*x for x in n]
                if sum(z)>500:nskip+=1;continue
                G=annular(f,z);verify(G,f,z,h,t,connectivity=len(G)<=150);ngraphs+=1
    print('annular face checks',ngraphs,'size skips',nskip)
    nsharp=0
    for h in range(2,13):
        for a in range(1,8):
            G,f,n=sharp(h,a);s,fs=verify(G,f,n,h,h,connectivity=len(G)<=150)
            assert s==2*a+4
            if a==1:assert max(map(len,fs))==6 and exact_state_count(G,h,h)==1
            nsharp+=1
    print('sharp constructions',nsharp,'unique state checks',11)
    f=forward(2,1);n=sizes(f);G=annular(f,n);s,fs=verify(G,f,n,2,1)
    assert len(G)==20 and s==6 and max(map(len,fs))==6 and exact_state_count(G,2,1)==1
    print('M=5,t=1 exact count',1)
