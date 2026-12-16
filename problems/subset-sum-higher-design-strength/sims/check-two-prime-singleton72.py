#!/usr/bin/env python3
"""Exact certificate for the low-quotient cyclic two-prime singleton residual.
No floating point, external libraries, random search, or empirical cutoff.
Grid endpoints encode integers divided by S; all operations round outward.
Run without Python -O (assertions are part of the certificate).
"""
from math import isqrt, factorial, comb
from fractions import Fraction
S=10**14

class EmptyInterval(Exception):
    """The asserted solution set is empty."""

def ceildiv(a,b): return -((-a)//b)
class I:
    __slots__=('l','u')
    @classmethod
    def raw(cls,l,u):
        if l>u: raise EmptyInterval((l,u))
        x=object.__new__(cls);x.l=l;x.u=u;return x
    def __init__(self,x=0,y=None):
        if isinstance(x,I): self.l,self.u=x.l,x.u;return
        x=Fraction(x);y=x if y is None else Fraction(y)
        self.l=x.numerator*S//x.denominator;self.u=ceildiv(y.numerator*S,y.denominator)
        if self.l>self.u:raise EmptyInterval('empty')
    def __add__(x,y):
        y=I(y);return I.raw(x.l+y.l,x.u+y.u)
    __radd__=__add__
    def __neg__(x):return I.raw(-x.u,-x.l)
    def __sub__(x,y):return x+-I(y)
    def __rsub__(x,y):return I(y)+-x
    def __mul__(x,y):
        y=I(y);vs=[x.l*y.l,x.l*y.u,x.u*y.l,x.u*y.u];return I.raw(min(vs)//S,ceildiv(max(vs),S))
    __rmul__=__mul__
    def inv(x):
        if x.l<=0<=x.u:raise ZeroDivisionError(repr(x))
        return I.raw(S*S//x.u,ceildiv(S*S,x.l))
    def __truediv__(x,y):return x*I(y).inv()
    def __rtruediv__(x,y):return I(y)*x.inv()
    def __pow__(x,n):
        assert n>=0
        if n==0:return I(1)
        if n%2==0:
            lo=0 if x.l<=0<=x.u else min(abs(x.l),abs(x.u))**n
            hi=max(abs(x.l),abs(x.u))**n
        else:lo=x.l**n;hi=x.u**n
        return I.raw(lo//S**(n-1),ceildiv(hi,S**(n-1)))
    def sqrt(x):
        if x.u<0:raise EmptyInterval('negative radicand')
        lo=isqrt(max(x.l,0)*S);hi=isqrt(max(x.u,0)*S)
        return I.raw(lo,hi+(hi*hi<max(x.u,0)*S))
    def intersect(x,y):
        y=I(y);return I.raw(max(x.l,y.l),min(x.u,y.u))
    def __repr__(x):return f'[{x.l}/{S}, {x.u}/{S}]'
    def integers(x):return list(range(ceildiv(x.l,S),x.u//S+1))

def prod(xs):
    p=I(1)
    for x in xs:p=p*x
    return p

def calc(a,c,eps,h,x,y):
    b=a//2; d=c//2; h2=h**2
    lam=((a+(x-y)*h)/c).intersect(I(1,Fraction(a+1,c)))
    w1=(a+x*h)*(a+x*h+(1+eps)*h2)/2
    wp=Fraction(a*(a-1),2)+a*(x*h+h2)+eps*b*h2
    wq=lam*Fraction(c*(c-1),2)+c*(y*h+h2)+eps*d*h2
    Dp=w1-h2*wp-lam*wq
    Ap=prod(2*lam-i*h2 for i in range(1,a+1))/factorial(a)
    Bp=prod(lam-i*h2 for i in range(1,b+1))/factorial(b)
    Lp=(x*h+(a%2))/2-b*h2*(1-h2)/(lam-h2)
    dp=2*(-1)**a*(h**(2*a-4)*Dp-eps*(-1)**b*h**(2*(a-b-1))*Bp*Lp)/Ap
    rp=2*a*(1-h2)*(x*h+h2)/(2*lam-h2)+a*(1-h2)*(lam-a*h2)/((lam-h2)*(2*lam-h2))+dp*h2
    if c>=2:
        Dq=w1-h2*wq-wp
        Aq=prod(2-i*h2 for i in range(1,c+1))/factorial(c)
        Bq=prod(1-i*h2 for i in range(1,d+1))/factorial(d)
        Lq=(y*h+(c%2)*lam)/2-d*h2*(lam-h2)/(1-h2)
        dq=2*(-1)**c*(h**(2*c-4)*Dq-eps*(-1)**d*h**(2*(c-d-1))*Bq*Lq)/Aq
        rq=2*c*(lam-h2)*(y*h+h2)/(2-h2)+c*lam*(lam-h2)*(1-c*h2)/((1-h2)*(2-h2))+dq*h2
    else:
        dq=None;rq=wp
    return lam,dp,dq,rp,rq

def contract(a,c,eps,H,n=16):
    h=I(0,H);x=I(0,10);y=I(0,20)
    for _ in range(n):
        lam,dp,dq,rp,rq=calc(a,c,eps,h,x,y)
        nx=((h**2+4*rp).sqrt()-h)/2
        ny=((h**2+4*rq).sqrt()-h)/2
        x=x.intersect(nx);y=y.intersect(ny)
    lam,dp,dq,rp,rq=calc(a,c,eps,h,x,y)
    h2=h**2
    D2p=a*(lam*(3-2*a)-2*lam**2+(2*a*lam-1)*h2)/(2*lam*(lam-h2)*(2*lam-h2))
    Jp=-(x-y)**2/lam-2*a*c+2*a*(x-y)*(x+h)/lam-2*a*a*(x+h)*h*(1-2*lam)/(lam*(2*lam-h2))-2*a*D2p-2*a*dp
    if c>=2:
        D2q=c*lam*(lam*(3-2*c)-2+(2*c-lam)*h2)/(2*(1-h2)*(2-h2))
        Jq=-(y-x)**2-2*a*c+2*c*(y-x)*(y+h)-2*c*c*(y+h)*h*(lam-2)/(2-h2)-2*c*D2q-2*c*dq
    else:Jq=None
    return x,y,Jp,Jq

def contract_interval(a,c,eps,h,n=16):
    x=I(0,10);y=I(0,20)
    for _ in range(n):
        lam,dp,dq,rp,rq=calc(a,c,eps,h,x,y)
        nx=((h**2+4*rp).sqrt()-h)/2
        ny=((h**2+4*rq).sqrt()-h)/2
        x=x.intersect(nx);y=y.intersect(ny)
    return x,y

def H(d,k):
    a=k//d;return a*(k+1)-d*a*(a+1)//2

def W(d,k,e): return H(d,k)+e*(k//(2*d))

def G(d,k):return H(1,k)-H(d,k)
def U(d,j):return j-j//d

def P(d,m,k,e):
    return sum((-1)**i*comb(2*m,i)*G(d,k-d*i) for i in range(1,k//d+1))+e*sum((-1)**i*comb(m,i)*U(d,k//2-d*i) for i in range(1,k//(2*d)+1))

def sieve(n):
    f=bytearray(b'\x01')*(n+1);f[0:2]=b'\x00\x00'
    for i in range(2,isqrt(n)+1):
        if f[i]:f[i*i:n+1:i]=b'\x00'*((n-i*i)//i+1)
    return f

def irange(x,p):
    assert x.l>=0
    lo2=p*x.l*x.l;hi2=p*x.u*x.u
    lo=isqrt(lo2)//S;hi=isqrt(hi2)//S
    return lo+(lo*lo*S*S<lo2),hi

def run(T=512):
    Pmax=T*T
    sf=sieve(7*Pmax)
    primes=[p for p in range(53,Pmax) if sf[p]]
    counts=[0,0,0,0];survivors=[]; max_width=0; tail=[0,0,0]
    for a in range(2,7):
        for c in range(1,a+1):
            cc=[0,0,0,0]
            for eps in [-1,1]:
                x,y,J,K=contract(a,c,eps,Fraction(1,T))
                ij=J.integers();ik=K.integers() if K is not None else None
                if not ij: tail[0]+=1
                elif ik is not None and not ik: tail[1]+=1
                elif a==c and len(ij)==1 and ij==ik: tail[2]+=1
                else: raise AssertionError((a,c,eps,J,K))
                L=53
                while L<Pmax:
                    U=min(2*L,Pmax)
                    try:x,y=contract_interval(a,c,eps,I(L,U).sqrt().inv())
                    except EmptyInterval:
                        L=U;continue
                    for p in primes:
                        if p<L:continue
                        if p>=U:break
                        sl,sh=irange(x,p);tl,th=irange(y,p)
                        sl=max(sl,0);sh=min(sh,p-1);tl=max(tl,0);th=min(th,7*p-1)
                        sl+=(sl-a)%2;tl+=(tl-c)%2
                        max_width=max(max_width,sh-sl,th-tl)
                        for s in range(sl,sh+1,2):
                            k=a*p+s
                            if k<=2*p:continue
                            for t in range(tl,th+1,2):
                                cc[0]+=1
                                num=k-t
                                if num%c:continue
                                q=num//c
                                if not(p<q<=k and t<q and sf[q]):continue
                                cc[1]+=1
                                if P(p,q,k,eps)+q*W(q,k,eps):continue
                                cc[2]+=1
                                if P(q,p,k,eps)+p*W(p,k,eps):continue
                                cc[3]+=1;survivors.append((p,q,k,eps))
                    L=U
            counts=[a+b for a,b in zip(counts,cc)]
            print('PAIR',a,c,cc,flush=True)
    print('TAIL cases (Jp, Jq, diagonal):',tail)
    assert tail==[32,2,6] and not survivors
    assert counts==[209159,8412,0,0],counts
    print('TOTAL',counts,'max width',max_width,'survivors',survivors)
if __name__=='__main__':run()
