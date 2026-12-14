#!/usr/bin/env python3
"""Exact independent verifier for the symmetric piecewise-linear row dual.
Run: python3 four_hit_dual43.py dual1440_43.json.gz
No third-party packages. Optimizer and floating point are not used in the proof.
"""
from fractions import Fraction
import gzip,json,sys

def ceildiv(a,b): return -((-a)//b)

def integer_vertices(M,K,H,k):
    for t in range(ceildiv(M,k+1),M//(k-1)+1):
        lo=max(0,M-k*t); hi=min(t,M-(k-1)*t)
        for u in range(lo,hi+1):
            yield t,u,1
    for j in range(-1,k+1):
        for i in range(j+1,k+1):
            q=i-j
            for a in range(ceildiv(M*q,k+1),M*q//(k-1)+1):
                low=max(0,M*q-k*a);high=min(a,M*q-(k-1)*a)
                ml=ceildiv(low+j*a,q);mh=(high+j*a)//q
                if j==-1:ml=max(ml,0);mh=min(mh,0)
                if i==k:ml=max(ml,M-a);mh=min(mh,M-a)
                for m in range(ml,mh+1):
                    yield a,q*m-j*a,q

def interp_num(V,x,q):
    b,r=divmod(x,q)
    return V[b]*(q-r)+(V[b+1]*r if r else 0)

def check(cert):
    M,K,H=cert['M'],cert['K'],cert['H'];W,F=cert['W'],cert['F'];L=M//(H+1);R=M//(K-1)
    assert M%2==M%(H+1)==M%(K-1)==0 and K>=3 and H>K
    assert len(W)==M//2+1 and len(F)==R-L+1
    assert all(type(v) is int for v in W+F) and min(F)>=0 and max(F)>0
    if 'T' in cert: assert list(map(Fraction,cert['T']))==list(range(L,R+1))
    max_ex=None; count=0
    for k in range(K,H+1):
        for a,b,q in integer_vertices(M,K,H,k):
            assert max(0,M*q-k*a)<=b<=min(a,M*q-(k-1)*a)
            v=sum(interp_num(W,min(b+j*a,M*q-b-j*a),q) for j in range(k))-interp_num(F,a-L*q,q)
            assert v<=0,(k,a,b,q,v)
            if max_ex is None or v*max_ex.denominator>max_ex.numerator*q:max_ex=Fraction(v,q)
            count+=1
    IW=2*(W[0]+W[-1]+2*sum(W[1:-1]));IF=F[0]+F[-1]+2*sum(F[1:-1])
    assert IF>0
    val=Fraction(IW,IF)
    print('PASS',M,count,'arrangement vertex visits; max excess',max_ex,'integral ratio',val,float(val),flush=True)
    return val

if __name__=='__main__':
    p=sys.argv[1]
    cert=json.load(gzip.open(p,'rt') if p.endswith('.gz') else open(p))
    r=check(cert)
    if cert['M']==1440 and cert['K']==4 and cert['H']==9:
        assert r==Fraction(263856975898,288000000013)
