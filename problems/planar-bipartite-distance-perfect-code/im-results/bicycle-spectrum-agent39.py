#!/usr/bin/env python3
"""Exact finite-field bicycle enumeration with weighted color refinement.
Graph: adjacency lists, vertices 0..n-1, simple connected bipartite.
A separate type-CSP is included for independent small-instance comparison.
"""
from collections import deque
from fractions import Fraction
from itertools import product,combinations
from math import gcd,lcm
import random

def forward(h,t,k=3):
    m=2*h+1
    assert 1<=t<=h and gcd(t,m)==1 and k>=3
    return [k]+[k-1 if (i*t)%m<=h else 1 for i in range(1,m)]+[0]

def path_adjacency(f,k):
    m=len(f)-1
    ring={i for i in range(m) if f[i]==k-1 and f[i+1]==1}
    a=[[] for _ in f]
    for i in range(m):
        c=int(i in ring)
        a[i].extend([(i+1,c)]*f[i])
        a[i+1].extend([(i,c)]*(k-f[i+1]))
    return a,ring

def stable(adj,colors):
    """Adjacency entries (neighbor,color), with multiplicity."""
    while True:
        sig=[(colors[v],tuple(sorted((c,colors[w]) for w,c in row))) for v,row in enumerate(adj)]
        ids={x:i for i,x in enumerate(sorted(set(sig)))}
        new=[ids[x] for x in sig]
        if len(set(new))==len(set(colors)):return new
        colors=new

def bipartition(G):
    C=[-1]*len(G);C[0]=0;q=deque([0])
    while q:
        u=q.popleft()
        for v in G[u]:
            if C[v]<0:C[v]=1-C[u];q.append(v)
            else:assert C[v]!=C[u]
    assert min(C)==0
    return C

def from_ring_vector(G,C,f,k,ring):
    n=len(G);A,_=path_adjacency(f,k)
    adj=[[(w,int(tuple(sorted((v,w))) in ring)) for w in row] for v,row in enumerate(G)]
    adj.extend([[(n+w,c) for w,c in row] for row in A])
    col=stable(adj,C+[i%2 for i in range(len(f))])
    assert len(set(col[n:]))==len(f)
    types={x:i for i,x in enumerate(col[n:])}
    if any(x not in types for x in col[:n]):return None
    z=tuple(types[x] for x in col[:n]);M=len(f)-1
    if set(z)!=set(range(M+1)):return None
    if not all(sum(z[w]==z[v]+1 for w in G[v])==f[z[v]] and
               sum(z[w]==z[v]-1 for w in G[v])==k-f[z[v]] for v in range(n)):return None
    _,R=path_adjacency(f,k)
    if any((tuple(sorted((v,w))) in ring)!=(min(z[v],z[w]) in R) for v,row in enumerate(G) for w in row):return None
    return z

def kernel(G,p):
    """RREF basis of mod-p Laplacian kernel, after fixing potential[0]=0."""
    n=len(G);M=[[0]*n for _ in range(n+1)]
    for v,row in enumerate(G):
        M[v][v]=len(row)%p
        for w in row:M[v][w]=-1%p
    M[n][0]=1
    piv=[];r=0
    for j in range(n):
        i=next((i for i in range(r,n+1) if M[i][j]),None)
        if i is None:continue
        M[i],M[r]=M[r],M[i];a=pow(M[r][j],-1,p)
        M[r]=[(a*x)%p for x in M[r]]
        for i in range(n+1):
            if i==r or not M[i][j]:continue
            a=M[i][j];M[i]=[(x-a*y)%p for x,y in zip(M[i],M[r])]
        piv.append(j);r+=1
    free=[j for j in range(n) if j not in piv];B=[]
    for j in free:
        z=[0]*n;z[j]=1
        for i,v in enumerate(piv):z[v]=-M[i][j]%p
        B.append(z)
    return B

def count_bicycle(G,h,t,p=2,cutoff=20):
    k=len(G[0]);assert all(len(row)==k for row in G) and (k-1)%p==0
    f=forward(h,t,k);C=bipartition(G);B=kernel(G,p);beta=len(B)
    if len(G)<len(f):return set(),beta
    if p**beta>2**cutoff:return None,beta
    E=[(u,v) for u,row in enumerate(G) if C[u]==0 for v in row]
    states=set()
    for a in product(range(p),repeat=beta):
        q=[sum(x*b[v] for x,b in zip(a,B))%p for v in range(len(G))]
        pairs=[(u,v,(q[v]-q[u])%p) for u,v in E]
        if any(c not in (0,1) for _,_,c in pairs):continue
        R={tuple(sorted((u,v))) for u,v,c in pairs if c}
        z=from_ring_vector(G,C,f,k,R)
        if z is not None:
            assert z not in states
            states.add(z)
    return states,beta

def decode_any(G,C,k,ring):
    n=len(G)
    adj=[[(w,int(tuple(sorted((v,w))) in ring)) for w in row] for v,row in enumerate(G)]
    col=stable(adj,C);classes=sorted(set(col));representatives={a:col.index(a) for a in classes}
    Q={a:{col[w] for w in G[representatives[a]]} for a in classes}
    if any(a in Q[a] or len(Q[a]) not in (1,2) for a in classes):return None
    endpoints=[a for a in classes if len(Q[a])==1]
    if len(endpoints)!=2 or C[representatives[endpoints[0]]]==C[representatives[endpoints[1]]]:return None
    start=next(a for a in endpoints if C[representatives[a]]==0);path=[start]
    while True:
        nexts=Q[path[-1]]-set(path)
        if not nexts:break
        if len(nexts)!=1:return None
        path.append(next(iter(nexts)))
    if len(path)!=len(classes):return None
    M=len(path)-1
    if M<3 or M%2!=1:return None
    h=(M-1)//2;types={a:i for i,a in enumerate(path)};z=tuple(types[a] for a in col)
    f=[sum(z[w]==i+1 for w in G[representatives[a]]) for i,a in enumerate(path)]
    R={i for i in range(M) if f[i]==k-1 and f[i+1]==1};t=len(R)
    if not 1<=t<=h or gcd(t,M)!=1 or f!=forward(h,t,k):return None
    if not all(sum(z[w]==z[v]+1 for w in G[v])==f[z[v]] and
               sum(z[w]==z[v]-1 for w in G[v])==k-f[z[v]] for v in range(n)):return None
    if any((tuple(sorted((v,w))) in ring)!=(min(z[v],z[w]) in R) for v,row in enumerate(G) for w in row):return None
    return (h,t,z)

def spectrum(G,p=2,cutoff=20):
    k=len(G[0]);assert all(len(row)==k for row in G) and (k-1)%p==0
    C=bipartition(G);B=kernel(G,p);beta=len(B)
    if p**beta>2**cutoff:return None,beta
    E=[(u,v) for u,row in enumerate(G) if C[u]==0 for v in row]
    out=set()
    for a in product(range(p),repeat=beta):
        if not any(a):continue
        q=[sum(x*b[v] for x,b in zip(a,B))%p for v in range(len(G))]
        pairs=[(u,v,(q[v]-q[u])%p) for u,v in E]
        if any(c not in (0,1) for _,_,c in pairs):continue
        R={tuple(sorted((u,v))) for u,v,c in pairs if c}
        ans=decode_any(G,C,k,R)
        if ans is not None:
            assert ans not in out
            out.add(ans)
    assert len(out)<=(p**beta-1)//(p-1)
    return out,beta

def count_csp(G,h,t):
    k=len(G[0]);f=forward(h,t,k);M=2*h+1;C=bipartition(G)
    D=[set(range(c,M+1,2)) for c in C]
    def propagate(D,Q):
        while Q:
            v=Q.popleft();old=D[v];new=set();ns=[D[w] for w in G[v]];sup=[set() for _ in ns]
            for i in old:
                for inds in combinations(range(k),f[i]):
                    vals=[i+1 if j in inds else i-1 for j in range(k)]
                    if all(x in dom for x,dom in zip(vals,ns)):
                        new.add(i)
                        for j,x in enumerate(vals):sup[j].add(x)
            if not new:return False
            D[v]=new
            for w,L in zip(G[v],sup):
                nd=D[w]&L
                if not nd:return False
                if nd!=D[w]:D[w]=nd;Q.append(w);Q.extend(G[w])
            if new!=old:Q.extend(G[v])
        return True
    def rec(D):
        if all(len(x)==1 for x in D):
            z=tuple(next(iter(x)) for x in D)
            if set(z)==set(range(M+1)):yield z
            return
        v=min((v for v in range(len(D)) if len(D[v])>1),key=lambda v:len(D[v]))
        for i in D[v]:
            N=D.copy();N[v]={i}
            if propagate(N,deque([v]+G[v])):yield from rec(N)
    if not propagate(D,deque(range(len(G)))):return set()
    return set(rec(D))

def layered(h,t,k=3,scale=1):
    f=forward(h,t,k);q=[Fraction(1)]
    for r,s in zip(f,f[1:]):q.append(q[-1]*r/(k-s))
    d=lcm(*(x.denominator for x in q));ns=[int(d*x)*scale for x in q]
    while any(ns[i]<k-f[i+1] or ns[i+1]<f[i] for i in range(len(f)-1)):ns=[2*x for x in ns]
    N=sum(ns);G=[[] for _ in range(N)];L=[];z=[];s=0
    for i,n in enumerate(ns):L.append(list(range(s,s+n)));s+=n;z.extend([i]*n)
    def edge(u,v):G[u].append(v);G[v].append(u)
    for i in range(len(f)-1):
        r,s=f[i],k-f[i+1];A,B=L[i],L[i+1]
        if r==s:
            for j,u in enumerate(A):
                for a in range(r):edge(u,B[(j+a)%len(B)])
        elif s==1:
            for j,u in enumerate(A):
                for a in range(r):edge(u,B[r*j+a])
        elif r==1:
            for j,v in enumerate(B):
                for a in range(s):edge(A[s*j+a],v)
        else:raise AssertionError((r,s))
    return G,tuple(z)

def random_regular(n,k,rng):
    E={(u,(u+j)%n) for u in range(n) for j in range(k)}
    for _ in range(20*n*k):
        (u,v),(x,y)=rng.sample(sorted(E),2)
        if u==x or v==y or (u,y) in E or (x,v) in E:continue
        E.remove((u,v));E.remove((x,y));E.add((u,y));E.add((x,v))
    G=[[] for _ in range(2*n)]
    for u,v in sorted(E):G[u].append(n+v);G[n+v].append(u)
    try:bipartition(G)
    except AssertionError:return random_regular(n,k,rng)
    return G

def check_words(H=80):
    nwords=0
    for h in range(1,H+1):
        for t in range(1,h+1):
            if gcd(2*h+1,t)!=1:continue
            f=forward(h,t);A,R=path_adjacency(f,3)
            assert len(R)==t and len(set(stable(A,[i%2 for i in range(len(f))])))==len(f)
            nwords+=1
    print('quotient words',nwords,'h<=',H,flush=True)

def check_graphs():
    tests=0;matches=0;skips=0;positive=0
    for k,p in [(3,2),(4,3),(5,2)]:
        for h in range(1,9):
            for t in range(1,h+1):
                if gcd(2*h+1,t)!=1:continue
                G,z=layered(h,t,k)
                if len(G)>350:skips+=1;continue
                C=bipartition(G);f=forward(h,t,k);_,R=path_adjacency(f,k)
                E={(v,w) for v,row in enumerate(G) for w in row if v<w and min(z[v],z[w]) in R}
                assert from_ring_vector(G,C,f,k,E)==z
                assert decode_any(G,C,k,E)==(h,t,z);tests+=1
                if len(G)>100:continue
                got,b=count_bicycle(G,h,t,p,cutoff=12)
                if got is None:continue
                want=count_csp(G,h,t);assert got==want,(k,h,t,len(G),b,len(got),len(want))
                assert z in got;matches+=1;positive+=1
    rng=random.Random(31039);spectrum_tests=0
    for k,p in [(3,2),(4,3),(5,2)]:
        for n in range(k,k+7):
            for j in range(6):
                G=random_regular(n,k,rng)
                sp,beta=spectrum(G,p,cutoff=12)
                if sp is not None:spectrum_tests+=1
                for h in range(1,4):
                    for t in range(1,h+1):
                        if gcd(2*h+1,t)!=1:continue
                        got,b=count_bicycle(G,h,t,p,cutoff=12)
                        if got is None:continue
                        want=count_csp(G,h,t);assert got==want,(k,n,h,t,b,len(got),len(want));matches+=1;positive+=bool(got)
                        assert sp is not None and got=={z for i,j,z in sp if (i,j)==(h,t)}
    print('layered witnesses',tests,'size skips',skips,'full exact comparisons',matches,'positive',positive,'spectrum tests',spectrum_tests,flush=True)

if __name__=='__main__':
    import sys
    if len(sys.argv)>1 and sys.argv[1]=='words':check_words(int(sys.argv[2]))
    else:check_graphs()
