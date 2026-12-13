#!/usr/bin/env python3
"""Exact integer polynomial-model winding for ordinary Laguerre order eight.
No floating point enters acceptance; fixed-point coefficients are rounded and
all discarded terms and residuals bounded by integer arithmetic.
"""
from fractions import Fraction as F
from math import isqrt, comb
from functools import lru_cache
import sys, time
B=320; L=24; S=1<<B
Z=(0,0)
def ceildiv(a,b):
    assert a>=0 and b>0
    return (a+b-1)//b
def rnd(a,b):
    assert b>0
    return (a+b//2)//b if a>=0 else -((-a+b//2)//b)
def addz(a,b): return (a[0]+b[0],a[1]+b[1])
def subz(a,b): return (a[0]-b[0],a[1]-b[1])
def mulz(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def absz(a): return abs(a[0])+abs(a[1])
def rotz(a,k):
    k%=4
    return a if k==0 else (-a[1],a[0]) if k==1 else (-a[0],-a[1]) if k==2 else (a[1],-a[0])
def czdiv(a,b):
    d=b[0]*b[0]+b[1]*b[1]
    return (rnd(a[0]*b[0]+a[1]*b[1],d),rnd(a[1]*b[0]-a[0]*b[1],d))
def conv(p,q):
    # Exact convolution (units S^2). Signed Kronecker packing for dense jets.
    n=len(p)+len(q)-1
    if min(len(p),len(q))<8:
        r=[0]*n; im=r.copy()
        for i,(a,b) in enumerate(p):
            if a==0 and b==0: continue
            for j,(c,d) in enumerate(q):
                if c==0 and d==0: continue
                r[i+j]+=a*c-b*d; im[i+j]+=a*d+b*c
        return list(zip(r,im))
    pa=max(abs(c) for z in p for c in z);qa=max(abs(c) for z in q for c in z)
    W=pa.bit_length()+qa.bit_length()+min(len(p),len(q)).bit_length()+3
    ar=ai=br=bi=0
    for a,b in reversed(p): ar=(ar<<W)+a; ai=(ai<<W)+b
    for a,b in reversed(q): br=(br<<W)+a; bi=(bi<<W)+b
    rr=ar*br; ii=ai*bi; x=rr-ii; y=(ar+ai)*(br+bi)-rr-ii
    base=1<<W; mask=base-1; half=base>>1; out=[]
    for _ in range(n):
        a=x&mask; b=y&mask
        if a>=half:a-=base
        if b>=half:b-=base
        out.append((a,b));x=(x-a)>>W;y=(y-b)>>W
    assert x==0 and y==0
    return out
def trim(p):
    while len(p)>1 and p[-1]==Z: p.pop()
    return p
class M:
    # P(t)=sum p_j t^j/S, |true-P|<=e/S for real |t|<=1.
    __slots__=('p','e','norm')
    def __init__(self,p,e=0):
        self.p=trim(p);self.e=e;self.norm=sum(map(absz,self.p))
        assert len(p)<=L+1 and e>=0
    def __add__(a,b):
        p=a.p.copy()+[Z]*max(0,len(b.p)-len(a.p))
        for i,z in enumerate(b.p):p[i]=addz(p[i],z)
        return M(p,a.e+b.e)
    def __neg__(a):return M([(-r,-i) for r,i in a.p],a.e)
    def __sub__(a,b):return a+-b
    def scale(a,n):return M([(r*n,i*n) for r,i in a.p],abs(n)*a.e)
    def rot(a,k):return M([rotz(z,k) for z in a.p],a.e)
    def div(a,n):
        assert n>0
        p=[(rnd(r,n),rnd(i,n)) for r,i in a.p]
        err=sum(abs(r-n*x)+abs(i-n*y) for (r,i),(x,y) in zip(a.p,p))
        return M(p,ceildiv(err+a.e,n))
    def __mul__(a,b):
        if a.norm+a.e==0 or b.norm+b.e==0:return M([Z])
        c=conv(a.p,b.p);p=[(rnd(r,S),rnd(i,S)) for r,i in c[:L+1]]
        err=sum(abs(r-S*x)+abs(i-S*y) for (r,i),(x,y) in zip(c,p))+sum(map(absz,c[L+1:]))
        return M(p,ceildiv(err+a.norm*b.e+b.norm*a.e+a.e*b.e,S))
    def real(a):return M([(r,0) for r,i in a.p],a.e)
    def axis(a,j):
        # lower bound of coordinate j, in units 1/S.
        q=[rotz(z,-j) for z in a.p]
        return q[0][0]-sum(abs(r) for r,i in q[1:])-a.e
    def errlog(a): return a.e.bit_length()-B
    def magnitude(a):return a.norm+a.e

def constant(r=0,i=0):return M([(r*S,i*S)])
def dyad(x):
    a=F(x)*S;assert a.denominator==1
    return a.numerator

def model_h(lo,hi):
    c=(lo+hi)/2;r=(hi-lo)/2
    return M([(dyad(c),0),(dyad(r),0)])

def exact_y_mul(p,Y):
    # Y is dyadic, exact given sufficient fixed point precision, else use rounded division.
    return p.scale(Y.numerator).div(Y.denominator)

@lru_cache(maxsize=16384)
def truncation(Y,maxK):
    # Exact factorial bound, choose first K with bound <= 2^(-B-8).
    # For performance, use rational numerator and denominator with integer multiplication.
    a=2*Y.numerator;b=Y.denominator;num=a;den=b
    for k in range(maxK+1):
        if (num*S*256)<=den*(8+k):return k,ceildiv(num*S,den*(8+k))
        if k==maxK:break
        num*=a;den*=b*(8+k)**2
    return maxK,ceildiv(num*S,den*(8+maxK))

def wmodel(lo,hi,Y):
    # h range chosen dyadically, physical h=1/(N+4) only.
    # K<=2N for all actual degrees and all retained c_j nonnegative on band.
    maxK=2*int(1/hi-4) if hi else 10000
    K,tail=truncation(Y,maxK)
    if maxK<1:raise ValueError('degree band too small')
    h=model_h(lo,hi);P=[Z];e=0
    for j in range(K-1,-1,-1):
        d=8+j; sign=1 if j%2 else -1; b0=4+j//2
        assert hi*b0<=1
        a=exact_y_mul(constant(1)+h.scale(sign*b0),Y).rot(1)
        # With dyadic data, numerator polynomial exact; incorporate any rounding nonetheless.
        D=P.copy();D[0]=addz(D[0],(d*S,0));D0=D[0];Q=[]
        for k in range(L+1):
            x,y=a.p[k] if k<len(a.p) else Z;x*=S;y*=S
            for l in range(1,min(k,len(D)-1)+1):
                r,i=mulz(D[l],Q[k-l]);x-=r;y-=i
            Q.append(czdiv((x,y),D0))
        trim(Q)
        R=conv(Q,D)
        for k,z in enumerate(a.p):
            if k>=len(R):R.append(Z)
            R[k]=subz(R[k],(z[0]*S,z[1]*S))
        rn=sum(map(absz,R));qn=sum(map(absz,Q))
        # Truncated true tail in quadrant I; denominator norm >= d.
        den=max(d*S,isqrt(D0[0]**2+D0[1]**2)-sum(map(absz,D[1:]))-e)
        e=ceildiv(rn+qn*e+a.e*S,den)
        P=Q
    return M(P,e+tail),K

def powers(lo,hi,Y,P):
    h=model_h(lo,hi);w,K=wmodel(lo,hi,Y)
    Bm=exact_y_mul(h,Y).rot(1);Nb=exact_y_mul(constant(1)-h.scale(4),Y).rot(1)
    G=[w];C=[]
    for j in range(P-1):
        c=constant()
        for l in range(j//2+1):c=c+(G[l]*G[j-l]).scale(1 if 2*l==j else 2)
        C.append(c)
        a=(Nb if j==0 else constant())-(constant(8+j)+Bm)*G[j]-C[j]
        if j:a=a-Bm*G[j-1]-C[j-1]
        G.append(a.div(j+1))
    return G,K

def detpoly(H,atom,P):
    # Frequency coefficients, each a polynomial model in h.
    D=[[constant(1)]+[constant() for _ in range(P)]]+[None]*15
    for mask in range(1,16):
        r=mask.bit_count()-1;s=[constant() for _ in range(P+1)]
        for j in range(4):
            if not (mask>>j)&1:continue
            v=H[r+j].copy()
            if r==3 and j==3:v[0]=v[0]+atom
            sg=-1 if (mask>>(j+1)).bit_count()%2 else 1
            u=D[mask^(1<<j)]
            for k in range(P+1):
                t=constant()
                for l in range(k+1):t=t+u[l]*v[k-l]
                s[k]=s[k]+t.scale(sg)
        D[mask]=s
    return D[15]

CABS=((0,-4,-8,-8),(-4,-4,0,8),(0,4,8,-8),(4,4,-16,8),(0,-20,24,-8),(-20,44,-32,8),(64,-76,40,-8))
def absgram(G,atom):
    H=[]
    for a in range(1,8):
        z=constant()
        for j in range(1,5):z=z+G[j-1].scale((1 if j%2 else -1)*CABS[a-1][j-1])
        H.append([z.rot(a-4).real().div(64)])
    return detpoly(H,atom,0)[0]

def moments(G,atom,P):
    H=[]
    for a in range(1,8):
        u=[]
        for d in range(P+1):
            s=constant()
            for l in range(a+1):s=s+G[8+d-a+l-1].scale(comb(a,l))
            u.append(s.rot(a-8).scale((1 if a%2 else -1)*comb(7+d,d)))
        H.append(u)
    return detpoly(H,atom,P)

def make(lo,hi,Y,P):
    G,K=powers(lo,hi,Y,8+P);atom=exact_y_mul(model_h(lo,hi),Y)
    D=moments(G,atom,P);A=absgram(G,atom)
    # exact upper bound of absolute Gram, by polynomial norm and error.
    Aup=A.magnitude()
    # Gauge polynomial (24+iY(1+delta))^14/(24+Y)^14.
    # Compute full coefficient product, preserve signs in both parameters.
    u=24*Y.denominator;v=Y.numerator;den=(u+v)**14
    ap=[]
    for j in range(15):
        c=(1,0)
        for _ in range(14-j):c=mulz(c,(u,v))
        c=rotz(c,j); c=(c[0]*v**j*comb(14,j),c[1]*v**j*comb(14,j))
        ap.append(M([(rnd(c[0]*S,den),rnd(c[1]*S,den))],ceildiv(abs(c[0]*S-den*rnd(c[0]*S,den))+abs(c[1]*S-den*rnd(c[1]*S,den)),den)))
    E=[constant() for _ in range(P+15)]
    for j,d in enumerate(D):
        for l,a in enumerate(ap):E[j+l]=E[j+l]+d*a
    return E,Aup,K,werr(G),D

def werr(G):return G[0].errlog(),G[-1].errlog()

def enclosure(E,Aup,Ylo,Yhi,Y,P):
    rho=max(1-Ylo/Y,Yhi/Y-1);assert rho>=0
    den=1-rho*F(33+P,P+2)
    if den<=0:return None
    # |delta|<=rho, normalized gauge modulus <=(1+rho)^14.
    rem=F(Aup)*comb(32+P,P+1)*rho**(P+1)/den*(1+rho)**14
    # Enclose each signed Cartesian coordinate, with h correlations retained in E_j.
    # Constant coefficient includes h-polynomial variation, remaining terms bound by sup norm.
    bound=rem
    for j in range(1,len(E)):bound+=F(E[j].magnitude())*rho**j
    best=max(range(4),key=E[0].axis)
    margin=F(E[0].axis(best))-bound
    return (best,margin) if margin>0 else None

def grid(lo,hi):
    # Partition each octave by a fixed dyadic mesh; no coverage gaps.
    out=[];a=lo
    while a<hi:
        power=F(1)
        while 2*power<=a:power*=2
        step=power/16
        nxt=min(hi,(a//step+1)*step)
        assert nxt>a
        out.append((a,nxt,0));a=nxt
    return out

def run(lo,hi,P=6,ylo=F(1),yhi=F(5625)):
    start=time.monotonic();initial=grid(ylo,yhi);todo=initial[::-1];end=ylo
    axis=first=None;turns=leaves=splits=evals=0;worst=None
    while todo:
        a,b,dep=todo.pop();Y=(a+b)/2
        if (b-a)*F(33+P) < (b+a)*(P+2):
            E,A,K,err,D=make(lo,hi,Y,P);evals+=1
            r=enclosure(E,A,a,b,Y,P)
        else:r=None
        if r is not None:
            j,m=r;assert a==end
            if axis is None:first=j
            else:
                delta=(j-axis)%4;assert delta!=2
                turns+=delta if delta<2 else -1
            axis=j;end=b;leaves+=1
            worst=m if worst is None else min(worst,m)
            if leaves%20==0:print('LEAF',leaves,'Y',float(b),'turns',turns,'K',K,'err',err,'secs',round(time.monotonic()-start,1),flush=True)
        else:
            if dep>=30:
                print('FAIL',lo,hi,'Y',float(Y),'dep',dep,'K',K,'err',err,'E0',[(x.bit_length()-B,y.bit_length()-B) for x,y in E[0].p[:3]],'E0e',E[0].errlog(),'D0e',D[0].errlog(),flush=True)
                return False
            splits+=1;todo.append((Y,b,dep+1));todo.append((a,Y,dep+1))
    assert end==yhi and leaves==splits+len(initial)
    if ylo==1 and yhi==5625:
        delta=first%4;assert delta!=2
        t=turns+(delta if delta<2 else -1)
        assert t in (-1,0,1,2),('NONZERO WINDING',t)
    print('PASS BAND',lo,hi,'Y',ylo,yhi,'P',P,'L',L,'B',B,'leaves',leaves,'evals',evals,'first',first,'last',axis,'internal_turns',turns,'margin bits',worst.numerator.bit_length()-worst.denominator.bit_length()-B,'secs',round(time.monotonic()-start,1),flush=True)
    return True

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--bits',type=int,default=B);p.add_argument('--degree',type=int,default=L);p.add_argument('--lo',default='0');p.add_argument('--hi',default='5243/1048576');p.add_argument('--point',default=None);p.add_argument('--p',type=int,default=6);p.add_argument('--ylo',default='1');p.add_argument('--yhi',default='5625');a=p.parse_args();B=a.bits;L=a.degree;S=1<<B
    lo,hi=F(a.lo),F(a.hi);assert 0<=lo<=hi<=F(5243,1048576);assert B>=128 and L>=1
    if a.point:
        t=time.monotonic();Y=F(a.point);E,A,K,err,D=make(lo,hi,Y,a.p);print('point',Y,'K',K,'w errors',err,'D0 err',D[0].errlog(),'D0 norm bits',D[0].norm.bit_length()-B,'E0 err',E[0].errlog(),'E0 axes',[round(x/S,10) for x in [E[0].axis(j) for j in range(4)]],'relative',[(x*100//max(1,E[0].norm)) for x in [E[0].axis(j) for j in range(4)]],'seconds',time.monotonic()-t)
    else:sys.exit(0 if run(lo,hi,a.p,F(a.ylo),F(a.yhi)) else 1)
