#!/usr/bin/env python3
"""Exact rational/interval certificate for ten-matching, degree-11 peaks.
Floating-point only proposes positive rational test variables. Every acceptance
uses outward-rounded integer log intervals, and every split partitions a triangle.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import sqrt, log
from collections import Counter

R=F(1991,1000); a0=F(10001,10000); beta=F(1001,1000); alpha=F(6,5); theta=F(5,4)
EPS=F(1,500); CAP=F(73,250); DELTA=F(1,625); k=10; d=110
W=alpha*a0*beta; r=R
weights=(W/r,1/r,1-1/r)
# Fixed point interval scale. Positive numbers are integer multiples of 2^-80.
S=1<<80; J=32

def ceildiv(a,b):return -((-a)//b)

def series(a,b):
    """Integer bounds on 2 atanh(a/b), 0<=a/b<=1/3."""
    assert 0<=3*a<=b
    lo=S*a//b; hi=ceildiv(S*a,b)
    l2=lo*lo//S; h2=ceildiv(hi*hi,S)
    lp,hp=lo,hi
    L=H=0
    for j in range(J):
        L+=2*lp//(2*j+1)
        H+=ceildiv(2*hp,2*j+1)
        lp=lp*l2//S;hp=ceildiv(hp*h2,S)
    # tail <= 2 u^(2J+1) / ((2J+1)(1-u^2)) <= 9/(4(2J+1)3^(2J+1)).
    H+=ceildiv(9*S,4*(2*J+1)*3**(2*J+1))
    return L,H

LOG2=series(1,3)
@lru_cache(maxsize=200000)
def logs(q):
    q=F(q);assert q>0
    a,b=q.numerator,q.denominator
    e=a.bit_length()-b.bit_length()
    if e>=0:b<<=e
    else:a<<=-e
    if a<b:a<<=1;e-=1
    assert b<=a<2*b
    L,H=series(a-b,a+b)
    if e>=0:return L+e*LOG2[0],H+e*LOG2[1]
    return L+e*LOG2[1],H+e*LOG2[0]

@lru_cache(maxsize=100000)
def fixed_vertex(v):
    x,y=v;z=1-x-y
    assert x>=EPS and x<=CAP and y>=0 and z>=0
    # (1-k) H3 = (k-1) sum p log p, and linear weights; upper interval.
    return sum((k-1)*p*logs(p)[1]+p*logs(w)[1] for p,w in zip((x,y,z),weights) if p)


def proposal(v):
    x,y=map(float,v);z=1-x-y
    # For P=a^2+b^2+c^2+2ab+2bc=1 the saddle has
    # a(a+b)=x, c(c+b)=z, b(a+b+c)=y.
    low,high=0.,1.
    for _ in range(50):
        b=(low+high)/2
        a=2*x/(sqrt(b*b+4*x)+b)
        cc=2*z/(sqrt(b*b+4*z)+b)
        if b*(a+b+cc)<y:low=b
        else:high=b
    b=(low+high)/2
    a=2*x/(sqrt(b*b+4*x)+b)
    cc=2*z/(sqrt(b*b+4*z)+b)
    D=10**12
    return tuple(F(max(1,round(t*D)),D) for t in (a,b,cc))


def cert_triangle(tri):
    ctr=tuple(sum(v[i] for v in tri)/3 for i in range(2))
    a,b,cc=proposal(ctr)
    P=a*a+b*b+cc*cc+2*a*b+2*b*cc
    # Fast reject only. All acceptance is exact below.
    lf=[log(float(t)) for t in (a,b,cc)]; p0=k/2*log(float(P));
    for x,y in tri:
        z=1-x-y
        u=[float(x),float(y),float(z)]
        bound=p0+sum((k-1)*p*log(p)+p*log(float(w))-k*p*t for p,w,t in zip(u,weights,lf) if p)
        if bound> -float(x)/100: return False
    Pupper=F(k,2)*logs(P)[1]
    lower=[logs(t)[0] for t in (a,b,cc)]
    for v in tri:
        x,y=v;z=1-x-y
        U=fixed_vertex(v)+Pupper-k*sum(p*t for p,t in zip((x,y,z),lower))
        if U > -x*S/100:return False
    return True


def check_entropy():
    v0=(EPS,F(0));v1=(CAP,F(0));v2=(CAP,1-CAP);v3=(EPS,1-EPS)
    stack=[((v0,v1,v2),0),((v0,v2,v3),0)]; hist=Counter();nodes=0
    while stack:
        tri,dep=stack.pop();nodes+=1
        if cert_triangle(tri):hist[dep]+=1;continue
        assert dep<60,tri
        # bisect the longest edge in Euclidean (x,y) coordinates (exact)
        a,b=max(((i,j) for i in range(3) for j in range(i+1,3)),key=lambda ij:sum((tri[ij[0]][l]-tri[ij[1]][l])**2 for l in range(2)))
        cidx=3-a-b
        mid=tuple((tri[a][l]+tri[b][l])/2 for l in range(2))
        stack.append(((tri[a],mid,tri[cidx]),dep+1));stack.append(((mid,tri[b],tri[cidx]),dep+1))
    print('ENTROPY PASS',nodes,'nodes',sum(hist.values()),'leaves','depth',max(hist),'hist',dict(sorted(hist.items())))


def check_constants():
    assert alpha>(1-DELTA)**(-d-1)
    # Weighted S/Steiner rooted-tree generating function.
    v=1/R; u=W/R**(k-1)
    def root_bound(U,T):
        B=T+(1+v*T)**(k-1)
        assert U*B**(k-1)<T
        return v*U*B**k
    small=root_bound(u,F(3,1000))
    assert F(11,10)**10>R
    medium=theta*root_bound(F(6,5)*u,F(4,1000))*F(11,12)**240
    assert small+medium<F(3,2000)
    witness=1+(R**2-1)*(k+1)*EPS/(1-2*EPS)
    assert root_bound(F(11,10)*u*witness**k,F(1,100))<1
    assert beta**1001>R
    assert logs(alpha)[0]*F(1,50)-DELTA*S>F(1,1000)*S
    # Small-set cycle surplus cutoff eps0=10^-400, zeta=1/20.
    eps0=F(1,10**400)
    assert (10000*2**k)**20*2*(k+1)*eps0 < F(1,2)**20
    # Rectangle x=z=29/100, y=42/100; near-saddle test.
    x=F(29,100);y=1-2*x;b=F(24,25);P=2+b*b+4*b
    upper=(k-1)*(2*x*logs(x)[1]+y*logs(y)[1])+F(k,2)*logs(P)[1]-k*y*logs(b)[0]
    assert upper< -S/100
    # Root gadget counts and moments via exact enumeration of original trees.
    def poly(edges,root,n):
        c=[[0]*(n+1) for _ in range(2)]
        for mask in range(1<<n):
            if any(mask>>u&1 and mask>>v&1 for u,v in edges):continue
            c[mask>>root&1][mask.bit_count()]+=1
        return c
    treeA=[(0,5),(0,1),(1,2),(2,3),(2,4),(5,6),(6,7),(6,8)]
    treeB=[(0,6),(0,1),(1,2),(1,4),(1,5),(2,3),(6,7),(7,8)]
    pA=poly(treeA,5,9);pB=poly(treeB,0,9)
    assert pA[0]==pB[0] and sum(pA[0])==70
    assert sum(pA[1])==sum(pB[1])==36
    assert sum(i*(u-v) for i,(u,v) in enumerate(zip(pA[1],pB[1])))==4
    # New root is seventh attached leaf, with six siblings. Enumerate directly.
    qA=poly(treeA+[(5,j) for j in range(9,16)],15,16)
    qB=poly(treeB+[(0,j) for j in range(9,16)],15,16)
    assert [sum(t) for t in qA]==[4516,4480]==[sum(t) for t in qB]
    assert qA[1]==qB[1]
    assert sum(i*(u-v) for i,(u,v) in enumerate(zip(qA[0],qB[0])))==4
    assert F(4480,4516)<a0 and 1+F(4480,4516)>R
    assert 1+F(3,5)*F(4480,4516)>R/theta
    assert F(4480,8996)>F(49,100)
    print('CONSTANTS PASS; 2 original and 2 transformed trees; small-polymer correction',float(small+medium))

if __name__=='__main__':
    check_constants();check_entropy()
