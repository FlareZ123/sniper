#!/usr/bin/env python3
"""Global principal-zero strict unimodality via derivative interval/ Bernstein covers.
Independent of sampled root estimates; all reported signs enclose full cells.
Requires the two other Agent11 certificate files in the same directory.
"""
from fractions import Fraction as Q
from math import comb,lcm
from functools import lru_cache
from upper_validity_certificate import (outward, floorq, ceilq, S,D,PI2,upper_x)
from threshold_tangent_certificate import (trans,coeff,DN,UP,A,B,X,XL,XR,bound,enclosed)
N=40

@lru_cache(None)
def trigamma(y):
    # psi'(y)=sum_{j>=0}(y+j)^-2; integral bounds on decreasing tail.
    # 8 terms suffice (no transcendental oracle needed).
    m=8
    p=sum(1/(y+j)**2 for j in range(m))
    return p+1/(y+m), p+1/(y+m)+1/(y+m)**2

@lru_cache(None)
def ci(a,b,k,kind):
    if k==0:return (D,D) if kind=='' else (0,0)
    l,h=coeff(a,b,k)
    if kind=='a':
        l*=k*trans('psi',a*k+2,DN);h*=k*trans('psi',b*k+2,UP)
    elif kind=='x':l*=k;h*=k
    elif kind=='aa':
        p=trans('psi',a*k+2,DN);q=trans('psi',b*k+2,UP)
        z=trigamma(b*k+2)[0];w=trigamma(a*k+2)[1]
        v,u=p*p-w,q*q-z
        assert 0<v<=u
        l*=k*k*v;h*=k*k*u
    l,h=int(floorq(l,D)*D),int(ceilq(h,D)*D)
    if k%2!=(1 if kind=='a' else 0):l,h=-h,-l
    return l,h

def tail(a,b,y,kind):
    # |k^2(psi^2-psi')|<=17k^4, psi'<=1, y>=1. Common envelope
    # also covers other derivatives. Ratio decreasing in k.
    k=N+1
    assert Q(k+1,k)**4*y/(a*k+2)<Q(1,4)
    return Q(68,3)*k**4*y**k*coeff(a,b,k)[1]

@lru_cache(None)
def bernstein_matrix(x,y):
    # Positive exact transformation from monomial to degree-N Bernstein basis.
    mat=[]
    for i in range(N+1):
        row=[]
        for k in range(N+1):
            v=sum(Q(comb(k,j)*comb(i,j),comb(N,j))*x**(k-j)*(y-x)**j for j in range(min(i,k)+1))
            assert v>=0
            row.append(v)
        mat.append(row)
    M=lcm(*(v.denominator for row in mat for v in row))
    return M,[[int(v*M) for v in row] for row in mat]

def bernbound(a,b,x,y,kind):
    assert Q(1599,1000)<=a<=b<=2 and 1<x<=y<15
    cs=[ci(a,b,k,kind) for k in range(N+1)]
    if kind=='x':cs=cs[1:]+[(0,0)]
    M,mat=bernstein_matrix(x,y)
    lows=[v[0] for v in cs];highs=[v[1] for v in cs]
    lo=min(sum(u*v for u,v in zip(row,lows)) for row in mat)
    hi=max(sum(u*v for u,v in zip(row,highs)) for row in mat)
    e=tail(a,b,y,kind)
    return Q(lo,M*D)-e,Q(hi,M*D)+e

def pbound(a,b,x,y,kind):
    # Fixed-point interval Horner: works also for degenerate point intervals.
    assert Q(1599,1000)<=a<=b<=2 and 1<x<=y<15
    x,y=outward(x,y); xl,xh=int(x*S),int(y*S)
    cs=[ci(a,b,k,kind) for k in range(N+1)]
    if kind=='x':cs=cs[1:]
    lo=hi=0
    for l,h in reversed(cs):
        lo,hi=lo*(xl if lo>=0 else xh)//S,-((-hi*(xh if hi>=0 else xl))//S)
        lo+=l;hi+=h
    e=tail(a,b,y,kind)
    return outward(Q(lo,D)-e,Q(hi,D)+e)

def cover(a,b,mode,x,y=None):
    stack=[(a,b,0)];n=depth=0
    if y is None:y=x
    while stack:
        l,h,d=stack.pop()
        if mode=='fa-':ok=bernbound(l,h,x,y,'a')[1]<0
        elif mode=='fa+':ok=bernbound(l,h,x,y,'a')[0]>0
        elif mode=='faa+':ok=bernbound(l,h,x,y,'aa')[0]>0
        elif mode=='F-':ok=pbound(l,h,x,y,'')[1]<0
        elif mode=='Fa-point-':ok=pbound(l,h,x,y,'a')[1]<0
        elif mode=='lower':
            f=pbound(l,h,x,y,'');fx=pbound(l,h,x,y,'x')
            ok=f[0]>0 and fx[1]<0 and 3*f[1]+l*x*fx[1]<0
        else:raise ValueError(mode)
        if ok:n+=1;depth=max(d,depth)
        else:
            assert d<20,(mode,l,h,d)
            m=(l+h)/2;stack.extend([(m,h,d+1),(l,m,d+1)])
    print(mode,a,b,'x',x,y,'cells',n,'depth',depth,flush=True)

def main():
    # Threshold rectangle: first root remains in it through B, since F>0
    # at both edges, F(a,x_c)<0 above a_c, and first lobe convex.
    for x in (XL,XR):assert bound(A,B,x,x,'')[0]>0
    # From B to 1.72, F(a,X)<0 by F_a<0 at X and F(B,X)<0.
    cover(B,Q('1.72'),'Fa-point-',X)
    # Already proved in upper_validity_certificate.py on [1.599,1.8].
    cover(Q('1.8'),Q(2),'lower',Q('9.4'))
    # Principal root <9.5 throughout the middle and early rising region.
    cover(Q('1.82'),Q('1.87'),'F-',Q('9.5'))
    # Derivative signs on all possible root locations.
    cover(Q('1.599'),Q('1.82'),'fa-',Q('9.4'),Q('14.01'))
    cover(Q('1.82'),Q('1.85'),'faa+',Q('9.4'),Q('9.5'))
    cover(Q('1.85'),Q('1.87'),'fa+',Q('9.4'),Q('9.5'))
    cover(Q('1.87'),Q(2),'fa+',Q('9.4'),Q('9.87'))
    # Strict bracket of the unique minimum parameter; rational witnesses only.
    a,b=Q('1.8326500317132103'),Q('1.8326500317132104')
    x,y=Q('9.4343979019598266936345847401'),Q('9.4343979019598266936345847402')
    for p,sgn in [(a,-1),(b,1)]:
        f=pbound(p,p,x,x,'');fx=pbound(p,p,x,x,'x')
        assert f[0]>0 and fx[1]<0 and 3*f[1]+p*x*fx[1]<0
        assert pbound(p,p,y,y,'')[1]<0
        fa=pbound(p,p,x,y,'a')
        assert fa[1]<0 if sgn<0 else fa[0]>0
    x,y=Q('9.4343979019598'),Q('9.4343979019599')
    f=pbound(a,b,x,x,'');fx=pbound(a,b,x,x,'x')
    assert f[0]>0 and fx[1]<0 and 3*f[1]+a*x*fx[1]<0
    assert pbound(a,b,y,y,'')[1]<0
    print('minimum parameter: 1.8326500317132103 < a_m < 1.8326500317132104')
    print('minimum magnitude: 9.4343979019598 < r(a_m) < 9.4343979019599')
    print('PASS: strict unimodality of principal-zero magnitude')
if __name__=='__main__':main()
