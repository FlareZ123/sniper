#!/usr/bin/env python3
"""Exact k=3 base arrangement and shortest-cycle census for mixed-orbit construction.
The arbitrary-k geometry, group presentation, and optimization are proved analytically.
"""
from collections import defaultdict, Counter, deque
from itertools import permutations, combinations

class GainGraph:
    def __init__(self):
        self.edges={};self.next=0
    def vertex(self):
        v=self.next;self.next+=1;return v
    def edge(self,u,v,g=0):
        assert u!=v
        e=tuple(sorted((u,v)))
        assert e not in self.edges or self.edges[e]==g
        self.edges[e]=g
    def path(self,u,v,length,g=0):
        assert length>=1
        p=[u]+[self.vertex() for _ in range(length-1)]+[v]
        for i,(a,b) in enumerate(zip(p,p[1:])):self.edge(a,b,g if i==length//2 else 0)
        return p
    def adj(self):
        A=defaultdict(list)
        for (u,v),g in self.edges.items():A[u].append((v,g));A[v].append((u,g))
        return A

def k3():
    B=GainGraph(); coords={}; short=[]; ends=[]
    def get(x):
        x=tuple(x)
        if x not in coords:coords[x]=B.vertex()
        return coords[x]
    for i in range(3):
        j,h=[x for x in range(3) if x!=i]
        for s in (-1,1):
            X=[]
            for t in range(min(-3*s,2*s),max(-3*s,2*s)+1):
                x=[0]*3;x[i]=s;x[j]=t;x[h]=-s-t;X.append(tuple(x))
            P=[]
            for x,y in zip(X,X[1:]):
                u,v=get(x),get(y);mid=B.vertex();B.edge(u,mid);B.edge(mid,v)
                P.extend([u,mid])
            P.append(get(X[-1]));short.append(P);ends.extend([P[0],P[-1]])
    assert all(len(p)==11 for p in short)
    for i,p in enumerate(short):
        for j,q in enumerate(short[:i]):assert bool(set(p)&set(q))==(i//2!=j//2)
    # Each straight path is the unique shortest core path between its endpoints.
    A=B.adj()
    for p in short:
        d={p[0]:0};ways={p[0]:1};Q=deque([p[0]])
        while Q:
            u=Q.popleft()
            for v,_ in A[u]:
                if v not in d:d[v]=d[u]+1;ways[v]=0;Q.append(v)
                if d[v]==d[u]+1:ways[v]+=ways[u]
        assert (d[p[-1]],ways[p[-1]])==(10,1)
    cycles=[]
    for i,p in enumerate(short):
        q=B.path(p[-1],p[0],11,1<<(i//2));cycles.append(p+q[1:-1])
    root=B.vertex()
    for v in ends:B.path(root,v,22)
    ccycle=[root]+[B.vertex() for _ in range(3)]
    for i,(u,v) in enumerate(zip(ccycle,ccycle[1:]+ccycle[:1])):B.edge(u,v,7 if i==0 else 0)
    return B,cycles,ccycle

def canonical(c):
    i=c.index(min(c));r=c[i:]+c[:i];return tuple(min(r,r[:1]+r[:0:-1]))

def census(B,limit):
    A=B.adj();counts=Counter();witness={}
    for a in range(B.next):
        seen={a};path=[a]
        def dfs(u,g):
            for v,s in A[u]:
                if v==a:
                    if len(path)>=3 and path[1]<path[-1] and g^s:
                        counts[len(path),g^s]+=1;witness[canonical(path)]=g^s
                elif v>a and v not in seen and len(path)<limit:
                    seen.add(v);path.append(v);dfs(v,g^s);path.pop();seen.remove(v)
        dfs(a,0)
    return counts,witness

def attach(B,walk,D):
    """One collar, including arbitrary backtracks. All relator gains must vanish."""
    L=len(walk)-1;assert L>=4 and walk[0]==walk[-1]
    s=[B.edges[tuple(sorted(e))] for e in zip(walk,walk[1:])]
    p=[0]
    for z in s:p.append(p[-1]^z)
    assert p[-1]==0
    old=walk[:-1]
    for _ in range(D):
        new=[B.vertex() for i in range(L)]
        for i in range(L):
            j=(i+1)%L
            B.edge(new[i],old[i]);B.edge(new[i],old[j],s[i]);B.edge(new[i],new[j],s[i])
        old=new
    c=B.vertex()
    for i,v in enumerate(old):B.edge(c,v,p[i])

def check_triangles(B):
    A=defaultdict(set)
    for u,v in B.edges:A[u].add(v);A[v].add(u)
    for (u,v),g in B.edges.items():
        for w in A[u]&A[v]:
            if w>v:assert g^B.edges[tuple(sorted((u,w)))]^B.edges[tuple(sorted((v,w)))]==0

if __name__=='__main__':
    B,C,S=k3();counts,W=census(B,21)
    assert {a:n for a,n in counts.items() if a[1]!=7}=={(21,1):2,(21,2):2,(21,4):2},counts
    assert counts[4,7]==1
    assert all(W[canonical(c)]==1<<(i//2) for i,c in enumerate(C))
    assert W[canonical(S)]==7
    check_triangles(B)
    # Exact toy collar over a 4-cycle traversed twice, with an immediate backtrack.
    T=GainGraph();u=[T.vertex() for _ in range(4)]
    for i in range(4):T.edge(u[i],u[(i+1)%4],1 if i==3 else 0)
    walk=u+[u[0],u[1],u[0]]+u[1:]+[u[0]]
    attach(T,walk,4);check_triangles(T)
    c,_=census(T,4);assert c==Counter({(4,1):1}),c
    # Balanced squared deviations for all residues, and integer transfer gap.
    for k in range(2,20):
        for b in range(k):
            x=[2 if i<b else 0 for i in range(k)];S=sum(x)
            assert k*sum(t*t for t in x)-S*S==4*b*(k-b)
        for d in range(4,50,2):assert d*d-(d-2)**2-4==4*(d-2)>=8
    print('PASS: exact k=3 geodesics/intersections; complete short nonidentity cycle census',counts)
    print('PASS: backtracking collar triangle gains and unique shortest nonidentity cycle; integer balance gap.')
