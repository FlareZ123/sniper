#!/usr/bin/env python3
"""Exact rational continuous/discrete orthant metrics on lattice quotients.

B is a square basis matrix specified by rows. steps[i] is None for a
continuous coordinate, or a positive Fraction for a discrete coordinate.
The lattice B Z^d must lie in the stated hybrid grid.
"""
from fractions import Fraction as F
from itertools import permutations, combinations
from math import gcd,lcm
from functools import reduce
from heapq import heappush,heappop
from cyclic_metric import dijkstra, deficit


def det(a):
    n=len(a)
    if n==0:return 1
    if n==1:return a[0][0]
    return sum((-1)**j*a[0][j]*det([row[:j]+row[j+1:] for row in a[1:]]) for j in range(n))


def adj(a):
    n=len(a)
    return [[(-1)**(i+j)*det([[a[k][l] for l in range(n) if l!=i] for k in range(n) if k!=j]) for j in range(n)] for i in range(n)]


def gcd_minors(a,size):
    if size==0:return 1
    return reduce(gcd,(det([[a[i][j] for j in cols] for i in rows]) for rows in combinations(range(len(a)),size) for cols in combinations(range(len(a[0])),size)),0)


def cyclic_component(B,steps):
    k=[]
    for row,h in zip(B,steps):
        if h is None:continue
        rr=[F(v)/h for v in row]
        if any(v.denominator!=1 for v in rr):return False
        k.append([int(v) for v in rr])
    r=len(k)
    return r==0 or (gcd_minors(k,r)!=0 and gcd_minors(k,r-1)==1)


def finite_group_metric(A,weights):
    """Z^d/A Z^d via adjugate congruence, valid for noncyclic groups too."""
    d=len(A);m=abs(det(A));assert m>0
    C=adj(A)
    moves=[tuple(C[i][j]%m for i in range(d)) for j in range(d)]
    zero=(0,)*d;w={zero:F(0)};q=[(F(0),zero)]
    while q:
        t,g=heappop(q)
        if w[g]!=t:continue
        for v,h in zip(moves,weights):
            b=tuple((a+c)%m for a,c in zip(g,v));u=t+h
            if b not in w or u<w[b]:w[b]=u;heappush(q,(u,b))
    assert len(w)==m
    return w,moves


def evaluate(B,steps,refinement=1):
    """Returns exact (order-of-discretization, mean, sup, deficit).

    A common rational mesh can discretize the continuous axes without
    changing the hybrid metric: add half the sum of steps to the mean and
    their sum to the supremum. Refinement is a diagnostic only.
    """
    d=len(B);assert all(len(row)==d for row in B)
    B=[[F(v) for v in row] for row in B]
    steps=[None if h is None else F(h) for h in steps]
    N=lcm(*(v.denominator for row in B for v in row))*refinement
    hs=[F(1,N) if h is None else h for h in steps]
    A=[[v/h for v in row] for row,h in zip(B,hs)]
    assert all(v.denominator==1 for row in A for v in row)
    A=[[int(v) for v in row] for row in A]
    w,_=finite_group_metric(A,hs)
    u=sum(h for h,s in zip(hs,steps) if s is None)
    mean=sum(w.values())/len(w)+u/2
    D=max(w.values())+u
    assert D>0
    return len(w),mean,D,1-mean/D


def charpoly_disc3(A):
    """Integer discriminant of the monic characteristic cubic."""
    t=sum(A[i][i] for i in range(3))
    s=sum(A[i][i]*A[j][j]-A[i][j]*A[j][i] for i,j in combinations(range(3),2))
    a,b,c=-t,s,-det(A)
    return a*a*b*b-4*b*b*b-4*a*a*a*c-27*c*c+18*a*b*c


def test():
    # Pure continuous L-shape: exact result independent of refinement.
    B=[[3,-1],[-1,3]]
    e=evaluate(B,[None,None]);f=evaluate(B,[None,None],2)
    assert e[1:]==f[1:]
    print('continuous L-shape',e)
    # Product of a circle and a q-element discrete group with rectangular basis.
    for q in range(2,7):
        for h in (F(1,2),F(2),F(5)):
            B=[[1,0],[0,q*h]]
            e=evaluate(B,[None,h]);f=evaluate(B,[None,h],2)
            assert e[1:]==f[1:]
            assert e[1]==(1+(q-1)*h)/2 and e[2]==1+(q-1)*h and e[3]==F(1,2)
    # Non-split rational hybrid in dimension 3.
    B=[[F(2),F(1,2),F(1,3)],[F(-1,2),F(3),F(1,4)],[0,0,2]]
    hs=[None,None,F(1)]
    assert cyclic_component(B,hs)
    e=evaluate(B,hs);f=evaluate(B,hs,2)
    assert e[1:]==f[1:]
    print('non-split hybrid',e)
    # Rank-defect avoidance for a simple-spectrum integer matrix.
    M=[[1,1,0],[0,2,1],[1,0,3]]
    discr=charpoly_disc3(M);assert discr!=0
    for n in (abs(discr),2*abs(discr),3*abs(discr)):
        A=[[n*M[i][j]+(i==j) for j in range(3)] for i in range(3)]
        assert gcd_minors(A,2)==1
    print('pure continuous cyclic approximation discriminant',discr)
    # Mixed block with cyclic discrete component q=2. First 2x2 block has
    # discriminant (1-3)^2+4=8. n divisible by 2 ensures no bad prime.
    for n in (2,4,8,16,32):
        A=[[n+1,n,n],[n,3*n+1,2*n],[0,0,2]]
        assert gcd_minors(A,2)==1
        w,moves=finite_group_metric(A,[F(1,n),F(1,n),F(1)])
        assert all(any(v) for v in moves) and len(set(moves))==3
        D=max(w.values());mean=sum(w.values())/len(w)
        E=evaluate([[F(v,n) for v in A[0]],[F(v,n) for v in A[1]],A[2]],[None,None,F(1)])
        assert E[1]==mean+F(1,n) and E[2]==D+F(2,n)
        print('mixed approximation',n,'m',len(w),'discrete deficit',1-mean/D,'hybrid deficit',E[3])
    print('hybrid exact tests PASS')

if __name__=='__main__':test()
