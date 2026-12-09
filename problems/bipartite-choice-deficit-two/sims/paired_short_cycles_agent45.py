#!/usr/bin/env python3
"""Exact rational diagnostics for short-cycle paired extension. Proof is analytic."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from random import Random
from math import prod


def W(A, ids=None):
    n=len(A)
    if ids is None: ids=tuple(range(n))
    ids=tuple(ids); r=len(ids)
    stars=[[] for _ in ids]
    for i,vi in enumerate(ids):
        y=1-sum(A[vi][vj] for vj in ids)
        assert y>=0
        stars[i].append((1<<i,y))
        N=[j for j,vj in enumerate(ids) if A[vi][vj]>0]
        for k in range(1,len(N)+1):
            for L in combinations(N,k):
                if k==1 and i>L[0]: continue
                C=(i,)+L; M=sum(1<<j for j in C)
                w=prod(A[vi][ids[j]] for j in L)
                for j in C: stars[j].append((M,w))
    @lru_cache(None)
    def z(M):
        if M==0:return F(1)
        i=(M&-M).bit_length()-1
        return sum((w*z(M^S) for S,w in stars[i] if S&M==S),F(0))
    return z((1<<r)-1)


def matching_number(neighbors,A,old):
    conflict={i:{j for j in neighbors if j!=i and any(A[i][c]>0 and A[j][c]>0 for c in range(old))} for i in neighbors}
    def rec(S):
        if not S:return 0
        i=min(S); R=S-{i}
        return max([rec(R)]+[1+rec(R-{j}) for j in R&conflict[i]])
    return rec(set(neighbors))


def q_lower(h,m):
    assert 0<=2*m<=h
    if h==0:return F(1)
    if m==0:return 1-F(h,h+1)**(h+1)
    # z=1-v^2 at the maximizer, 2m v+(h-2m+1)v^2=1.
    a,b=F(0),F(1)
    for _ in range(50):
        v=(a+b)/2
        if 2*m*v+(h-2*m+1)*v*v<=1:a=v
        else:b=v
    # factors of the loss are decreasing in v: evaluate at lower endpoint
    return 1-(1-a*a)**(h-2*m+1)*((1-a)/(1+a))**m


def check(A,old):
    u,v=old,old+1
    U=[i for i in range(old) if A[u][i]>0]
    V=[i for i in range(old) if A[v][i]>0]
    assert not set(U)&set(V)
    h,k=len(U),len(V)
    m,l=matching_number(U,A,old),matching_number(V,A,old)
    if h==0: bound=q_lower(k+1,l)
    elif k==0: bound=q_lower(h+1,m)
    else:bound=q_lower(h,m)*q_lower(k,l)
    a,b=W(A,range(old)),W(A)
    assert b>=bound*a,(old,U,V,m,l,b,a,bound)
    return h,k,m,l


def main():
    rng=Random(450812); seen=set(); ntest=0
    # old graph may have triangles and C4; the two new rows have disjoint old neighbors
    for old in range(0,7):
        for t in range(160):
            n=old+2; X=[[0]*n for _ in range(n)]
            for i,j in combinations(range(old),2):
                X[i][j]=X[j][i]=rng.randrange(5) if rng.random()<.65 else 0
            for i in range(old):
                who=rng.randrange(3)
                if who<2:X[i][old+who]=X[old+who][i]=rng.randrange(1,6)
            X[old][old+1]=X[old+1][old]=rng.randrange(1,6)
            d=max(1,max(map(sum,X)))+rng.randrange(5)
            A=[[F(v,d) for v in R] for R in X]
            seen.add(check(A,old)); ntest+=1
    # fixed four-cycle, old common-neighbor wedge, and cross old dimer
    for old_edges, U,V in [([(0,1)],[0],[1]), ([(0,2),(1,2)],[0,1],[3]), ([(0,2),(1,2),(3,5),(4,5)],[0,1],[3,4])]:
        old=max(max(U+V),max((max(e) for e in old_edges),default=-1))+1
        for x in range(1,5):
            n=old+2; A=[[F(0)]*n for _ in range(n)]
            for i,j in old_edges+[(i,old) for i in U]+[(i,old+1) for i in V]:A[i][j]=A[j][i]=F(1,4)
            A[old][old+1]=A[old+1][old]=F(x,8)
            if max(map(sum,A))<=1:seen.add(check(A,old));ntest+=1
    # triangle sharp bound identity on rational lattice
    tri=0
    for a in range(13):
        for b in range(13-a):
            for c in range(min(12-a,12-b)+1):
                x,y,z=F(a,12),F(b,12),F(c,12)
                A=[[F(0),x,z],[x,F(0),y],[z,y,F(0)]]
                u=x+y+z
                assert W(A)==1-u+u*u-(x+y)*(y+z)*(z+x)
                assert W(A)>=F(11,16); tri+=1
    assert W([[F(0),F(1,4),F(1,4)],[F(1,4),F(0),F(1,4)],[F(1,4),F(1,4),F(0)]])==F(11,16)
    print('PASS:',ntest,'paired instances,',len(seen),'(h,k,m,l) regimes;',tri,'triangle lattice instances')

if __name__=='__main__':main()
