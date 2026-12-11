#!/usr/bin/env python3
"""Exact star/mesoscopic cap keys and arithmetic-tail tests, stdlib only.
Requires triangular96.py. Leading keys are eventual comparison tools;
ordinary exact cap formulas permit independent finite checks.
"""
from math import comb, factorial, floor, log1p, prod
from itertools import combinations
from triangular96 import (fall, u_sequence, split_paths, repeated_pair_cap,
                          pendant_cap, adjacency, literal_paths)
import argparse


def E(k):
    assert k>=0
    v=1
    for i in range(1,k+1): v=1+i*v
    return v


def star_cap(m,b):
    """Two identical 3-neighbor hubs, safe large-hub anchor."""
    N=m-2; K=N+1-b
    return (K-4)*E(N-1)+12*(K-5)*E(N-2)-12*(K-7)*E(N-4)


def base_count(h,A,a):
    if A+1-a<0: return 0
    U=list(u_sequence(h,A+1-a)); f=1; total=0
    for l in range(A+1):
        g=l+1-a
        if g>=0: total+=f*U[g]
        f*=A-l
    return total


def disjoint_cap(h,A,p):
    """Positive coefficient formula for core--matched endpoint anchor."""
    u=A-2*p+1; v=p-1
    assert u>=0
    U=list(u_sequence(h,A)); qm2=qm1=0; q=1; fac=1; ans=0
    for j in range(A):
        fac*=j+1
        ans+=q*fac*U[j+1]
        if j==A-1: break
        numerator=(u-j)*q+(2*v-j+1)*qm1+(u+2*v-j+2)*qm2
        assert numerator%(j+1)==0
        qm2,qm1,q=qm1,q,numerator//(j+1)
    return ans-1


def meso_cap(h,p,m,kind=None):
    A=m-h-2
    if kind=='X': return repeated_pair_cap(h,m)
    if p==0: return split_paths(h,A)-1
    if p==1:
        f=base_count(h,A-1,0); g=base_count(h-1,A,2)
        if kind=='P1x': return split_paths(h,A)-f-1
        if kind=='P1y': return split_paths(h,A)-g-1
        return split_paths(h,A)-min(f,g)-1
    if kind=='P' or (kind is None and m<=(2*h-1)*p+3):
        return pendant_cap(h,m,p)
    return disjoint_cap(h,A,p)


def intfall(x,k):
    return prod(range(x-k+1,x+1))


def U(h,x):
    term=1; total=1
    for c in range(h):
        num=term*(h-c)*(x-c)
        assert num%(c+1)==0
        term=num//(c+1); total+=term
    return total


def poisson(f,D,degree):
    """E[f(D-B)] for Poisson(1), exact integer via Newton differences."""
    vals=[f(D-i) for i in range(degree+1)]
    out=0; fac=1
    for k in range(degree+1):
        assert vals[0]%fac==0,(D,degree,k,vals[0],fac)
        out+=vals[0]//fac
        vals=[v-u for u,v in zip(vals,vals[1:])]
        fac*=k+1
    return out


def fquot(D,F):
    assert D>=F>=0
    return prod(range(F+1,D+1))


def split_key(h,D,F,shift=0):
    return fquot(D,F)*poisson(lambda w:U(h,w+shift),D,h)


def pend_key(h,A,p,F):
    result=0
    for eps in (0,1):
        for eta in (0,1):
            a=1-eps+eta
            for j in range(p-1):
                D=A-eps-j; s=h-eta-j
                f=lambda w:intfall(2*w+j+1-a,j)*U(s,w+1-a)
                result+=(-1)**(eps+eta+j)*comb(p-2,j)*fquot(D,F)*poisson(f,D,h-eta)
    return result


def disjoint_key(h,A,p,F):
    result=0
    for j in range(p):
        f=lambda w:intfall(w+j,j)*U(h,w+j)
        for eps in (0,1):
            D=A-eps-2*j
            result+=(-1)**(eps+j)*comb(p-1,j)*2**j*fquot(D,F)*poisson(f,D,h+j)
    return result


def meso_key(h,p,m,F,kind=None):
    A=m-h-2
    if kind=='X':
        return split_key(h,A,F)+4*(split_key(h,A-1,F)-split_key(h,A-2,F))
    if p==0: return split_key(h,A,F)
    if p==1:
        base=split_key(h,A,F)
        x=base-split_key(h,A-1,F,1)
        y=base-split_key(h-1,A,F,-1)
        return x if kind=='P1x' else y if kind=='P1y' else max(x,y)
    if kind=='P' or (kind is None and m<=(2*h-1)*p+3):
        return pend_key(h,A,p,F)
    return disjoint_key(h,A,p,F)


def star_key(m,b,F):
    N=m-2; K=N+1-b
    return (K-4)*fquot(N-1,F)+12*(K-5)*fquot(N-2,F)-12*(K-7)*fquot(N-4,F)


def branch(h,p,m):
    # h,p describe the b* triangular decomposition.
    if p==h: return h+1,0,'X'
    if p<=1: return h,p,None
    return h,p,'P' if m<=(2*h-1)*p+3 else 'D'


def compare_key(h,p,m):
    b=h*(h+1)//2+p
    g,z,kind=branch(h,p,m); F=m-2-4*g-10
    d=star_key(m,b,F)-meso_key(g,z,m,F,kind)
    if d: return (d>0)-(d<0)
    return (-1)**(g+int(kind=='D'))


def alpha():
    lo,hi=.5,.8
    for _ in range(60):
        x=(lo+hi)/2
        if 2*x+log1p(-x)>0: lo=x
        else: hi=x
    return (lo+hi)/2


def center(h,p):
    a=alpha(); u=1-a; b=h*(h+1)//2+p; H=h+int(p==h)
    f=0 if p==0 else 1 if p==1 else min(2,1+4*a*p/h)
    return b/a-u*H/a+2+u*(2*a-2*a*a/3+f-(12*u-3)/u)/(a*(2*a-1))


def literal_star():
    total=0
    for m in range(8,12):
        N=m-2; ordinary=m-1
        for t in range(4,ordinary+1):
            b=N-t-2
            # large hub index ordinary, small hubs indices m,m+1.
            # b need not be nonnegative for this identity test.
            F=[(ordinary,i) for i in range(t,ordinary)]
            G=adjacency(m,F)
            G+= [0,0]
            for i in (m,m+1):
                for x in range(3): G[i]|=1<<x; G[x]|=1<<i
            assert star_cap(m,b)==literal_paths(G,ordinary,3)-1,(m,t,b)
            total+=1
    print('literal L2(3) star anchor checks',total)


def tail_check(h,p,m,kind):
    # Compare e*F!*key against cap+1 using an exact rational interval for e.
    N=m-2; F=N-4*h-10
    key=meso_key(h,p,m,F,kind); cap=meso_cap(h,p,m,kind)
    K=N+2*h+8; den=factorial(K)
    num=factorial(F)*key*E(K)-(cap+1)*den
    # 0<e-E(K)/K!<2/(K+1)!, scaled error <1 here.
    assert 2*abs(key)*factorial(F)<factorial(K+1)
    sign=(-1)**(h+int(kind=='D'))
    assert sign*num>den,(h,p,m,kind,sign)
    # Uniform tail lower magnitude at least h!/(10 A^2) eventually.
    # Check only parity for finite tests; no effective cutoff claim.
    return sign


def test_tails(hmin,hmax):
    count=0
    for h in range(hmin,hmax+1):
        m=floor((h*(h+1)//2+h//2)/alpha())+2
        for p,kind in [(0,None),(0,'X'),(1,'P1x'),(1,'P1y'),(2,'P'),(h,'P'),(2,'D'),(h,'D')]:
            tail_check(h,p,m,kind); count+=1
    print('exact rational signed tail checks',count)


def test_crossings(hmin,hmax,all_residues=False):
    tested=0; comps=0; err=0.; keyties=0
    for h in range(hmin,hmax+1):
        ps=range(h+1) if all_residues else sorted(set((0,1,h//4,h//2,h-1,h)))
        for p in ps:
            b=h*(h+1)//2+p; c=center(h,p); g,z,kind=branch(h,p,0)
            pairs=[]
            for m in range(floor(c)-2,floor(c)+4):
                g,z,kind=branch(h,p,m); sc=star_cap(m,b); mc=meso_cap(g,z,m,kind)
                sign=(sc>mc)-(sc<mc)
                expected=compare_key(h,p,m)
                assert sign==expected and sign!=0,(h,p,m,sign,expected)
                F=m-2-4*g-10
                keyties+=int(star_key(m,b,F)==meso_key(g,z,m,F,kind))
                pairs.append((sc,mc)); comps+=1
            assert all(s1*c0>s0*c1 for (s0,c0),(s1,c1) in zip(pairs,pairs[1:])),(h,p,c)
            assert pairs[0][0]<pairs[0][1] and pairs[-1][0]>pairs[-1][1],(h,p,c)
            first=floor(c)-2+next(i for i,(s,mc) in enumerate(pairs) if s>mc)
            err=max(err,abs(first-c)); tested+=1
        if h%5==0: print('crossings progress',h,tested,comps,flush=True)
    print('exact crossings',tested,'key comparisons',comps,'key equalities',keyties,'max integer shift error',err)


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--literal',action='store_true');p.add_argument('--tails',nargs=2,type=int);p.add_argument('--cross',nargs=2,type=int);p.add_argument('--all-residues',action='store_true')
    a=p.parse_args()
    if a.literal: literal_star()
    if a.tails: test_tails(*a.tails)
    if a.cross: test_crossings(*a.cross,a.all_residues)
