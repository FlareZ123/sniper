#!/usr/bin/env python3
"""Exact diagnostics for the fixed-q supercritical equal-small theorem."""
from itertools import combinations
from math import comb, prod
from two_hub_full_endpoint64 import forced, words
from multihub_lower_endpoint64 import projected_paths, mandatory


def qvalues(m, top):
    M=m-1
    v=1; Q={}
    for j in range(M,0,-1):
        if j<M:v=1+(M-j)*v
        if j<=top:Q[j]=v
    return Q


def fall(s,k):
    return prod(range(s-k+1,s+1)) if s>=k else 0


def polynomial(h,J,s,Q):
    t=J+(h+1)*(h+2)//2-h*s
    def R(k,c):
        return sum((-1)**l*comb(c,l)*Q[k+1+l] for l in range(c+1))
    ans=(t-1)*Q[1]
    for k in range(1,h+1):
        for c in range(1,k+1):
            count=fall(s,k+c)*comb(k-1,c-1)//prod(range(1,c+1))
            if count:ans+=fall(h,k)*count*((t-1-k-c)*R(k,c)+c*R(k,c-1))
    return ans


def mixed_components(m,S,U=None):
    if U is None:U=set().union(*S)
    y=max(U)+1;z=y+1
    assert z<m
    a=projected_paths(m-1,S,y,z)
    b=sum(projected_paths(m-1,S,y,v)-a for v in U)
    return a,b


def test_polynomial():
    tests=0
    for h in range(1,5):
        for s in range(2,5):
            for t in (s+2,s+5,2*s+5):
                for m in (t+2,t+6):
                    J=t+h*s-(h+1)*(h+2)//2
                    S=[set(range(s)) for _ in range(h)]
                    a,b=mixed_components(m,S)
                    assert polynomial(h,J,s,qvalues(m,2*h+2))==(t-1)*a+b,(h,m,s,t)
                    tests+=1
            forced.cache_clear();words.cache_clear()
    print('exact forest-polynomial comparisons:',tests)


def test_pairs():
    tests=0
    for s in range(2,6):
        for u in range(2,6):
            for c in range(min(s,u)+1):
                S=set(range(s)); U=set(range(c))|set(range(s,s+u-c));
                t=len(S|U)+3;m=t+4;y=t-1;Q=qvalues(m,6)
                D2=4*(t-5)*(Q[3]-2*Q[4]+Q[5])+8*(Q[3]-Q[4])
                A2=2*(t-4)*(Q[3]-Q[4])+2*Q[3]
                actual=sum(mandatory(m-1,y,z,(p,r)) for z in range(t-1)
                    for p in combinations(S,2) for r in combinations(U,2))
                expected=comb(s,2)*comb(u,2)*D2-(D2-A2)*c*(s-1)*(u-1)+(D2-2*A2)*comb(c,2)
                assert actual==expected,(s,u,c)
                assert D2-2*A2==-4*((t-4)*Q[4]-(t-5)*Q[5])<0
                tests+=1
            forced.cache_clear();words.cache_clear()
    print('exact two-small collision comparisons:',tests)


def test_mixed():
    tests=0
    for h in (2,3,4):
        for s in (2,3,4):
            for m in (120,240):
                U=set(range(s+1));t0=m//(2*s)
                if t0<=s+h+2:continue
                A=[];B=[]
                for k in range(h+1):
                    S=[set(range(s+(i<k))) for i in range(h)]
                    a,b=mixed_components(m,S,U);A.append(a);B.append(b)
                a1=A[1]-A[0];a2=A[2]-2*A[1]+A[0];b2=B[2]-2*B[1]+B[0]
                C=[(t0-k-1)*A[k]+B[k] for k in range(h+1)]
                for k in range(h-1):
                    assert A[k+2]-2*A[k+1]+A[k]==a2
                    assert B[k+2]-2*B[k+1]+B[k]==b2
                    assert C[k+2]-2*C[k+1]+C[k]==(t0-3*k-3)*a2-2*a1+b2<0,(h,s,m,k)
                    tests+=1
                forced.cache_clear();words.cache_clear()
    print('exact mixed-block second differences:',tests)


def test_convexity():
    tests=0;instances=0
    for h in range(1,7):
        for m in (1000,3000,10000,30000):
            J=round(m**0.72)
            if J+h*(h+1)>=m:continue
            lo=(m+3*J-1)//(3*J);hi=2*m//(3*J)
            if hi-lo<3:continue
            Q=qvalues(m,2*h+2)
            V=[polynomial(h,J,s,Q) for s in range(lo,hi+1)]
            D=[b-a for a,b in zip(V,V[1:])]
            assert all(b>a for a,b in zip(D,D[1:])),(h,m,lo,hi)
            if hi-lo>=6:assert D[0]<0<D[-1],(h,m,lo,hi)
            tests+=len(D)-1;instances+=1
    print('strict exact integer convexity checks:',tests,'across',instances,'instances')


if __name__=='__main__':
    test_polynomial();test_pairs();test_mixed();test_convexity()
