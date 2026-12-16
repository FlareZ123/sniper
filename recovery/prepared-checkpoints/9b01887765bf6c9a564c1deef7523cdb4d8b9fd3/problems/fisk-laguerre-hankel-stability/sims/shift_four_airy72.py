"""Exact dyadic interval certificate for the Airy critical group-delay limit.
No external numeric libraries. All calculations rational or outward-rounded integers.
"""
from fractions import Fraction as F
from math import factorial
from functools import lru_cache
import argparse, time

BITS=256
S=1<<BITS
class IV:
    __slots__=('l','h')
    def __init__(self,l,h=None,raw=False):
        if raw:
            self.l,self.h=l,h;return
        if isinstance(l,IV): self.l,self.h=l.l,l.h;return
        if h is None:h=l
        l,h=F(l),F(h)
        self.l=l.numerator*S//l.denominator
        self.h=-((-h.numerator*S)//h.denominator)
    def __add__(a,b):
        b=IV(b);return IV(a.l+b.l,a.h+b.h,True)
    __radd__=__add__
    def __neg__(a):return IV(-a.h,-a.l,True)
    def __sub__(a,b):return a+-IV(b)
    def __rsub__(a,b):return IV(b)+-a
    def __mul__(a,b):
        b=IV(b);z=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return IV(min(z)//S,-((-max(z))//S),True)
    __rmul__=__mul__
    def inv(a):
        if a.l<=0<=a.h:raise ZeroDivisionError
        return IV((S*S)//a.h,-((-S*S)//a.l),True)
    def __truediv__(a,b):return a*IV(b).inv()
    def __rtruediv__(a,b):return IV(b)*a.inv()
    def sq(a):
        l=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
        return IV(l//S,-((-max(a.l*a.l,a.h*a.h))//S),True)
    def hull(a,b):
        return IV(min(a.l,b.l),max(a.h,b.h),True)
    def intersect(a,b):
        l,h=max(a.l,b.l),min(a.h,b.h)
        assert l<=h
        return IV(l,h,True)
    def __repr__(a):return f'[{a.l/S:.12g},{a.h/S:.12g}]'

def pi_interval():
    # Machin identity pi=16 arctan(1/5)-4 arctan(1/239).
    def atan(q,n=160):
        terms=[F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)]
        a=sum(terms); b=a+F((-1)**n,(2*n+1)*q**(2*n+1))
        return IV(min(a,b),max(a,b))
    return 16*atan(5)-4*atan(239)


def init_moment(j):
    # integral x^(2j) exp(-x^6/3), x from 0 to infinity.
    # Taylor integral through x=3, remainder bounded by next term in absolute value.
    # For x>=3, t=x/3>=1: t^6>=1+6(t-1), x^(2j)<=3^(2j)*exp(2j(t-1)).
    # Thus tail <= 3^(2j+1) exp(-243)/(1458-2j), and exp(-243)<2^-243*? use e> 8/3, hence (3/8)^243.
    n=1200
    term=F(3**(2*j+1),2*j+1)
    value=term
    for k in range(n):
        term*=F(-243*(2*j+6*k+1),(k+1)*(2*j+6*(k+1)+1))
        value+=term
    rem=abs(term*F(243*(2*j+6*n+1),(n+1)*(2*j+6*(n+1)+1)))
    tail=F(3**(2*j+1),1458-2*j)*F(3,8)**243
    return IV(value-rem,value+rem+tail)

# Exact rational recurrence from I'''=lambda I'+I/2. Keep coefficients as
# rational interval endpoint pairs, not fixed dyadic, before Horner evaluation:
# extremely small high coefficients may be amplified by |lambda|^n.
# Instead scale lambda=M*x so x lies in [-1,1].
def coeffs(M,order=320):
    c=[init_moment(0),M*init_moment(1),F(M*M,2)*init_moment(2)]
    # Dyadic coefficient recurrence directly in scaled variable.
    for n in range(order+6):
        c.append(c[n]*F(M**3*(2*n+1),2*(n+1)*(n+2)*(n+3)))
    return c

def make_eval(M,order):
    pi=pi_interval()
    cs=coeffs(M,order)
    # Coefficients of derivatives with respect to lambda, still in x=lambda/M.
    arrays=[]
    for j in range(4):
        q=[cs[k+j]*F(factorial(k+j),factorial(k)*M**j) for k in range(order+4)]
        # For k>=order, ratio at stride three bounded by 1/2.
        assert F(M**3*(2*(order+j)+1),2*(order+1)*(order+2)*(order+3))<F(1,2)
        # More simply, for k>=order, ratio <= M^3*(k+j+1)/(k+1)^3 <= M^3*(j+1)/(k+1)^2.
        assert F(M**3*(j+1),(order+1)**2)<F(1,2)
        tail=2*(q[order]+q[order+1]+q[order+2])
        arrays.append((q[:order],IV(-tail.h,tail.h,True)))
    @lru_cache(maxsize=200000)
    def evaluate(lam):
        x=IV(lam/M)
        vals=[]
        for arr,tail in arrays:
            v=IV(0)
            for z in reversed(arr):v=v*x+z
            vals.append(v+tail)
        assert vals[0].l>0
        I,I1,I2,I3=vals
        A=I1/I; w=pi/(4*I.sq())
        b=I2/I-A.sq()
        c=I3/I-3*A*(I2/I)+2*A.sq()*A
        # Intersect with exact Riccati equations, both enclosures valid.
        b=b.intersect((IV(lam)-A.sq()+w)/2)
        c=c.intersect(IV(F(1,2))-A*(b+w))
        return vals,A,w,b,c
    return evaluate

def bound(l,r,ev):
    lv,al,wl,bl,cl=ev(l);rv,ar,wr,br,cr=ev(r)
    A=IV(al.l,ar.h,True);w=IV(wr.l,wl.h,True) # A increases by variance, w decreases.
    I,I1,I2,I3=[IV(a.l,b.h,True) for a,b in zip(lv,rv)] # all raw moments increase.
    b=(I2/I-A.sq()).intersect((IV(l,r)-A.sq()+w)/2)
    c=(I3/I-3*A*(I2/I)+2*A.sq()*A).intersect(IV(F(1,2))-A*(b+w))
    # Refine b,c by mean value at endpoints with derivative enclosures.
    # b'=c; c'= -b(b+w)-A(c-2Aw).
    delta=IV(0,r-l)
    b=b.intersect(bl+delta*c).intersect(br-delta*c)
    cp=-b*(b+w)-A*(c-2*A*w)
    c=c.intersect(cl+delta*cp).intersect(cr-delta*cp)
    b=b.intersect(bl+delta*c).intersect(br-delta*c)
    e=A.sq()-b
    T=c.sq()+w*e.sq()
    if T.l<=0:return None
    K=T+4*A*b*c+2*e*(b.sq()-A.sq()*w)
    cp=-b*(b+w)-A*(c-2*A*w)
    wp=-2*A*w;ep=2*A*b-c
    Tp=2*c*cp+wp*e.sq()+2*w*e*ep
    Kp=Tp+4*((b.sq()+A*c)*c+A*b*cp)+2*ep*(b.sq()-A.sq()*w)+2*e*(2*b*c-2*A*b*w-A.sq()*wp)
    num=(Kp-A*K)*T-K*Tp
    return num/T.sq()

def run(lo,hi,M,order):
    ev=make_eval(M,order)
    stack=[(F(lo),F(hi),0)]; n=0;worst=None;depth=0;t=time.time()
    while stack:
        l,r,d=stack.pop();v=bound(l,r,ev)
        if v is not None and v.h<0:
            n+=1;depth=max(d,depth)
            if worst is None or v.h>worst[0]:worst=(v.h,l,r)
        else:
            assert d<30,(l,r,v)
            m=(l+r)/2;stack.append((m,r,d+1));stack.append((l,m,d+1))
        if n and n%10000==0:print('progress',n,'remaining',len(stack),'cache',ev.cache_info(),flush=True)
    assert worst[0]*25000 < -S
    print('PASS',lo,hi,'boxes',n,'depth',depth,'worst upper dyadic',worst[0],'/2^',BITS,'approx',worst[0]/S,'box',worst[1:], 'evals',ev.cache_info(),'seconds',time.time()-t)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=-16);ap.add_argument('--hi',type=int,default=16);ap.add_argument('--M',type=int,default=16);ap.add_argument('--order',type=int,default=320);a=ap.parse_args();run(a.lo,a.hi,a.M,a.order)
