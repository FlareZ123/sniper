#!/usr/bin/env python3
"""Exact Gaussian edge recurrence (A29) with faster polynomial products.

Exponents are triples (q,v,a). Signed Kronecker substitution uses a
proved coefficient bound and balanced-base decoding; all arithmetic is exact.
"""
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction
from math import comb

class P(dict):
    @staticmethod
    def c(n):return P({(0,0,0):n}) if n else P()
    @staticmethod
    def lift(x):return P.c(x) if isinstance(x,int) else x
    def __add__(a,b):
        b=P.lift(b); d=defaultdict(int,a)
        for k,v in b.items():d[k]+=v
        return P({k:v for k,v in d.items() if v})
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-P.lift(b)
    def __rsub__(a,b):return P.lift(b)+-a
    def deg(a,i):return max((k[i] for k in a),default=0)
    def __mul__(a,b):
        b=P.lift(b)
        if not a or not b:return P()
        if len(a)*len(b)<1200:
            d=defaultdict(int)
            for (i,j,k),x in a.items():
                for (u,v,w),y in b.items():d[(i+u,j+v,k+w)]+=x*y
            return P({k:v for k,v in d.items() if v})
        dv=a.deg(1)+b.deg(1)+1; da=a.deg(2)+b.deg(2)+1
        bound=min(len(a),len(b))*max(map(abs,a.values()))*max(map(abs,b.values()))
        width=(bound.bit_length()+8)//8
        base=1<<(8*width); assert base>2*bound
        def pack(p):
            size=((p.deg(0)*dv+p.deg(1))*da+p.deg(2)+1)*width
            pos=bytearray(size); neg=bytearray(size)
            for (i,j,k),c in p.items():
                s=((i*dv+j)*da+k)*width
                (pos if c>0 else neg)[s:s+width]=abs(c).to_bytes(width,'little')
            return int.from_bytes(pos,'little')-int.from_bytes(neg,'little')
        z=pack(a)*pack(b)
        size=((a.deg(0)+b.deg(0)+1)*dv*da+1)*width
        raw=z.to_bytes(size,'little',signed=True)
        out={}; carry=0
        for i in range(0,size,width):
            digit=int.from_bytes(raw[i:i+width],'little')+carry
            if digit>=base//2:digit-=base;carry=1
            else:carry=0
            if digit:
                assert abs(digit)<=bound
                e=i//width; q,r=divmod(e,dv*da);v,a0=divmod(r,da)
                out[q,v,a0]=digit
        assert carry==int(z<0)
        return P(out)
    __rmul__=__mul__
    def __pow__(a,n):
        assert n>=0
        z=P.c(1)
        while n:
            if n&1:z=z*a
            n//=2
            if n:a=a*a
        return z
    def diff(a,i):
        d={}
        for k,c in a.items():
            if k[i]:
                j=list(k);j[i]-=1;d[tuple(j)]=c*k[i]
        return P(d)
    def coef(a,i,n):
        d={}
        for k,c in a.items():
            if k[i]==n:
                j=list(k);j[i]=0;d[tuple(j)]=c
        return P(d)
q=P({(1,0,0):1});v=P({(0,1,0):1});a=P({(0,0,1):1});g=1+q*v
@lru_cache(None)
def br(j):return sum(q**i for i in range(j)) if j else P.c(0)
@lru_cache(None)
def fac(j):return fac(j-1)*br(j) if j else P.c(1)

def divide(p,d):
    """Exact polynomial division by a nonzero polynomial in q alone."""
    p=P(p);out=P();lead=max(d);c=d[lead];assert lead[1:]==(0,0)
    while p:
        k=max(p);z=p[k];assert k[0]>=lead[0] and z%c==0,(k,lead,z,c)
        mon=P({(k[0]-lead[0],k[1],k[2]):z//c});out=out+mon;p=p-mon*d
    return out
@lru_cache(None)
def L(j):return q**max(0,(j-1)*(j-2)//2)*fac(j) if j else P.c(1)
@lru_cache(None)
def F(j):
    if j==0:return P.c(1)
    if j==1:return a
    return a*q**(j-1)*F(j-1)+(a+1)*q**(j-2)*(q**(j-1)-1)*F(j-2)
@lru_cache(None)
def Gnum(j):
    if j==0:return P.c(1)
    if j==1:return g
    return Gnum(j-1)*(v-br(j-2))
@lru_cache(None)
def m(j):
    z=P()
    for h in range(j//2+1):
        t=j-2*h;n=t+h
        den=q**max(0,(n-1)*(n-2)//2)*fac(t)*fac(h)
        z=z+F(t)*Gnum(n)*divide(L(j),den)
    return z
@lru_cache(None)
def H(j):
    if j==0:return P.c(1)
    return sum((1 if i%2 else -1)*m(i)*H(j-i)*divide(L(j),L(i)*L(j-i)) for i in range(1,j+1))

def vbase(p):
    z=[P.c(1)]
    for i in range(p.deg(1)):z.append(z[-1]*(q*q+q+1))
    out=defaultdict(int)
    for (i,j,k),c in p.items():
        for l in range(j+1):
            cc=c*comb(j,l)
            for (e,_,__),b in z[j-l].items():out[(i+e,l,k)]+=cc*b
    return P({k:c for k,c in out.items() if c})
def shift(p,index,lo):
    lo=Fraction(lo);b,d=lo.numerator,lo.denominator;n=p.deg(index);out=defaultdict(int)
    powers=[[comb(i,j)*b**(i-j)*d**(n-i) for j in range(i+1)] for i in range(n+1)]
    for k,c in p.items():
        i=k[index];k=list(k)
        for j,f in enumerate(powers[i]):
            k[index]=j;out[tuple(k)]+=c*f
    return P({k:c for k,c in out.items() if c})
def eval_const(p,index,r):
    r=Fraction(r);b,d=r.numerator,r.denominator;n=p.deg(index);out=defaultdict(int)
    powr=[b**i*d**(n-i) for i in range(n+1)]
    for k,c in p.items():
        i=k[index];k=list(k);k[index]=0;out[tuple(k)]+=c*powr[i]
    return P({k:c for k,c in out.items() if c})
def positive(p):return p and min(p.values())>0 and p.get((0,0,0),0)>0
@lru_cache(None)
def derivs(R):
    h=H(R);C=h.coef(2,R)
    Nq=h.diff(0)*C-h*C.diff(0);Nv=h.diff(1)*C-h*C.diff(1)
    return [vbase(Nq),vbase(q*q*(q+1)*Nq+2*v*v*Nv),vbase(a*h.diff(2)-R*h)]
