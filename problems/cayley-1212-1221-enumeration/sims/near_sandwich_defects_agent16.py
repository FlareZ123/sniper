#!/usr/bin/env python3
"""Exact bounded-defect sandwich layers; shuffle moments by bond contraction."""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product
from math import comb, factorial, prod
from fractions import Fraction
from near_sandwich_agent16 import endpoints, cover_cost
import sys


def conv(a,b,d):
    z=[0]*(d+1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:d-i+1]):z[i+j]+=x*y
    return z


def fall(n,j):return prod(range(n-j+1,n+1)) if j<=n else 0


def bond_moments(counts,a,b,d):
    """Sum binom(number of equal adjacencies,j), j<=d over gap shuffles.
    Endpoints are distinct for the rigid shapes. Supports equal endpoints too.
    """
    N=sum(counts)
    if N==0:return [1,int(a==b)]+[0]*max(0,d-1) if d else [1]
    poly=[1]+[0]*d
    for i,n in enumerate(counts):
        if not n:continue
        delta=int(i==a)+int(i==b)
        q=n-1+delta
        poly=conv(poly,[comb(q,j)*fall(n,j) for j in range(min(q,n,d)+1)],d)
    W=factorial(N)//prod(factorial(n) for n in counts)
    out=[]
    for j in range(d+1):
        if j>N:out.append(0);continue
        v=Fraction(W*poly[j],fall(N,j));assert v.denominator==1
        out.append(v.numerator)
    if a==b and counts[a]==N and d>=N+1:out[N+1]+=1
    return out


def omission_moments(gaps,w,allowed,d):
    """Sum binom(allowed-q, j) over marker shuffles, via t=-x/(1+x)."""
    poly=[1]+[0]*d
    for g,c in enumerate(gaps):
        if not sum(c) and w[g]==w[g+1]:return [0]*(d+1)
        poly=conv(poly,bond_moments(c,w[g],w[g+1],d),d)
    return [sum((-1)**i*poly[i]*comb(allowed-i,j-i)
                for i in range(j+1) if 0<=i<=allowed and 0<=j-i<=allowed-i)
            for j in range(d+1)]


def rigid_word(k,left_out,right_out):
    A,B,D=0,1,2; last=k-1
    pre=([last,A] if left_out else [A,last])+list(range(k-2,2,-1))+[B]
    post=[B]+list(range(3,k-1))+([D,last] if right_out else [last,D])
    return tuple(pre+[A,D]+post)


def rigid_profile(k,m,left_out,right_out,hmax,d):
    w=rigid_word(k,left_out,right_out); n=2*k; c=m-1
    f=[w.index(b) for b in range(k)];l=[n-1-w[::-1].index(b) for b in range(k)]
    base=[[0]*k for _ in range(n-1)]; defects=[]
    for i in range(3):
        for j in range(i):
            gg=[g for g in range(n-1) if f[i]<=g<l[i] and f[j]<=g<l[j]]
            if not gg:continue
            assert len(gg)==1
            g=gg[0];base[g][i]=c-1
            defects.append(((g,i,-1),))
    for i in range(3,k):
        h=i-1 if i>3 else 1
        left=[];right=[];cen=[];lo=[];ro=[]
        for g in range(f[i],l[i]):
            A=f[0]<=g<l[0];D=f[2]<=g<l[2];H=f[h]<=g<l[h]
            if A:(lo if H else left).append(g)
            elif D:(ro if H else right).append(g)
            elif H:cen.append(g)
        assert len(left)==len(right)==len(cen)==1
        assert len(lo)==len(ro)==i-2
        x,y,z=left[0],right[0],cen[0]
        base[x][i]=c-int(f[0]<f[i]<l[0]);base[y][i]=c-int(f[2]<l[i]<l[2]);base[z][i]=c
        defects.extend([((g,i,-1),) for g in (x,y,z)])
        defects.extend(((x,i,-1),(z,i,-1),(g,i,1)) for g in lo)
        defects.extend(((y,i,-1),(z,i,-1),(g,i,1)) for g in ro)
    p=c*(3*(k-3)+2)+5;F=3-int(left_out)-int(right_out)
    poles=[0]*(hmax+1); prim=[0]*(d+1)
    for h in range(hmax+1):
        for ds in combinations_with_replacement(range(len(defects)),h):
            gaps=[row[:] for row in base]
            for j in ds:
                for g,i,v in defects[j]:gaps[g][i]+=v
            if min(min(row) for row in gaps)<0:continue
            W=prod(factorial(sum(row))//prod(factorial(x) for x in row) for row in gaps)
            poles[h]+=W
            delta=F-1+2*h
            if delta<=d:
                for j,v in enumerate(omission_moments(gaps,w,p-6-h,d-delta)):
                    prim[delta+j]+=v
    return poles,prim


def closed(r,c):
    A=6*factorial(r*c)//factorial(c)**r
    N=2*(r+1);S=r*(1+c*(r+1));T=r+2*c*r*(r+1)+Fraction(2,3)*c*c*r*(r+1)*(2*r+1)
    H1=2*r+3+c*(r+1)
    H2=Fraction(N*(N+1),2)+N+(r+1)*(c*N-1)+Fraction(c*S*S-T+(c-1)*S,2*r*(r*c-1))
    D=(c+2)*r+1
    E2=Fraction((c-1)**2*(c*r-2),2*(c*r-1))
    return [A,A*(H1+2),A*(H2+2*H1+1)], [A,A*(D-c+3),A*(comb(D,2)+(4-c)*D+4+E2)]


def run(k,m,d=2):
    r=k-3;c=m-1;pole=[0]*(d+1);prim=[0]*(d+1)
    for lft,rgt in product((False,True),repeat=2):
        hmax=max(d-(2-int(lft)-int(rgt)),0)
        p,q=rigid_profile(k,m,lft,rgt,hmax,d)
        F=3-int(lft)-int(rgt)
        for h,v in enumerate(p):
            if F-1+h<=d:pole[F-1+h]+=6*v
        for j,v in enumerate(q):prim[j]+=6*v
    expected_p,expected_q=closed(r,c)
    assert pole[:min(d+1,c-1,3)]==expected_p[:min(d+1,c-1,3)],(k,m,pole,expected_p)
    assert prim[:min(d+1,2*c-1,3)]==expected_q[:min(d+1,2*c-1,3)],(k,m,prim,expected_q)
    print('PASS rigid',k,m,'pole',pole,'primitive',prim,flush=True)
    return pole,prim


def check_bonds():
    rows=0
    for c in product(range(4),repeat=3):
        if sum(c)>7:continue
        arr=tuple(x for x,n in enumerate(c) for _ in range(n))
        words=set(permutations(arr))
        for a,b in product(range(3),repeat=2):
            hist=Counter(sum(x==y for x,y in zip((a,)+w,w+(b,))) for w in words)
            assert bond_moments(c,a,b,4)==[sum(v*comb(j,t) for j,v in hist.items() if j>=t) for t in range(5)],(c,a,b,hist)
            rows+=1
    print('PASS bond contraction',rows,'gap multisets and boundaries')


def independent_endpoint_profile(w,m,p,L,d):
    k=len(w)//2;n=len(w)
    f=[w.index(b) for b in range(k)];l=[n-1-w[::-1].index(b) for b in range(k)]
    I=[((1<<l[b])-1)^((1<<f[b])-1) for b in range(k)]
    U=0;caps=[];act=[];bound=es=0
    for b in range(k):
        cap=tuple(m-1-int(f[a]<f[b]<l[a])-int(f[a]<l[b]<l[a]) for a in range(b))
        caps.append(cap)
        act.append(tuple((g,tuple(a for a in range(b) if I[a]>>g&1)) for g in range(f[b],l[b]) if U>>g&1))
        e=sum(any(f[a]<x<l[a] for a in range(b)) for x in (f[b],l[b]))
        es+=e;bound+=(m-1)*cover_cost(I[:b],I[b]&U)-e;U|=I[b]
    g0=U.bit_count()
    if g0+bound<p-d and g0+2*bound+es<L-d:return None
    A=[];M=0
    for b in range(k):
        active=act[b];cap=caps[b]
        if min(cap,default=0)<0:return None
        @lru_cache(None)
        def dp(j,c):
            if j==len(active):return 0
            _,H=active[j]
            return max(t+dp(j+1,tuple(x-t if a in H else x for a,x in enumerate(c))) for t in range(min(c[a] for a in H)+1))
        opt=dp(0,cap);M+=opt
        def rec(j,c,z,left):
            if j==len(active):
                if left==0:yield tuple(z)
                return
            if left<0 or left>dp(j,c):return
            i,H=active[j]
            for t in range(min(left,min(c[a] for a in H))+1):
                cc=tuple(x-t if a in H else x for a,x in enumerate(c));z[i]=t
                yield from rec(j+1,cc,z,left-t);z[i]=0
        A.append([list(rec(0,cap,[0]*(n-1),opt-i)) if opt>=i else [] for i in range(d+1)])
    g=g0+M;ell=g0+2*M+es
    if g<p-d and ell<L-d:return None
    pole=[0]*(d+1);prim=[0]*(d+1)
    def deficits(i,left,ds):
        if i==k:
            if left==0:yield tuple(ds)
            return
        for x in range(left+1):
            if A[i][x]:yield from deficits(i+1,left-x,ds+[x])
    for h in range(d+1):
        dpole=p-g+h;dprim=L-ell+2*h
        if dpole>d and dprim>d:continue
        for ds in deficits(0,h,[]):
            for x in product(*(A[b][ds[b]] for b in range(k))):
                gaps=list(zip(*x));W=prod(factorial(sum(row))//prod(factorial(v) for v in row) for row in gaps)
                if 0<=dpole<=d:pole[dpole]+=W
                if 0<=dprim<=d:
                    for j,v in enumerate(omission_moments(gaps,w,g-h-(2*k-es),d-dprim)):prim[dprim+j]+=v
    return pole,prim


def independent(k,m,d=2):
    r=k-3;c=m-1;p=c*(3*r+2)+5;L=3*k-2+(2*m-3)*(3*k-7)
    pole=[0]*(d+1);prim=[0]*(d+1);scanned=0
    for w in endpoints(k):
        scanned+=1;x=independent_endpoint_profile(w,m,p,L,d)
        if x:
            pole=[a+b for a,b in zip(pole,x[0])];prim=[a+b for a,b in zip(prim,x[1])]
    ep,ej=closed(r,c)
    assert pole[:min(d+1,c-1,3)]==ep[:min(d+1,c-1,3)],(k,m,pole,ep)
    assert prim[:min(d+1,2*c-1,3)]==ej[:min(d+1,2*c-1,3)],(k,m,prim,ej)
    print('PASS independent',k,m,scanned,pole,prim,flush=True)
    return pole,prim


if __name__=='__main__':
    check_bonds()
    for k in range(5,9):
        for m in range(3,8):run(k,m)
    if '--independent' in sys.argv:
        for m in range(3,7):independent(5,m)
