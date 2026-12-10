#!/usr/bin/env python3
"""Exact scalar certificate for the closed-core compression theorem.
See uniform-all-k-agent27.md.  Only Python integer and Fraction arithmetic.
"""
from fractions import Fraction as F
import sys

def cert(k,L):
    d,p=k-1,k-2
    K=k**d; W=K//k; Q=W//k; T=k*K+L; t=k*k; N=T+t
    assert 3*L>K and L+t<K and (d-1)**d+t<=L
    assert (d-1)**(d-1)> (d+1)*t
    assert L<K-W
    A=k*d**(d-1); G=d**(d-2)
    s=F(W-G,K-A); sig=k*s; ell=W+s*(L-K)
    assert 0<sig<2 and ell>=0
    # M<K: c=c_r for some r>=1.  Test the upper bound on the next
    # closed endpoint from the Loomis-Whitney necessary inequality.
    assert (K-d**d)**2*k>2*K*(L+t)
    c=K; r=0; tested=0
    while r<d and k*(K-c)**2<=2*K*(L+t):
        r+=1; C=c; c=c//k*d; tested+=1
        # All n<=M in this closed block satisfy g_d(n)/n <=
        # (a*M+b)/M, by increasing endpoint density and the chord bound.
        a=F(2*d-r+1,k*d); b=F(c*(d-r),k*d)-a*c
        v=max(F(c),min(F(C),N*a/2))
        if v*v-N*a*v-N*b>0:continue
        assert F(T,c)>k+r-1+F(k+r-2,d), ('h lower',k,r)
        assert F(N,c)<k+r+1, ('h upper',k,r)
        AA=k*K-(k+r)*c
        D=F(c*r*(r+1),k*d)
        assert AA>=0
        assert D>ell+s*(t+AA), ('h=k+r',k,r)
        if r>=2:
            BB=d*K-(k+r-1)*c
            D=F(c*(d+r*r),k*d)
            assert BB>=0 and D-W>ell+s*(t+BB), ('h=k+r-1',k,r)
    assert r<d, ('r range',k)
    # Upper chord of g_d below the cube, on [2K/3,K].
    c=K; r=0
    while 3*c>2*K:
        r+=1; c=c//k*d
    assert 0<r<=d
    beta=1+F(r*c,d*(K-c))
    assert beta>sig
    B0=ell+s*t
    assert k*B0/(beta-sig)<W, ('z not near top',k)
    dm=B0/(2-sig)
    S=dm+B0+t
    Delta0=k*S/(beta-sig)
    assert Delta0<K-L-t and Delta0<W, ('initial deficit',k)
    assert dm<Q, ('maximum palette threshold',k)
    H=k*(t+S)+Delta0
    m=(L+t+Delta0+H)/k
    v0=(F(L,k+1)-S)/W; v1=m/W
    u0=1-v1-dm/W; u1=1-v0+F(t,W)
    assert 0<=u0<=u1<=1 and 0<=v0<=v1<=1, ('section interval',k)
    bonus=(min(u0*(1-u0),u1*(1-u1))+min(v0*(1-v0),v1*(1-v1)))*W/k
    q=k-3; b=k
    while b**q>Q-dm:b-=1
    assert b>=1
    upper=max(F(0),F(q*(b+1),b*b)-F(p,k))*Q+F(Q,k)
    assert bonus>S+max(upper,d*t), ('section cut',k)
    return tested,Delta0/W,(bonus-S-max(upper,d*t))/F(W,k)

def main(lo=21,hi=999):
    assert 21<=lo<=hi
    L=1+sum(j**j for j in range(1,lo))
    minmargin=F(1); maxdelta=F(0); cases=0
    for k in range(lo,hi+1):
        tested,delta,margin=cert(k,L)
        maxdelta=max(maxdelta,delta);minmargin=min(minmargin,margin);cases+=tested
        if k%25==0 or k==lo or k==hi:
            print('PASS',k,'r cases',tested,'deficit/W',float(delta),'cut margin/(W/k)',float(margin),flush=True)
        L+=k**k
    print('PASS all',hi-lo+1,'dimensions',cases,'closed-block candidates',
          'max deficit/W',float(maxdelta),'min cut margin/(W/k)',float(minmargin),flush=True)

if __name__=='__main__':
    main(*map(int,sys.argv[1:3]))
