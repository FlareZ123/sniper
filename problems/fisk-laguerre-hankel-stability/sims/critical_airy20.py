#!/usr/bin/env python3
"""Exact dyadic interval certificate for limiting turning-scale curvature.
No floating point in the proof. Integer endpoints in units 2**(-BITS).
"""
from math import isqrt
import sys
BITS=4096
S=1<<BITS

def setbits(n):
    global BITS,S
    BITS=n; S=1<<n

def rat(a,b=1):
    assert b>0
    return a*S//b,-((-a*S)//b)
ZERO=(0,0)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def times(a,m,n=1):
    assert n>0
    if m<0:return times(neg(a),-m,n)
    return a[0]*m//n,-((-a[1]*m)//n)
def rawprod(a,b):
    if a[0]>=0:
        if b[0]>=0:return a[0]*b[0],a[1]*b[1]
        if b[1]<=0:return a[1]*b[0],a[0]*b[1]
        return a[1]*b[0],a[1]*b[1]
    if a[1]<=0:return neg(rawprod(neg(a),b))
    if b[0]>=0:return a[0]*b[1],a[1]*b[1]
    if b[1]<=0:return a[1]*b[0],a[0]*b[0]
    return min(a[0]*b[1],a[1]*b[0]),max(a[0]*b[0],a[1]*b[1])
def mul(a,b):
    l,h=rawprod(a,b);return l>>BITS,-((-h)>>BITS)
def div(a,b):
    assert b[0]>0
    if a[0]>=0:return a[0]*S//b[1],-((-a[1]*S)//b[0])
    if a[1]<=0:return neg(div(neg(a),b))
    return a[0]*S//b[0],-((-a[1]*S)//b[0])
def absup(a):return max(-a[0],a[1])
def widen(a,e):return a[0]-e,a[1]+e

def initial():
    # I_k = int_0^infty v^(2k) exp(-v^6/3) dv.
    # Truncate at 4; integrated even/odd Taylor sums bracket the truncated integral.
    # For v>=4, v^6/3 >= 4096/3+2048*(v-4), v^(2k)<=4^(2k)*exp(k*(v-4)/2).
    # Tail < 2^-1900 for k<=2 (log 2 < 7/10, 4^4/(2048-1)<1).
    out=[]; M=10000
    for k in range(3):
        term=rat(4**(2*k+1),2*k+1); total=term
        for j in range(M):
            term=times(term,4096*(2*k+6*j+1),3*(j+1)*(2*k+6*j+7))
            total=add(total,term) if (j+1)%2==0 else sub(total,term)
        nxt=times(term,4096*(2*k+6*M+1),3*(M+1)*(2*k+6*M+7))
        out.append((total[0]-nxt[1],total[1]+(S>>1900)))
        assert out[-1][0]>0 and out[-1][1]-out[-1][0]<S>>1800
    # P'(0)=1/sqrt(3), by elementary gamma integral. Normalize I ratios.
    b=isqrt((S*S)//3); q=(b,b+1)
    v=[mul(div(out[0],out[1]),q),q,mul(div(out[2],out[1]),q)]
    old=BITS;setbits(1024);sh=old-BITS
    return [(lo>>sh,-((-hi)>>sh)) for lo,hi in v]

R=64; MAX=2400

def global_series(v):
    # d_n=R^n P^(n)(0)/n!, via P'''=xP'+P/2.
    d=[v[0],times(v[1],R),times(v[2],R*R,2)]
    for n in range(MAX-2):d.append(times(d[n],R**3*(2*n+1),2*(n+1)*(n+2)*(n+3)))
    assert len(d)==MAX+1
    # For derivative j<=2, coefficient a_n=d_n*(n)_j/R^j.
    # a_(n+3)/a_n=R^3*(2n+1)/(2*(n+1-j)*(n+2-j)*(n+3-j)) <=1/2 for n>=MAX-2.
    # Bound 2n+1<=3n and n-1>=.99n.
    assert 3*R**3*100**3 < 99**3*(MAX-2)**2
    for j in range(3):
        for n in range(MAX-2,MAX+1):
            a=d[n]
            for i in range(j):a=times(a,n-i,R)
            assert a[1]<S>>500
    return [[times(d[n],1 if j==0 else n if j==1 else n*(n-1),R**j) for n in range(j,MAX+1)] for j in range(3)]

def evalglobal(ds,xn,xd):
    # Horner in x/R; absolute omitted tail <3*2^-500 by residue-class ratios.
    assert abs(xn)<=42*xd
    res=[]
    for d in ds:
        val=ZERO
        for a in reversed(d):val=add(times(val,xn,xd*R),a)
        val=widen(val,S>>498)
        assert val[0]>0
        res.append(val)
    return res

ORDER=40

def padd(a,b):return [add(x,y) for x,y in zip(a,b)]
def psub(a,b):return [sub(x,y) for x,y in zip(a,b)]
def pscale(a,m,n=1):return [times(x,m,n) for x in a]
def pconstmul(a,c):return [mul(x,c) for x in a]
def pmul(a,b,n):
    out=[]
    for k in range(n):
        lo=hi=0
        for i in range(max(0,k+1-len(b)),min(k+1,len(a))):
            l,h=rawprod(a[i],b[k-i]);lo+=l;hi+=h
        out.append((lo>>BITS,-((-hi)>>BITS)))
    return out

def px(a,xn,xd):return [add(times(z,xn,xd),a[i-1] if i else ZERO) for i,z in enumerate(a)]

def local_h(ds,xn,xd):
    p,q,r=evalglobal(ds,xn,xd)
    q=div(q,p);r=div(r,p);inv=div(rat(1),p);c2=mul(inv,inv)
    # p(t)=P(x0+t)/P(x0), analytic. Need G through order ORDER+2.
    n=ORDER+3;a=[rat(1),q,times(r,1,2)]
    for k in range(n-1):
        z=add(times(a[k+1],xn*(k+1),xd),times(a[k],2*k+1,2))
        a.append(times(z,1,(k+1)*(k+2)*(k+3)))
    assert len(a)==n+2
    p=a[:n];q=[times(a[k+1],k+1) for k in range(n)];r=[times(a[k+2],(k+1)*(k+2)) for k in range(n)]
    C=psub(r,px(p,xn,xd));D=pmul(C,C,n);D[0]=add(D[0],times(c2,xn,xd));D[1]=add(D[1],c2)
    G=pmul(padd(r,C),D,n)
    G=padd(G,pmul(pmul(q,C,n),p,n));G=padd(G,pscale(pmul(pmul(p,p,n),p,n),1,4));G=psub(G,pscale(pconstmul(q,c2),2))
    G1=[times(G[k+1],k+1) for k in range(n-1)];G2=[times(G[k+2],(k+1)*(k+2)) for k in range(n-2)]
    H=psub(pmul(G,G2,ORDER+1),pmul(G1,G1,ORDER+1))
    return G[0],H

def check():
    ds=global_series(initial())
    p,q,r=evalglobal(ds,42,1);pmin=evalglobal(ds,-40,1)[0]
    assert q[1]<7*p[0] and r[1]<50*p[0] and 50*pmin[0]**2>S*S
    # Positive moment ratios P'/P, P''/P increase by covariance.
    # For |t|<=2 and x0 in [-40,40], |P^(j)(x0+t)|/P(x0)<(1,7,50)*2^21,
    # since exp(14)<2^21. Also 1/P(x0)^2<50.
    # |C|<2^28, |D|<2^57, |p''+C|<2^29, |G|<2^88.
    # Cauchy on radius 1 at each |t|<=1: |G'|<=2^88, |G''|<=2^89, |H|<2^178.
    # Tail on radius <=1/64: 2^178*(1/64)^41/(1-1/64)<2^-67.
    tail=S>>67;assert ORDER==40
    count=0;deep=0;minrel=None
    def box(xn,xd,depth):
        nonlocal count,deep,minrel
        G,H=local_h(ds,xn,xd)
        loss=0
        for k in range(ORDER,0,-1):loss=(loss+absup(H[k])+xd-1)//xd
        margin=H[0][0]-loss-tail
        if margin>0 and G[0]>0:
            count+=1;deep=max(deep,depth)
            assert H[0][1]>0
            m=(margin<<32)//H[0][1]
            minrel=m if minrel is None else min(minrel,m)
            return
        assert depth<8,(xn,xd,G,H[0],margin)
        box(2*xn-1,2*xd,depth+1);box(2*xn+1,2*xd,depth+1)
    start,end=map(int,sys.argv[1:]) if len(sys.argv)==3 else (-1280,1280)
    assert -1280<=start<end<=1280
    for i in range(start,end):
        box(2*i+1,64,0)
        if i%128==127:print('through',i,'boxes',count,'maxdepth',deep,flush=True)
    print('PASS exact dyadic critical curvature, range',start,end,'boxes',count,'maxdepth',deep,'minrelative margin over 2^32',minrel)

if __name__=='__main__':check()
