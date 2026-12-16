#!/usr/bin/env python3
"""Exact binary-size bearing-deck comparison of subdivisions of fixed multigraphs.
A kernel is a list of (u,v,positive integer length) edges, including loops.
Vertices are 0,...,n-1. Parallel edges are separate entries.
No iteration over the number of degree-two vertices is needed.
"""
from collections import defaultdict, Counter
from dataclasses import dataclass
from math import gcd
from itertools import combinations

# One-variable integer affine forms (slope, intercept).
def plus(x,y):return (x[0]+y[0],x[1]+y[1])
def minus(x,y):return (x[0]-y[0],x[1]-y[1])
def scale(k,x):return (k*x[0],k*x[1])
def val(f,t):return f[0]*t+f[1]
def ceildiv(a,b):return -((-a)//b)

def partition(lo,hi,forms):
    """Integer intervals on which each affine form has constant sign."""
    B={lo,hi+1}
    for a,b in forms:
        if a:
            q=(-b)//a
            for v in (q,q+1):
                if lo<v<=hi:B.add(v)
    Q=sorted(B)
    return [(u,v-1) for u,v in zip(Q,Q[1:])]

class NotGeodetic(ValueError):
    pass

@dataclass(frozen=True)
class Family:
    shape: tuple
    lo: int
    hi: int
    slope: tuple
    intercept: tuple
    def size(self):return self.hi-self.lo+1
    def code(self,t):return self.shape,tuple(a*t+b for a,b in zip(self.slope,self.intercept))

def simple_kernel(n,E):
    assert n>=1
    A=[[] for i in range(n)];short=set()
    for u,v,l in E:
        if not (0<=u<n and 0<=v<n and l>0):raise ValueError('bad edge')
        if u==v and l<3:raise ValueError('loop must expand to a simple cycle')
        if l==1:
            p=tuple(sorted((u,v)))
            if p in short:raise ValueError('duplicate unit edge')
            short.add(p)
        A[u].append(v);A[v].append(u)
    S={0};Q=[0]
    for u in Q:
        for v in A[u]:
            if v not in S:S.add(v);Q.append(v)
    if len(S)!=n:raise ValueError('kernel disconnected')

def paths(n,E,r):
    A=[[] for _ in range(n)]
    for u,v,l in E:
        if u!=v:A[u].append((v,l));A[v].append((u,l))
    F=[set() for _ in range(n)]
    def dfs(u,seen,f):
        F[u].add(f)
        for v,l in A[u]:
            if v not in seen:dfs(v,seen|{v},plus(f,l))
    dfs(r,{r},(0,0));assert all(F)
    return [tuple(sorted(f)) for f in F]

def rooted_tree(n,E,r,D,t):
    """Build compressed nonhorizontal graph for one root interval.
    D gives affine distances from root to the kernel sites. Edge lengths
    and distances have even slopes (internal-root coordinate is 2t+parity).
    """
    A=[[] for i in range(n)];nedges=0
    def add(u,v,l):
        nonlocal nedges
        assert val(l,t)>0
        A[u].append((v,l));A[v].append((u,l));nedges+=1
    def stub(u,l):
        if val(l,t)>0:
            v=len(A);A.append([]);add(u,v,l)
        else:assert val(l,t)==0
    for u,v,l in E:
        delta=plus(l,minus(D[v],D[u]));s=val(delta,t);ll=val(l,t)
        assert 0<=s<=2*ll
        if s in (0,2*ll):add(u,v,l);continue
        if s%2==0:raise NotGeodetic(('two lower neighbors inside segment',r,t,u,v,s,ll))
        assert delta[0]%2==0 and delta[1]%2==1
        j=(delta[0]//2,(delta[1]-1)//2)
        stub(u,j);stub(v,minus(minus(l,(0,1)),j))
    S={r};Q=[r]
    for u in Q:
        for v,l in A[u]:
            if v not in S:S.add(v);Q.append(v)
    if len(S)!=len(A) or nedges!=len(A)-1:
        raise NotGeodetic(('nonhorizontal graph is not a tree',r,t,nedges,len(A)))
    def dfs(u,p):
        B=[]
        for v,l in A[u]:
            if v==p:continue
            w=u
            while len(A[v])==2:
                z,e=next((z,e) for z,e in A[v] if z!=w);w,v=v,z;l=plus(l,e)
            B.append((l,dfs(v,w)))
        return tuple(B)
    return dfs(r,-1)

def all_forms(T):return [l for l,C in T]+[f for l,C in T for f in all_forms(C)]

def canonical(T,t):
    """Canonical weighted tree at t, with ordered shape and affine lengths."""
    B=[]
    for l,C in T:
        key,shape,forms=canonical(C,t)
        B.append(((val(l,t),key),shape,(l,)+forms))
    B.sort(key=lambda x:x[0])
    return tuple(x[0] for x in B),tuple(x[1] for x in B),tuple(f for x in B for f in x[2])

def root_interval(n,E,r,lo,hi):
    if lo>hi:return
    F=paths(n,E,r)
    comparisons=[minus(a,b) for X in F for a,b in combinations(X,2)]
    for L,U in partition(lo,hi,comparisons):
        D=[min(X,key=lambda f:val(f,L)) for X in F]
        tests=[]
        for u,v,l in E:
            d=plus(l,minus(D[v],D[u]));e=minus(scale(2,l),d)
            tests.extend((d,e,minus(d,(0,1)),minus(e,(0,1))))
        for A,B in partition(L,U,tests):
            T=rooted_tree(n,E,r,D,A)
            forms=all_forms(T)
            for i,j in partition(A,B,[minus(a,b) for a,b in combinations(forms,2)]):
                key,shape,fs=canonical(T,i)
                yield Family(shape,i,j,tuple(a for a,b in fs),tuple(b for a,b in fs))

def deck(n,E):
    """Return exact multiset of arithmetic-progression card families.
    Raises NotGeodetic iff the expanded connected simple graph is nongeodetic.
    """
    E=tuple(E);simple_kernel(n,E);out=[]
    const=[(u,v,(0,l)) for u,v,l in E]
    for r in range(n):out.extend(root_interval(n,const,r,0,0))
    for i,(u,v,l) in enumerate(E):
        for p in (0,1):
            lo=ceildiv(1-p,2);hi=(l-1-p)//2
            if lo>hi:continue
            F=const[:i]+const[i+1:]+[(u,n,(2,p)),(n,v,(-2,l-p))]
            out.extend(root_interval(n+1,F,n,lo,hi))
    assert sum(F.size() for F in out)==n+sum(l-1 for u,v,l in E)
    return tuple(out)

def bezout(a,b):
    # returns positive gcd and Bezout coefficients for signed a,b
    x,y=abs(a),abs(b);s,t,u,v=1,0,0,1
    while y:
        q=x//y;x,y=y,x-q*y;s,t=t,s-q*t;u,v=v,u-q*v
    return x,s if a>=0 else -s,u if b>=0 else -u

def count_equal(P,Q):
    """Number of ordered pairs of integer positions with equal card code."""
    if P.shape!=Q.shape:return 0
    rows=[]
    for a,b,c,d in zip(P.slope,P.intercept,Q.slope,Q.intercept):
        if not a and not c:
            if b!=d:return 0
        else:rows.append((a,-c,d-b))
    if not rows:return P.size()*Q.size()
    a,b,c=rows[0]
    for d,e,f in rows[1:]:
        det=a*e-b*d
        if det:
            x=c*e-b*f;y=a*f-c*d
            if x%det or y%det:return 0
            x//=det;y//=det
            return int(P.lo<=x<=P.hi and Q.lo<=y<=Q.hi and all(i*x+j*y==k for i,j,k in rows))
        if a*f!=d*c or b*f!=e*c:return 0
    g,s,t=bezout(a,b)
    if c%g:return 0
    x=s*(c//g);y=t*(c//g);dx=b//g;dy=-a//g
    bounds=[]
    for z,d,L,U in ((x,dx,P.lo,P.hi),(y,dy,Q.lo,Q.hi)):
        if d>0:bounds.append((ceildiv(L-z,d),(U-z)//d))
        elif d<0:bounds.append((ceildiv(U-z,d),(L-z)//d))
        elif not L<=z<=U:return 0
    return max(0,min(U for L,U in bounds)-max(L for L,U in bounds)+1)

def difference_square(A,B):
    groups=defaultdict(list)
    for sign,D in ((1,A),(-1,B)):
        for P in D:groups[P.shape].append((sign,P))
    S=0
    for G in groups.values():
        for i,(s,P) in enumerate(G):
            S+=count_equal(P,P)
            for t,Q in G[i+1:]:S+=2*s*t*count_equal(P,Q)
    assert S>=0
    return S

def same_deck(n,E,m,F):return difference_square(deck(n,E),deck(m,F))==0

def literal(n,E):
    simple_kernel(n,E);G=[[] for i in range(n)]
    def e(u,v):G[u].append(v);G[v].append(u)
    for u,v,l in E:
        for _ in range(l-1):
            w=len(G);G.append([]);e(u,w);u=w
        e(u,v)
    return G

def literal_deck(n,E):
    G=literal(n,E);out=Counter()
    for r in range(len(G)):
        D={r:0};Q=[r];A=defaultdict(list);p={r:None}
        for u in Q:
            for v in G[u]:
                if v not in D:D[v]=D[u]+1;Q.append(v);p[v]=u;A[u].append(v)
                elif D[v]==D[u]+1 and p[v]!=u:raise NotGeodetic('BFS tie')
        def f(u):
            B=[]
            for v in A[u]:
                l=1
                while len(A[v])==1:v=A[v][0];l+=1
                B.append(((0,l),f(v)))
            return tuple(B)
        _,shape,forms=canonical(f(r),0);out[(shape,tuple(b for a,b in forms))]+=1
    return out

def expand_families(F):return Counter(P.code(t) for P in F for t in range(P.lo,P.hi+1))
