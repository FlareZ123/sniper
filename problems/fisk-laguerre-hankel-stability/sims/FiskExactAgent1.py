#!/usr/bin/env python3
"""Fisk finite exact-Horner and inverse-degree-band certificates.
Uses integer arithmetic only for acceptance; standalone Python 3.
Polynomial-model and frequency-winding framework adapted from A15/A41/A77.
"""
from fractions import Fraction as F
from math import comb, factorial, isqrt
from functools import lru_cache
import argparse, time, sys
B=640; S=1<<B; L=0; MORDER=8; KSIZE=4; Z=(0,0)

def cd(a,b):
    assert a>=0 and b>0
    return (a+b-1)//b

def rnd(a,b):
    assert b>0
    return (a+b//2)//b if a>=0 else -((-a+b//2)//b)

def az(a): return abs(a[0])+abs(a[1])
def add(a,b): return a[0]+b[0],a[1]+b[1]
def mul(a,b): return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def rot(a,k):
    return (a,(-a[1],a[0]),(-a[0],-a[1]),(a[1],-a[0]))[k%4]
def cdiv(a,b):
    d=b[0]*b[0]+b[1]*b[1]
    return rnd(a[0]*b[0]+a[1]*b[1],d),rnd(a[1]*b[0]-a[0]*b[1],d)
def trim(p):
    while len(p)>1 and p[-1]==Z:p.pop()
    return p

def conv(p,q):
    if len(p)==1:return [mul(p[0],x) for x in q]
    if len(q)==1:return [mul(x,q[0]) for x in p]
    if min(len(p),len(q))<7:
        out=[Z]*(len(p)+len(q)-1)
        for i,x in enumerate(p):
            if x!=Z:
                for j,y in enumerate(q):
                    if y!=Z:out[i+j]=add(out[i+j],mul(x,y))
        return out
    W=max(abs(t) for x in p for t in x).bit_length()+max(abs(t) for x in q for t in x).bit_length()+min(len(p),len(q)).bit_length()+3
    ar=ai=br=bi=0
    for a,b in reversed(p):ar=(ar<<W)+a;ai=(ai<<W)+b
    for a,b in reversed(q):br=(br<<W)+a;bi=(bi<<W)+b
    rr=ar*br;ii=ai*bi;x=rr-ii;y=(ar+ai)*(br+bi)-rr-ii
    base=1<<W;mask=base-1;half=base>>1;out=[]
    for _ in range(len(p)+len(q)-1):
        a=x&mask;b=y&mask
        if a>=half:a-=base
        if b>=half:b-=base
        out.append((a,b));x=(x-a)>>W;y=(y-b)>>W
    assert x==0 and y==0
    return out

class Model:
    __slots__=('p','e','norm')
    def __init__(self,p,e=0):
        self.p=trim(p);self.e=e;self.norm=sum(map(az,self.p))
        assert len(p)<=L+1 and e>=0
    def __add__(a,b):
        p=a.p.copy()+[Z]*max(0,len(b.p)-len(a.p))
        for i,z in enumerate(b.p):p[i]=add(p[i],z)
        return Model(p,a.e+b.e)
    def __neg__(a):return Model([(-r,-i) for r,i in a.p],a.e)
    def __sub__(a,b):return a+-b
    def scale(a,n):return Model([(r*n,i*n) for r,i in a.p],abs(n)*a.e)
    def rot(a,k):return Model([rot(z,k) for z in a.p],a.e)
    def div(a,n):
        p=[(rnd(r,n),rnd(i,n)) for r,i in a.p]
        err=sum(abs(r-n*x)+abs(i-n*y) for (r,i),(x,y) in zip(a.p,p))
        return Model(p,cd(err+a.e,n))
    def __mul__(a,b):
        if a.norm+a.e==0 or b.norm+b.e==0:return Model([Z])
        if len(a.p)==len(b.p)==1:
            r,i=mul(a.p[0],b.p[0]);x=rnd(r,S);y=rnd(i,S)
            err=abs(r-S*x)+abs(i-S*y)+a.norm*b.e+b.norm*a.e+a.e*b.e
            return Model([(x,y)],cd(err,S))
        c=conv(a.p,b.p);p=[(rnd(r,S),rnd(i,S)) for r,i in c[:L+1]]
        err=sum(abs(r-S*x)+abs(i-S*y) for (r,i),(x,y) in zip(c,p))+sum(map(az,c[L+1:]))
        return Model(p,cd(err+a.norm*b.e+b.norm*a.e+a.e*b.e,S))
    def real(a):return Model([(r,0) for r,i in a.p],a.e)
    def axis(a,j):
        q=[rot(z,-j) for z in a.p]
        return q[0][0]-sum(abs(r) for r,i in q[1:])-a.e
    def mag(a):return a.norm+a.e

def const(r=0,i=0):return Model([(r*S,i*S)])
def rational(r=F(0),i=F(0)):
    r=F(r)*S;i=F(i)*S;x=rnd(r.numerator,r.denominator);y=rnd(i.numerator,i.denominator)
    er=abs(r-x)+abs(i-y)
    return Model([(x,y)],cd(er.numerator,er.denominator))
def mulrat(a,r):r=F(r);return a.scale(r.numerator).div(r.denominator)
def hmodel(lo,hi):
    c=(lo+hi)*S/2;r=(hi-lo)*S/2
    assert c.denominator==r.denominator==1
    return Model([(c.numerator,0),(r.numerator,0)])

@lru_cache(maxsize=1024)
def coeff(m,n):
    # monic r(x)=N! L_N^(m-1)(-x)
    f=factorial(n)
    a=[]
    for j in range(n+1):
        a.append(f*comb(n+m-1,n-j));f//=j+1
    assert a[-1]==1
    return tuple(a)

def wexact(m,n,Y):
    # Homogeneous integer Horner at x=2iY/(2N+m).
    # V=d^N r(x), U=d^N x r'(x), computed without division.
    c=coeff(m,n);t=2*Y.numerator;d=(2*n+m)*Y.denominator
    V=(1,0);U=(n,0);dp=1
    for j in range(n-1,-1,-1):
        dp*=d;v=c[j]*dp
        V=(-t*V[1]+v,t*V[0]);U=(-t*U[1]+j*v,t*U[0])
    den=V[0]**2+V[1]**2;assert den>0
    a=(U[0]*V[0]+U[1]*V[1])*S;b=(U[1]*V[0]-U[0]*V[1])*S
    x=rnd(a,den);y=rnd(b,den)
    return Model([(x,y)],cd(abs(a-x*den)+abs(b-y*den),den))

@lru_cache(maxsize=4096)
def trunc(m,Y,maxK,B):
    a=2*Y.numerator;b=Y.denominator;num=a;den=b
    for k in range(maxK+1):
        if num*S*256<=den*(m+k):return k,cd(num*S,den*(m+k))
        if k==maxK:break
        num*=a;den*=b*(m+k)**2
    return maxK,cd(num*S,den*(m+maxK))

def wband(m,lo,hi,Y):
    maxK=2*int(1/hi-F(m,2));assert maxK>=1
    K,tail=trunc(m,Y,maxK,B);h=hmodel(lo,hi);P=[Z];e=0
    for j in range(K-1,-1,-1):
        d=m+j;s=1 if j%2 else -1;b0=F(m,2)+j//2
        assert hi*b0<=1
        a=mulrat(const(1)+mulrat(h,s*b0),Y).rot(1)
        D=P.copy();D[0]=add(D[0],(d*S,0));D0=D[0];Q=[]
        for k in range(L+1):
            x,y=a.p[k] if k<len(a.p) else Z;x*=S;y*=S
            for l in range(1,min(k,len(D)-1)+1):
                r,i=mul(D[l],Q[k-l]);x-=r;y-=i
            Q.append(cdiv((x,y),D0))
        trim(Q);R=conv(Q,D)
        for k,z in enumerate(a.p):
            if k>=len(R):R.append(Z)
            R[k]=(R[k][0]-z[0]*S,R[k][1]-z[1]*S)
        den=max(d*S,isqrt(D0[0]**2+D0[1]**2)-sum(map(az,D[1:]))-e)
        e=cd(sum(map(az,R))+sum(map(az,Q))*e+a.e*S,den);P=Q
    return Model(P,e+tail)

def gjets(m,Y,h,w,P):
    Bm=mulrat(h,Y).rot(1);Nb=mulrat(const(1)-mulrat(h,F(m,2)),Y).rot(1)
    G=[w];C=[]
    for j in range(P-1):
        c=const()
        for l in range(j//2+1):c=c+(G[l]*G[j-l]).scale(1 if 2*l==j else 2)
        C.append(c)
        a=(Nb if j==0 else const())-(const(m+j)+Bm)*G[j]-C[j]
        if j:a=a-Bm*G[j-1]-C[j-1]
        G.append(a.div(j+1))
    return G

def detjets(H,atom,P,k):
    D=[[const(1)]+[const() for _ in range(P)]]+[None]*((1<<k)-1)
    for mask in range(1,1<<k):
        r=mask.bit_count()-1;s=[const() for _ in range(P+1)]
        for j in range(k):
            if not (mask>>j)&1:continue
            v=H[r+j].copy()
            if atom is not None and r==j==k-1:v[0]=v[0]+atom
            sg=-1 if (mask>>(j+1)).bit_count()%2 else 1
            u=D[mask^(1<<j)]
            # skip exact zero terms
            for a,x in enumerate(u):
                if x.mag()==0:continue
                for b,y in enumerate(v[:P+1-a]):
                    if y.mag():s[a+b]=s[a+b]+(x*y).scale(sg)
        D[mask]=s
    return D[-1]

@lru_cache(maxsize=None)
def pf(q,a):
    # Re[i^(-a) sum_j pf_j u^j]/2^(2q-2) = v^a/(v^2+1)^q
    return tuple(sum((-1)**l*comb(a,l)*comb(2*q-j-l-1,q-j-l)*(1<<(j+l-1))
                     for l in range(min(a,q-j)+1)) for j in range(1,q+1))

def absgram(m,G,atom,k):
    q=(m+1)//2;H=[]
    for a in range(1,2*k):
        w=const()
        for b in ([a,a+1] if m%2 else [a]):
            z=const()
            for j,c in enumerate(pf(q,b)):z=z+G[j].scale(c*(-1 if j%2 else 1))
            w=w+z.rot(-b).real()
        H.append([w.div(1<<(2*q-2))])
    return detjets(H,atom,0,k)[0].mag()

def moments(m,G,atom,P,k):
    H=[]
    for a in range(1,2*k):
        u=[]
        for d in range(P+1):
            z=const()
            for l in range(a+1):z=z+G[m+d-a+l-1].scale(comb(a,l))
            u.append(z.rot(a-m).scale((-1 if (m-a-1)%2 else 1)*comb(m+d-1,d)))
        H.append(u)
    return detjets(H,atom,P,k)

def gauge(a,u,v,P):
    # normalized polynomial ((u+i v(1+delta))/(u+v))^a, rational u,v>0
    u=F(u);v=F(v);d=u.denominator*v.denominator
    u=int(u*d);v=int(v*d);den=(u+v)**a
    z=[(1,0)]
    for j in range(a):z.append(mul(z[-1],(u,v)))
    out=[]
    for j in range(min(a,P)+1):
        c=rot(z[a-j],j);n=v**j*comb(a,j)
        out.append(rational(F(c[0]*n,den),F(c[1]*n,den)))
    return out

def jmul(a,b,P):
    out=[const() for _ in range(min(P+1,len(a)+len(b)-1))]
    for j,x in enumerate(a):
        for l,y in enumerate(b[:len(out)-j]):out[j+l]=out[j+l]+x*y
    return out

def make(m,Y,P,n=None,band=None):
    k=m//2
    if n is not None:
        h=rational(F(2,2*n+m));w=wexact(m,n,Y)
    else:
        lo,hi=band;h=hmodel(lo,hi);w=wband(m,lo,hi,Y)
    G=gjets(m,Y,h,w,m+P)
    atom=mulrat(h,Y) if m%2==0 else None
    D=moments(m,G,atom,P,k);A=absgram(m,G,atom,k)
    a,b,s=(14,10,24) if m==8 else (18,18,35)
    # Keep full gauge polynomial: no gauge truncation loss.
    g=gauge(a,s,Y,a)
    if n is not None:
        g=jmul(g,gauge(b,1,Y*F(1,(2*n+m)**2),b),a+b)
    E=jmul(D,g,P+len(g)-1)
    return E,A,len(g)-1

def certify(m,E,A,degree,a,b,Y,P):
    rho=(b-a)/(b+a);mk=m*(m//2)
    den=1-rho*F(mk+1+P,P+2)
    if den<=0:return None
    rem=F(A)*comb(mk+P,P+1)*rho**(P+1)/den*(1+rho)**degree
    bound=rem;pow=rho
    for j in range(1,len(E)):bound+=E[j].mag()*pow;pow*=rho
    axis=max(range(4),key=E[0].axis);margin=E[0].axis(axis)-bound
    return (axis,margin) if margin>0 else None

def grid(a,b,mesh=16):
    out=[];p=F(1)
    while 2*p<=a:p*=2
    while a<b:
        while a>=2*p:p*=2
        step=p/mesh;nxt=min(b,(a//step+1)*step)
        assert nxt>a
        out.append((a,nxt,0));a=nxt
    return out

def run(m,n,band,P,ylo,yhi,mesh):
    start=time.monotonic();initial=grid(ylo,yhi,mesh);todo=initial[::-1];end=ylo
    first=axis=None;turns=leaves=splits=0;minbit=100000
    while todo:
        a,b,dep=todo.pop();Y=(a+b)/2
        E,A,d=make(m,Y,P,n,band);res=certify(m,E,A,d,a,b,Y,P)
        if res is not None:
            j,margin=res;assert a==end
            if axis is None:first=j
            else:
                dt=(j-axis)%4;assert dt!=2
                turns+=dt if dt<2 else -1
            axis=j;end=b;leaves+=1
            minbit=min(minbit,margin.numerator.bit_length()-margin.denominator.bit_length()-B)
        else:
            if dep>=24:
                raise ArithmeticError(('UNRESOLVED',m,n,band,str(Y),dep,[E[0].axis(j) for j in range(4)],E[0].e.bit_length()-B))
            splits+=1;todo.append((Y,b,dep+1));todo.append((a,Y,dep+1))
    assert end==yhi and leaves==splits+len(initial)
    # Both finite-degree gauges have positive real part at y=1 and far endpoint.
    # Band uses simpler gauge, with relative terminal lift handled in the proof.
    if n is not None and ylo==1 and yhi==((12 if m==8 else 16)*(2*n+m)**2):
        d0=first%4;d1=(-axis)%4;assert d0!=2 and d1!=2
        assert turns+(d0 if d0<2 else -1)+(d1 if d1<2 else -1)==0,('NONZERO WINDING',m,n,first,axis,turns)
    print('PASS',m,n,band,'Y',ylo,yhi,'B',B,'L',L,'P',P,'leaves',leaves,'splits',splits,'first,last,turns',first,axis,turns,'margin bits',minbit,'seconds',round(time.monotonic()-start,3),flush=True)
    return leaves

def main():
    global B,S,L
    p=argparse.ArgumentParser();p.add_argument('m',type=int,choices=[8,9]);p.add_argument('--nlo',type=int);p.add_argument('--nhi',type=int);p.add_argument('--band',nargs=2);p.add_argument('--bits',type=int,default=640);p.add_argument('--degree',type=int,default=24);p.add_argument('--p',type=int,default=6);p.add_argument('--mesh',type=int,default=16);p.add_argument('--ylo',default='1');p.add_argument('--yhi');p.add_argument('--point');a=p.parse_args();B=a.bits;S=1<<B;L=a.degree if a.band else 0
    assert B>=128 and a.p>=1 and a.mesh>=1 and a.mesh&(a.mesh-1)==0
    band=tuple(map(F,a.band)) if a.band else None
    if band:assert 0<=band[0]<=band[1]<F(1,2)
    if a.point:
        Y=F(a.point);E,A,d=make(a.m,Y,a.p,a.nlo,band);print('point',Y,'axes bits',[(x>0,abs(x).bit_length()-B) for x in [E[0].axis(j) for j in range(4)]],'error',E[0].e.bit_length()-B,'A',A.bit_length()-B,flush=True);return
    if band:run(a.m,None,band,a.p,F(a.ylo),F(a.yhi or (5625 if a.m==8 else 8100)),a.mesh)
    else:
        assert a.nlo is not None and a.nlo>=a.m//2
        nmax=a.nhi or a.nlo;assert nmax>=a.nlo
        total=0
        for n in range(a.nlo,nmax+1):total+=run(a.m,n,None,a.p,F(a.ylo),F(a.yhi or (12 if a.m==8 else 16)*(2*n+a.m)**2),a.mesh)
        print('COMPLETE',a.m,a.nlo,nmax,'leaves',total,flush=True)
if __name__=='__main__':main()
