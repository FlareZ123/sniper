#!/usr/bin/env python3
"""Exact unbounded small-outer-layer ULC certificates, Agent 73."""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from math import comb, factorial
import sys


def fall(x, d):
    p = 1
    for j in range(d):
        p *= x-j
    return p


def pol(a, k, B, C):
    K = [fall(k, j) for j in range(a+1)]
    P = [fall(B, j) for j in range(a+1)]
    Q = [fall(C, j) for j in range(a+1)]
    return sum(comb(a,p)*(factorial(a)//factorial(x))*K[p]*K[x]
               *P[a-p+x]*Q[a-x]
               for p in range(a+1) for x in range(p+1))


def cases(a):
    R, x, y, z = ring('x,y,z', ZZ)
    for k in list(range(1,a))+[a+x]:
        for side in range(2):
            for D0 in list(range(1,a))+[a+y]:
                if isinstance(k,int) and isinstance(D0,int) and k+D0<2*a:
                    continue
                kk, D = k, D0
                if isinstance(k,int) and not isinstance(D0,int):
                    D = 2*a-k+y
                if not isinstance(k,int) and isinstance(D0,int):
                    kk = 2*a-D0+x
                B,C = (D,D+a+z) if side==0 else (D+a+z,D)
                yield ('unbal',side,str(kk),str(D)),kk,B,C,D
        for d in range(1-a,a):
            e = (a+d)%2
            bo,co = (a+e-d)//2, (a+e+d)//2
            mn = min(bo,co)
            for t0 in list(range(1,a))+[a+y]:
                kk,T = k,t0
                if isinstance(k,int) and isinstance(t0,int) and k+t0+mn<2*a:
                    continue
                if isinstance(k,int) and not isinstance(t0,int):
                    T = max(a,2*a-k-mn)+y
                if not isinstance(k,int) and isinstance(t0,int):
                    kk = max(a,2*a-t0-mn)+x
                yield ('bal',d,e,str(kk),str(T)),kk,T+bo,T+co,T


EXPECTED = {
    1:(3,175), 2:(15,1107), 3:(36,3353), 4:(66,7478),
    5:(106,14047), 6:(156,23624), 7:(217,36774),
    8:(289,54061), 9:(373,76050), 10:(469,103305),
}


def test(a):
    n=tot=0
    mincoef=None
    for tag,k,B,C,t in cases(a):
        q=pol(a,k,B,C)
        qm=pol(a,k-1,B+1,C+1)
        qp=pol(a,k+1,B-1,C-1)
        if tag[0]=='unbal':
            M=C if tag[1]==0 else B
            p=(k+1)*(M+1)*q*q-k*M*qm*qp
        else:
            p=(k+1)*(B+1)*(C+1)*t*q*q-k*B*C*(t+1)*qm*qp
        vals=list(p.values()) if hasattr(p,'values') else [p]
        vals=[v for v in vals if v]
        assert all(v>=0 for v in vals),(a,tag,min(vals))
        n+=1
        tot+=len(vals)
        if vals:
            mincoef=min(vals) if mincoef is None else min(mincoef,min(vals))
    if a in EXPECTED:
        assert (n,tot)==EXPECTED[a],(a,n,tot)
        assert mincoef==1,(a,mincoef)
    print(a,'cases',n,'nonzero coefficients',tot,'min',mincoef,flush=True)
    return n,tot


def obstruction():
    def C(n,k):
        return comb(n,k) if 0<=k<=n else 0
    def N(d):
        return sum(C(3,i)**2*C(3,3+d-i)**2 for i in range(4))
    assert (N(-1),N(0),N(1))==(99,164,99)
    assert 9*N(0)<16*N(1)


if __name__=='__main__':
    obstruction()
    start=int(sys.argv[1]) if len(sys.argv)>1 else 1
    stop=int(sys.argv[2]) if len(sys.argv)>2 else 10
    for a in range(start,stop+1):
        test(a)
