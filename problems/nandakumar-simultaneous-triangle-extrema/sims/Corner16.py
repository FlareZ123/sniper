#!/usr/bin/env python3
"""Exact interval certificate for the finite part of the 2m-2 corner theorem.
Only root bracket proposals use floating point; all accepted inequalities
use integer outward intervals. No numerical optimization is assumed.
"""
from math import asin, pi, sqrt, isqrt
from collections import Counter
from itertools import combinations
import sys
S = 10**18
class I:
    __slots__=('l','h')
    def __init__(self,l,h=None): self.l=l; self.h=l if h is None else h
    def __add__(a,b):
        b=iv(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(p)//S,-((-max(p))//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b)
        if b.h<0:return (-a)/(-b)
        assert b.l>0,(a,b)
        p=((a.l*S,b.l),(a.l*S,b.h),(a.h*S,b.l),(a.h*S,b.h))
        return I(min(x//y for x,y in p),max(-((-x)//y) for x,y in p))
    def __rtruediv__(a,b):return iv(b)/a
    def sq(a):
        l=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
        h=max(a.l*a.l,a.h*a.h)
        return I(l//S,-((-h)//S))
    def sqrt(a):
        assert a.l>=0,a
        l=isqrt(a.l*S);h=isqrt(a.h*S)
        return I(l,h+(h*h<a.h*S))
    def mag(a):return max(abs(a.l),abs(a.h))
    def __repr__(a):return f'[{a.l/S:.14g},{a.h/S:.14g}]'
def iv(x):return x if isinstance(x,I) else I(x*S)
def rat(p,q=1):return I(p*S//q,-((-p*S)//q))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def scale(s,a):return (s*a[0],s*a[1])
def cmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def norm(a):return (a[0].sq()+a[1].sq()).sqrt()
def dist(a,b):return norm(sub(a,b))
def cpow(a,n):
    r=(iv(1),iv(0))
    while n:
        if n&1:r=cmul(r,a)
        a=cmul(a,a);n//=2
    return r
Z=(rat(-1,2),iv(3).sqrt()/2)
Zbar=(Z[0],-Z[1])
def rz(s):return Z if s==1 else Zbar

def pattern(m):
    den,lo,hi=(91,61,118) if m==4 else (241,193,286)
    assert lo*lo+lo*hi+hi*hi==3*den*den
    if m%2==0:
        s=[1 if j%2==0 or j==1 else -1 for j in range(m)]
        a=[den]*m;b=[den]*m
        a[0],b[0]=lo,hi;a[2],b[2]=hi,lo
    else:
        s=[-1 if j%2==0 else 1 for j in range(m)]
        a=[den]*m;b=[den]*m
        a[m-1],b[m-1]=lo,hi;a[0],b[0]=hi,lo
    assert sum(s)%3==2
    return [(s[j],a[j],b[j],den) for j in range(m)]

def tau_float(t,prod):
    x=t
    for _ in range(10):x-=(3*x*x+prod*x*x*x-3*t*t)/(6*x+3*prod*x*x)
    return x

def shape(t,typ):
    s,a,b,den=typ
    a,b=rat(a,den),rat(b,den)
    v=[s*(a+b),-s*a,-s*b]
    prod=v[0]*v[1]*v[2]
    # The unique positive branch lies in (0,0.2); exact endpoint residuals
    # certify the enclosure. Floating values propose endpoints only.
    pl=(prod.l+prod.h)/(2*S)
    L=int(tau_float(t.l/S,pl)*S)-100000
    H=int(tau_float(t.h/S,pl)*S)+100000
    def poly(z):return 3*z.sq()+prod*z.sq()*z
    while (poly(I(L))-3*I(t.l).sq()).h>=0:L-=max(100000,(H-L)//2)
    while (poly(I(H))-3*I(t.h).sq()).l<=0:H+=max(100000,(H-L)//2)
    assert 0<L<H<S//5
    tau=I(L,H)
    return [2+tau*w for w in v]

def common(t):
    A=(3*(1-3*t.sq())).sqrt()
    R=(8-6*t.sq())/(4*A)
    return A,R

def prototype(t,typ,A,R,geometry=True):
    s=typ[0];d,l1,l2=shape(t,typ)
    B=d/(2*R)
    c=1-2*B.sq(); sn=2*B*(1-B.sq()).sqrt()
    w=(c,s*sn)
    q=cmul(w,rz(-s))
    if not geometry:return q
    E=(R,iv(0));F=scale(R,w)
    e=scale(1/d,sub(F,E));n=(-s*e[1],s*e[0])
    M=scale(rat(1,2),add(E,F))
    x=(l1.sq()-l2.sq())/(2*d);h=2*A/d
    C=add(add(M,scale(x,e)),scale(h,n))
    p=cmul(C,rz(s));pn=norm(p)
    assert q[0].l>0 and q[1].l>0,(typ,t,q)
    assert p[0].l>0 and (p[1]-t*pn/2).l>0,(typ,t,p)
    assert (cross(p,q)-t*pn/2).l>0,(typ,t,p,q)
    return w,C,q

def closure(t,counts):
    A,R=common(t);Q=(iv(1),iv(0))
    for typ,n in counts.items():Q=cmul(Q,cpow(prototype(t,typ,A,R,False),n))
    return cmul(Q,Zbar)

def bracket(m,counts):
    # Propose a root using elementary floating point. Its existence is then
    # established by exact signs, continuity, and a branch bound in the proof.
    def f(t):
        A=sqrt(3*(1-3*t*t));R=(8-6*t*t)/(4*A);v=0
        for (s,a,b,d),n in counts.items():
            a,b=a/d,b/d;prod=s*(a+b)*a*b
            tau=tau_float(t,prod);base=2+s*(a+b)*tau
            v+=n*s*(2*asin(base/(2*R))-2*pi/3)
        return v-2*pi/3
    l,h=1e-8,min(.15,2/(3*m))
    assert f(l)<0 and f(h)>0,(m,l,h,f(l),f(h))
    for _ in range(54):
        mid=(l+h)/2
        if f(mid)<0:l=mid
        else:h=mid
    ctr=int((l+h)/2*S)
    rad=2000000 # 2e-12; interval evaluation verifies both signs
    L,H=ctr-rad,ctr+rad
    assert 0<L<H<=15*S//100 and 3*m*H<2*S
    l=closure(I(L),counts);h=closure(I(H),counts)
    assert l[1].h<0<h[1].l,(m,l,h)
    assert closure(I(L,H),counts)[0].l>0,m
    return I(L,H)

def word_positions(word,protos,R):
    W=(iv(1),iv(0));c=0;pts=[];colors=[]
    for typ in word:
        w,C,_=protos[typ]
        pts += [scale(R,W),cmul(W,C)]
        colors += [c,(c-typ[0])%3]
        c=(c+typ[0])%3;W=cmul(W,w)
    return pts,colors

def check(m):
    pat=pattern(m);counts=Counter(pat);t=bracket(m,counts);A,R=common(t)
    proto={typ:prototype(t,typ,A,R) for typ in counts}
    seen=set();na=nl=0; amin=10**30;lmin=10**30;turnmin=10**30
    selected={frozenset((2*i,(2*i+1)%(2*m),(2*i+2)%(2*m))) for i in range(m)}
    for j in range(2*m):
        k,odd=divmod(j,2)
        word=tuple(pat[(k+h)%m] for h in range(12))
        key=(word,odd)
        if m>=12 and key in seen:continue
        seen.add(key)
        pts,col=word_positions(word,proto,R);pts=pts[odd:odd+21];col=col[odd:odd+21]
        nxt=[i for i in range(1,len(col)) if col[i]==col[0]]
        assert len(nxt)>=2,(m,j,col)
        b,c=nxt[:2]
        assert b%(2*m)!=0 and c%(2*m) not in (0,b%(2*m)),(m,j,b,c)
        # The next same-color lifted point is the next physical angular point.
        assert cross(pts[0],pts[b]).l>0,(m,j,b)
        turn=cross(sub(pts[b],pts[0]),sub(pts[c],pts[b])).l
        assert turn>0,(m,j,b,c,turn/S)
        turnmin=min(turnmin,turn)
        d0=[None]*len(pts);v0=[sub(p,pts[0]) for p in pts]
        for a,b in combinations(range(1,len(pts)),2):
            if len({col[0],col[a],col[b]})!=3:continue
            ids=frozenset((j%(2*m),(j+a)%(2*m),(j+b)%(2*m)))
            if len(ids)<3 or ids in selected:continue
            area=cross(v0[a],v0[b]).mag()
            ag=2*A.l-area
            assert ag>0,(m,j,a,b,'area',ag/S)
            if d0[a] is None:d0[a]=norm(v0[a])
            if d0[b] is None:d0[b]=norm(v0[b])
            p=(d0[a]+d0[b]+dist(pts[a],pts[b])).h
            lg=6*S-p
            assert lg>0,(m,j,a,b,'perimeter',lg/S)
            na+=1;nl+=1;amin=min(amin,ag);lmin=min(lmin,lg)
    return na,nl,t,amin/S,lmin/S,turnmin/S

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 4
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 629
    total=0
    for m in range(lo,hi+1):
        na,nl,t,ag,lg,turn=check(m);total+=na
        if m<16 or m%25==0 or m==hi:print(m,na,t,'margins',ag,lg,turn,flush=True)
    print('PASS orders',lo,hi,'exact rainbow local area/perimeter checks',total,'each',flush=True)
