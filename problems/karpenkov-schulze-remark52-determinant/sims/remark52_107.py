#!/usr/bin/env python3
"""Exact rational replay: Karpenkov--Schulze Remark 5.2 and tree-core extension.
Standard library only. Tests the identity, not a proof by sampling.
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random
import heapq


def det_int(a):
    a=[list(row) for row in a]; n=len(a); sign=1; prev=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if a[i][k]),None)
        if i is None:return 0
        if i!=k:a[i],a[k]=a[k],a[i];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                q,r=divmod(a[i][j]*p-a[i][k]*a[k][j],prev)
                assert r==0
                a[i][j]=q
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]


def br(p,i,j,k):
    a,b,c=p[i],p[j],p[k]
    return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])


def edge(i,j):return (min(i,j),max(i,j))


def adjacency(n,E):
    A=[[] for _ in range(n)]
    for i,j in E:A[i].append(j);A[j].append(i)
    return A


def good(p,E):
    return all(br(p,i,j,k) for i,ns in enumerate(adjacency(len(p),E)) for j,k in combinations(ns,2))


def rigidity_minor(p,E):
    out=[]
    for i,j in E:
        row=[0]*(2*len(p))
        for c in range(2):row[2*i+c]=p[i][c]-p[j][c];row[2*j+c]=-row[2*i+c]
        out.append(row[3:])
    return det_int(out)


def sign(perm):return (-1)**sum(a>b for i,a in enumerate(perm) for b in perm[i+1:])


# Source labels 1,...,8 shifted by 1 internally.
G8=sorted([edge(i,j) for i in (0,1) for j in range(2,6)]+[(2,6),(3,6),(4,7),(5,7),(6,7)])


def check_remark(p):
    b=lambda i,j,k:br(p,i-1,j-1,k-1)
    M1=Q(b(1,4,2)*b(4,7,8)*b(7,3,2)*b(3,1,5),b(1,4,5)*b(4,7,2)*b(7,3,8)*b(3,1,2))
    M2=Q(b(1,6,2)*b(6,8,5)*b(8,7,4)*b(7,3,2)*b(3,1,5),b(1,6,5)*b(6,8,2)*b(8,7,5)*b(7,3,4)*b(3,1,2))
    B=b(1,4,2)*b(1,6,2)*b(6,8,5)*b(8,7,4)*b(7,3,2)*b(3,1,5)
    lhs=(p[1][1]-p[0][1])*B*(1/M1+1/M2-1)
    assert lhs==rigidity_minor(p,G8)
    return M1,M2


def check_tree(p,E):
    E=sorted(E);A=adjacency(len(p),E)
    leaves=[v for v in range(2,len(p)) if 0 in A[v] and 1 in A[v]]
    j=leaves[-1];a=next(v for v in A[0] if v!=j)
    incoming={a:0};order=[a];s={edge(0,a):Q(1)};piv=[];P=1
    for v in order:
        u=incoming[v]; w1,w2=sorted(set(A[v])-{u}); t=s[edge(u,v)]
        D=br(p,v,w1,w2);P*=D
        e1,e2=edge(v,w1),edge(v,w2);assert e1 not in s and e2 not in s
        s[e1]=-t*Q(br(p,v,u,w2),D)
        s[e2]=-t*Q(br(p,v,w1,u),D)
        piv.extend([e1,e2])
        for w in (w1,w2):
            if w>=2:assert w not in incoming;incoming[w]=v;order.append(w)
    assert len(order)==len(p)-2 and len(s)==len(E)
    assert all(s.values())
    for v in range(2,len(p)):
        for c in range(2):assert sum(s[edge(v,w)]*(p[w][c]-p[v][c]) for w in A[v])==0
    T=sum(s[edge(0,i)]*br(p,0,i,j) for i in A[0])
    dy=p[1][1]-p[0][1]
    perm=[E.index(e) for e in piv+[edge(0,a)]]
    assert Q(sign(perm)*P*dy*T,br(p,0,1,j))==rigidity_minor(p,E)
    # Compute each reduced cycle from original vertices, with the hub-0
    # reference frame j and the unique off-cycle neighbor at each core vertex.
    lambdas=[]
    for i in A[0]:
        if i in (a,j):continue
        q=[i]
        while q[-1]!=a:q.append(incoming[q[-1]])
        C=[0]+q
        M=Q(1)
        for h,v in enumerate(C):
            u,w=C[h-1],C[(h+1)%len(C)]
            frame=j if v==0 else next(x for x in A[v] if x not in (u,w))
            M*=Q(br(p,u,v,frame),br(p,v,w,frame))
        lam=-s[edge(0,i)]*Q(br(p,0,i,j),br(p,0,a,j))
        assert 1/M==lam;lambdas.append(lam)
    assert T==br(p,0,a,j)*(1-sum(lambdas))


def tree_from_prufer(seq,n):
    deg=[1]*n
    for v in seq:deg[v]+=1
    leaves=[v for v in range(n) if deg[v]==1];heapq.heapify(leaves);E=[]
    for v in seq:
        u=heapq.heappop(leaves);E.append(edge(u+2,v+2));deg[v]-=1
        if deg[v]==1:heapq.heappush(leaves,v)
    E.append(edge(leaves[0]+2,leaves[1]+2))
    return E


def random_graph(k,rng):
    # Random degree <= 3 tree via a growing tree, then assign hub incidences.
    E=[(2,3)];deg=[0,0,1,1]+[0]*(k-2)
    for v in range(4,k+2):
        u=rng.choice([w for w in range(2,v) if deg[w]<3]);E.append((u,v));deg[u]+=1;deg[v]+=1
    for v in range(2,k+2):
        if deg[v]==1:E.extend([(0,v),(1,v)])
        elif deg[v]==2:E.append((rng.randrange(2),v))
    A=adjacency(k+2,E)
    return sorted(E) if min(len(A[0]),len(A[1]))>=3 else None


def placement(n,E,rng,flat=False):
    while True:
        p=[(rng.randint(-80,80),rng.randint(-80,80)) for _ in range(n)]
        if flat:p[1]=(p[1][0],p[0][1])
        if good(p,E):return p


if __name__=='__main__':
    rng=Random(10752)
    # Source Example 5.3, which is exactly stressable.
    p=[(3,-6),(-3,6),(1,-6),(-4,3),(-1,6),(4,-3),(-3,0),(3,0)]
    # Correct p7,p8 from source: p7=(-3,3), p8=-p7.
    p[6]=(-3,3);p[7]=(3,-3)
    assert check_remark(p)==(Q(-1,2),Q(1,3))
    check_tree(p,G8)
    for i in range(1000):
        p=placement(8,G8,rng,flat=(i%5==0));check_remark(p);check_tree(p,G8)
    tests=0
    for k in range(4,25):
        for i in range(30):
            E=None
            while E is None:E=random_graph(k,rng)
            p=placement(k+2,E,rng,flat=(i%5==0));check_tree(p,E);tests+=1
    print('PASS: source example, 1000 G8 exact signed identities,',tests,'larger tree-core determinants and all their cycle ratios; includes horizontal pinning')
