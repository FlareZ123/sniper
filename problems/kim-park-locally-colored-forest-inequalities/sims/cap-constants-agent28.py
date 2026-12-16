#!/usr/bin/env python3
"""Exact directed-rounding interval certificate for the unlimited local-color
critical point and the extreme-group Poisson intensity. No float operations.
Only Python integers are used for arithmetic; see companion manuscript.
"""
from dataclasses import dataclass

SCALE = 1 << 220
N = 72
J = 72

def ceildiv(a, b):
    assert b > 0
    return -((-a) // b)

@dataclass(frozen=True)
class I:
    lo: int
    hi: int
    @staticmethod
    def rat(a, b=1):
        assert b > 0
        return I(a*SCALE//b, ceildiv(a*SCALE,b))
    def __add__(a,b):
        b=iv(b); return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a): return I(-a.hi,-a.lo)
    def __sub__(a,b): return a+-iv(b)
    def __rsub__(a,b): return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi]
        return I(min(p)//SCALE,ceildiv(max(p),SCALE))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b);assert b.lo>0
        return a*I(SCALE*SCALE//b.hi,ceildiv(SCALE*SCALE,b.lo))
    def __rtruediv__(a,b): return iv(b)/a
    def __pow__(a,n):
        assert n>=0
        r=I.rat(1)
        while n:
            if n&1:r=r*a
            a=a*a;n//=2
        return r
    def addtail(a,b):
        assert b.lo>=0
        return I(a.lo,a.hi+b.hi)
    def below(a,b): return a.hi<iv(b).lo
    def above(a,b): return a.lo>iv(b).hi
    def within(a,lo,hi): return a.above(lo) and a.below(hi)
    def show(a,places=14):
        mul=10**places
        def fmt(i):
            sign='-' if i<0 else '';i=abs(i)
            return f'{sign}{i//mul}.{i%mul:0{places}d}'
        return '['+fmt(a.lo*mul//SCALE)+', '+fmt(ceildiv(a.hi*mul,SCALE))+']'

def iv(x):return x if isinstance(x,I) else I.rat(x)

def logtail(q):
    # -log(1-q)-q = sum_{j>=2} q^j/j.
    assert 0<=q.lo and q.hi<SCALE
    term=q*q;ans=I.rat(0)
    for j in range(2,J+1):
        ans+=term/j;term*=q
    return ans.addtail(term/((J+1)*(1-q)))

def logpos(y):
    # log(y), y>=1, via the atanh series.
    assert y.lo>=SCALE
    a=(y-1)/(y+1);a2=a*a;term=a;ans=I.rat(0)
    for j in range(J+1):
        ans+=2*term/(2*j+1);term*=a2
    return ans.addtail(2*term/((2*J+3)*(1-a2)))

def exppos(y):
    assert y.lo>=0 and y.hi<(J+2)*SCALE
    term=I.rat(1);ans=term
    for k in range(1,J+1):
        term=term*y/k;ans+=term
    term=term*y/(J+1)
    return ans.addtail(term/(1-y/(J+2)))

def counts(N):
    """T=xH, F=MSET(T), H=MSET(F-1); logarithmic derivatives."""
    f=[1];t=[0];h=[1];u=[0]*(N+1);v=[0]*(N+1)
    for n in range(1,N+1):
        t.append(h[n-1])
        for k in range(n,N+1,n):u[k]+=n*t[n]
        a=sum(u[k]*f[n-k] for k in range(1,n+1));assert a%n==0
        f.append(a//n)
        for k in range(n,N+1,n):v[k]+=n*f[n]
        a=sum(v[k]*h[n-k] for k in range(1,n+1));assert a%n==0
        h.append(a//n)
    assert f[:6]==[1,1,2,5,14,42]
    assert t[:6]==[0,1,1,3,8,25]
    assert all(0<=t[n]<=f[n]<=8**n for n in range(1,N+1))
    return f,t

def terms(x,f,t):
    """E,S,E',S',W, with rigorous tails using f_n,t_n<=8^n."""
    E=I.rat(0);B=I.rat(0);Ep=I.rat(0);Bp=I.rat(0);W=I.rat(0)
    for n in range(1,N+1):
        q=x**n;L=logtail(q);d=n*q*q/(x*(1-q))
        E+=t[n]*L;B+=f[n]*L;Ep+=t[n]*d;Bp+=f[n]*d
        if n>=2:W+=f[n]*logtail(x**(n-1))
    z=8*x*x;assert z.hi<SCALE
    tail=z**(N+1)/((1-z)*(1-x))
    dtail=tail*(N+1+z/(1-z))/x
    return E.addtail(tail),B.addtail(tail),Ep.addtail(dtail),Bp.addtail(dtail),W.addtail(tail/(x*x))

def main():
    f,t=counts(N)
    xl=I.rat(23868564645,10**11);xh=I.rat(23868564646,10**11)
    yl=I.rat(180441683103,10**11);yh=I.rat(180441683104,10**11)
    El,Bl,Epl,Bpl,Wl=terms(xl,f,t)
    Eh,Bh,Eph,Bph,Wh=terms(xh,f,t)
    # y(x) is uniquely defined by log y - 1/y = E(x), increasing in x.
    assert (logpos(yl)-1/yl-El).below(0)
    assert (logpos(yh)-1/yh-Eh).above(0)
    # The critical scalar x*y(x)*exp(y(x)-1+B(x)) is strictly increasing.
    assert (xl*yh*exppos(yh-1+Bl)).below(1)
    assert (xh*yl*exppos(yl-1+Bh)).above(1)
    x=I(xl.lo,xh.hi);y=I(yl.lo,yh.hi)
    E=I(El.lo,Eh.hi);B=I(Bl.lo,Bh.hi)
    Ep=I(Epl.lo,Eph.hi);Bp=I(Bpl.lo,Bph.hi);W=I(Wl.lo,Wh.hi)
    M=exppos((y-1)/x-1+W)
    D=(1/x+Bp)/y+Ep
    K=M/D;lam=K/(1-x)
    assert lam.within(I.rat(526304869,10**8),I.rat(526304871,10**8))
    print('rho',x.show())
    print('F(rho)',y.show())
    print('growth', (1/x).show())
    print('M',M.show())
    print('D',D.show())
    print('K=M/D',K.show())
    print('lambda=K/(1-rho)',lam.show())
    print('PASS: exact integer coefficient recurrences, critical bracketing, Poisson intensity')

if __name__=='__main__':main()
