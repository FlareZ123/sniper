#!/usr/bin/env python3
"""Exact regression of the reciprocal product and fixed operator identities."""
from math import comb
from fractions import Fraction


def T(f,c):
    g=[0]*(len(f)+1)
    for r,a in enumerate(f):
        g[r]+=(r+1)*a
        g[r+1]+=(r+c)*a
    return g


def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]


def mul(a,b):
    g=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): g[i+j]+=x*y
    return g


def deriv(f):
    return [(r+1)*f[r+1] for r in range(len(f)-1)]


def L(f): return deriv(mul(f,[0,1,-1]))
def M(f): return deriv(mul(f,[0,1,-2,1]))


def product(k,imax,rmax):
    p={(0,0):1}
    for ell in range(1,k+1):
        nxt={}
        for (i,r),v in p.items():
            for a,b,w in [(0,0,ell*ell),(1,0,ell),(0,1,1)]:
                if i+a<=imax and r+b<=rmax:
                    j=(i+a,r+b); nxt[j]=nxt.get(j,0)+w*v
        p=nxt
    return p


def run(K=12,R=6):
    H=[[1,2],[1]]
    V=[[1,-2],[1]]
    nrec=nprod=0
    for k in range(1,K+1):
        denom=product(k,k,0)
        num=[product(k+r,k,R) for r in range(R+1)]
        for i,f in enumerate(H):
            shifted=[sum(f[j]*comb(j,n)*(-1)**(j-n)
                         for j in range(n,len(f))) for n in range(R+1)]
            C=denom[i,0]
            assert shifted[0]==(-1)**(2*k-i-1)*C
            for n in range(R+1):
                value=sum((-1)**r*num[r][i,r]*comb(k+n+1,n-r)
                          for r in range(n+1))
                assert value*shifted[0]==shifted[n]*C
                nprod+=1
            w=[a*(-1)**r for r,a in enumerate(f)]
            factor=[(-1)**r*comb(k-1,r) for r in range(k)]
            assert V[i]==mul(factor,w)
            nrec+=1
        if k<K:
            hnew=[];vnew=[]
            for i in range(k+2):
                a=H[i] if i<len(H) else []
                b=H[i-1] if i>0 else []
                hnew.append(T(add(T(a,k+2) if a else [],b),k+2))
                a=V[i] if i<len(V) else []
                b=V[i-1] if i>0 else []
                vnew.append(add(L(M(a)) if a else [],M(b) if b else []))
            H,V=hnew,vnew
    print(f'PASS {nprod} exact reciprocal coefficients, {nrec} fixed operator identities (k <= {K})')

if __name__=='__main__': run()
