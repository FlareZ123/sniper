"""Exact rational interval certificate for the resonance constants.

All interval endpoints are rounded outward to multiples of 10^-22.
The analytic manuscript proves the derivative-tail initialization:
for k>=N>=1, 0<=U_k<=w_k/d_k and every listed first derivative
is in [-1,1]. No finite truncation is treated as the infinite fraction.
"""
from fractions import Fraction as F
from dataclasses import dataclass

DEN=10**22

@dataclass(frozen=True)
class I:
    lo:F
    hi:F
    def __init__(self,l,h=None):
        if isinstance(l,I):
            object.__setattr__(self,'lo',l.lo)
            object.__setattr__(self,'hi',l.hi)
            return
        l,h=F(l),F(l if h is None else h)
        assert l<=h
        object.__setattr__(self,'lo',F((l*DEN).__floor__(),DEN))
        object.__setattr__(self,'hi',F((h*DEN).__ceil__(),DEN))
    def __add__(self,o):
        o=I(o);return I(self.lo+o.lo,self.hi+o.hi)
    __radd__=__add__
    def __neg__(self):
        return I(-self.hi,-self.lo)
    def __sub__(self,o):
        return self+-I(o)
    def __rsub__(self,o):
        return I(o)+-self
    def __mul__(self,o):
        o=I(o)
        p=[a*b for a in [self.lo,self.hi] for b in [o.lo,o.hi]]
        return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=I(o)
        assert not o.lo<=0<=o.hi
        return self*I(1/o.hi,1/o.lo)
    def __rtruediv__(self,o):
        return I(o)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        v=I(1);b=self
        while n:
            if n&1:
                v=v*b
            b=b*b;n//=2
        return v
    def enclosed(self,l,h):
        return F(l)<self.lo<=self.hi<F(h)

def intervals(q,e,c,N=6):
    r=1/q;v=1/(e-1)**2;tau=e*v
    assert q.lo>=3 and e.lo>=3 and c.lo>=F(9,4)
    d=c-r**(N+1);w=tau*r**(2*N+1)
    U=I(0,(w/d).hi)
    derivatives={p:I(-1,1) for p in 'cqeuz'}
    for k in range(N-1,-1,-1):
        p=r**(k+1);w=tau*r**(2*k+1);d=c-p;J=d+U
        newU=w/J
        dw={'c':I(0),'q':-(2*k+1)*tau*r**(2*k+2),
            'e':-(e+1)/(e-1)**3*r**(2*k+1),'u':v*p,'z':-v}
        dd={'c':I(1),'q':(k+1)*r**(k+2),'e':I(0),'u':I(0),'z':I(0)}
        derivatives={p:(dw[p]-newU*(dd[p]+derivatives[p]))/J for p in derivatives}
        U=newU
    fc=q+1-2*c-U+(q-c)*derivatives['c']
    fq=c-1-tau+U+(q-c)*derivatives['q']
    fe=q*(e+1)/(e-1)**3+(q-c)*derivatives['e']
    alpha=v-(q-c)*derivatives['u']
    beta=v+(q-c)*derivatives['z']
    return dict(fc=fc,fq=fq,fe=fe,alpha=alpha,beta=beta)

def check():
    # Uniform tail budgets for k>=1 (analytic induction in the paper).
    assert F(9,4)-F(1,9)>2
    assert F(3,4)*F(1,27)<F(1,27)
    assert (1+2*F(1,54))/2<1
    assert F(4,8)<1
    # q_res enclosure from check_terminal97.py / DualPolarTerminal97.lean.
    q=I(F(36779852,10**7),F(36779853,10**7))
    cl,cu=F(2280367,10**6),F(2280370,10**6)
    assert intervals(q,q,I(cl))['fc'].lo>0
    assert intervals(q,q,I(cu))['fc'].hi<0
    out=intervals(q,q,I(cl,cu))
    a=out['alpha']/out['fe'];b=out['beta']/out['fe']
    ep=-out['fq']/out['fe'];r=1/q
    C=b*(1+r)/(a*(1-ep))
    up=a*a/(4*b);lo=a*a*r/(b*(1+r)**2)
    assert out['alpha'].enclosed('0.1133432','0.1133434')
    assert out['beta'].enclosed('0.0456662','0.0456667')
    assert out['fe'].enclosed('0.8499985','0.8499989')
    assert a.enclosed('0.1333451','0.1333454')
    assert b.enclosed('0.0537251','0.0537256')
    assert ep.enclosed('-0.949523','-0.949518')
    assert C.enclosed('0.2628572','0.2628605')
    assert up.enclosed('0.0827396','0.0827406')
    assert lo.enclosed('0.0556244','0.0556252')
    print("PASS: exact derivative-tail budgets, c* enclosure, nine constant enclosures")

if __name__=='__main__':
    check()
