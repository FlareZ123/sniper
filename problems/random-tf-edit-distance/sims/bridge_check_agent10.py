"""Exact combinatorial checks of the Gaussian bridge support/angle lemmas."""
from itertools import product
from fractions import Fraction as F
from random import Random
from math import prod
import heapq

def ideals_and_tight(n, allocation, demand):
    weights = {}
    arcs = set()
    for (R,i), x in allocation.items():
        if not x: continue
        assert R >> i & 1
        weights[R] = weights.get(R,0) + x
        arcs.update((j,i) for j in range(n) if R >> j & 1 and j != i)
    assert all(sum(x for (R,j),x in allocation.items() if j==i)==demand for i in range(n))
    tight=[]
    for S in range(1<<n):
        d = sum(x for R,x in weights.items() if R&S == R)
        assert d <= demand*S.bit_count()
        ideal = all(not (S>>j&1) or (S>>i&1) for i,j in arcs)
        assert (d==demand*S.bit_count()) == ideal
        if ideal: tight.append(S)
    return tight

def tree_from_prufer(p):
    n=len(p)+2
    deg=[1]*n
    for v in p: deg[v]+=1
    q=[i for i in range(n) if deg[i]==1];heapq.heapify(q)
    edges=[]
    for v in p:
        u=heapq.heappop(q);edges.append((u,v));deg[v]-=1
        if deg[v]==1:heapq.heappush(q,v)
    edges.append(tuple(q));return edges

def det(A):
    A=[list(map(F,row)) for row in A]; d=F(1)
    for i in range(len(A)):
        pivot=next(j for j in range(i,len(A)) if A[j][i])
        if i!=pivot:A[i],A[pivot]=A[pivot],A[i];d=-d
        q=A[i][i];d*=q
        for j in range(i+1,len(A)):
            r=A[j][i]/q
            for k in range(i+1,len(A)):A[j][k]-=r*A[i][k]
    return d

def gram_check(edges,m):
    n=len(m); c=min(range(n),key=m.__getitem__)
    adj=[[] for _ in m]
    for i,(u,v) in enumerate(edges):adj[u].append((v,i));adj[v].append((u,i))
    children={};todo=[(c,-1)]
    while todo:
        u,p=todo.pop()
        for v,i in adj[u]:
            if v!=p:children[i]=v;todo.append((v,u))
    vec=[]
    for u,v in edges:
        z=[0]*n;z[u]=-1;z[v]=1;vec.append(z)
    M=[[sum(F(a*b,w) for a,b,w in zip(x,y,m)) for y in vec] for x in vec]
    S=[[F(1,m[c])+(F(1,m[children[i]]) if i==j else 0) for j in range(n-1)] for i in range(n-1)]
    assert all(M[i][j]<=S[i][j] for i in range(n-1) for j in range(n-1))
    target=F(sum(m),prod(m));assert det(M)==det(S)==target
    if M==S and n>=3:
        center=next(v for v in range(n) if len(adj[v])==n-1)
        assert m[center]==min(m)
        assert all(u==center for u,v in edges) or all(v==center for u,v in edges)

def paired_chain(r):
    # Squared weights 25 initially, 16 per subsequent internal pair, 9 across predecessor pair.
    # Scale by 2 so each vertex demand is 25.
    a={(3,0):25,(3,1):25}
    for j in range(1,r):
        u=2*j;v=u+1;R=(1<<u)|(1<<v);T=(1<<(u-1))|(1<<u)
        a[(R,u)]=7;a[(R,v)]=25;a[(T,u)]=18
    expected=[(1<<(2*j))-1 for j in range(r+1)]
    assert ideals_and_tight(2*r,a,25)==expected

if __name__=='__main__':
    rng=Random(20261130); hyper=0; trees=0; weighted=0
    for n in range(2,9):
        for _ in range(100):
            a={};D=10
            for i in range(n):
                for j in range(D):
                    R=rng.randrange(1<<n)|(1<<i)
                    a[(R,i)]=a.get((R,i),0)+1
            ideals_and_tight(n,a,D);hyper+=1
    for n in range(2,6):
        for p in product(range(n),repeat=n-2):
            for flips in product(range(2),repeat=n-1):
                e=[(v,u) if f else (u,v) for (u,v),f in zip(tree_from_prufer(p),flips)]
                gram_check(e,[1]*n);trees+=1
    for _ in range(1000):
        n=rng.randrange(2,9);p=[rng.randrange(n) for _ in range(n-2)]
        e=[(v,u) if rng.randrange(2) else (u,v) for u,v in tree_from_prufer(p)]
        gram_check(e,[rng.randrange(1,6) for _ in range(n)]);weighted+=1
    for r in range(1,8):paired_chain(r)
    print(f'PASS: {hyper} balanced integer allocations, {trees} oriented labeled trees (2<=n<=5), {weighted} weighted oriented trees, paired-chain r=1..7')
