#!/usr/bin/env python3
"""Exact checks of the double-reversal kernel inequality and entropy margins."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache

@lru_cache(None)
def layer(n,r):
    return [x for x in range(1<<n) if x.bit_count()==r]

def advance(n,r,nextr,fun):
    up=nextr>r
    deg=n-r if up else r
    return {x:sum((fun[x^(1<<i)] for i in range(n)
                  if bool(x&(1<<i)) != up), Q(0))/deg
            for x in layer(n,r)}

def check_kernels():
    mixed=double=atoms=0
    for n in range(3,10):
        for p in range(2,n):
            for q in range(1,p):
                v=p-q; valley=p+v
                ranks=list(range(p+1))+list(range(p-1,q-1,-1))+list(range(q+1,n+1))
                for l in range(valley,len(ranks)-1):
                    r=ranks[l]; w=r-q; T=(1<<(r+1))-1
                    f={x:Q((x^T).bit_count()==1) for x in layer(n,r)}
                    for j in range(l-1,-1,-1):
                        f=advance(n,ranks[j],ranks[j+1],f)
                        M=max(f.values())
                        if valley>j>=p:
                            u=valley-j
                            expected=Q(w+1,comb(n-q,w))*Q(comb(min(q+u,r+1),q),comb(q+u,q))
                            assert M==expected,(n,p,q,l,j,M,expected)
                            mixed+=1
                            if l==valley and j==l-1:
                                assert f[T]==1
                                g={x:z-Q(x==T) for x,z in f.items()}
                                assert min(g.values())>=0 and max(g.values())<=Q(1,q+1)
                                atoms+=1
                        elif j<p:
                            a=Q(v,n-q); b=Q(q,r+1)
                            gamma=a+(1-a)*b
                            upper=Q(r+1,comb(n,r))*Q(comb(n,j),comb(p,j))*gamma**j
                            assert M<=upper,(n,p,q,l,j,M,upper)
                            double+=1
    print(f'PASS {mixed} exact down-up maxima, {double} double-reversal bounds, {atoms} valley atoms')

# Interval arithmetic, all operations exact rational and outward. Logs use
# the atanh series after powers-of-two scaling, with rigorous tail bound.
class I:
    def __init__(self,a,b=None):
        if isinstance(a,I):self.a,self.b=a.a,a.b
        else:self.a,self.b=Q(a),Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,x):
        x=I(x);return I(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,x):return self+-I(x)
    def __rsub__(self,x):return I(x)+-self
    def __mul__(self,x):
        x=I(x);z=[a*b for a in (self.a,self.b) for b in (x.a,x.b)];return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,x):
        x=I(x);assert x.a>0 or x.b<0
        return self*I(1/x.b,1/x.a)
    def __rtruediv__(self,x):return I(x)/self
    def show(self):return (float(self.a),float(self.b))

def log_unit(x,N=32):
    # x in [1,2], exact truncation + error
    assert 1<=x<=2
    z=(x-1)/(x+1);u=2*sum((z**(2*k+1)/Q(2*k+1) for k in range(N)),Q(0))
    e=2*z**(2*N+1)/(Q(2*N+1)*(1-z*z))
    return I(u,u+e)
LN2=log_unit(Q(2))
@lru_cache(None)
def log_point(x):
    assert x>0
    k=0
    while x>2:x/=2;k+=1
    while x<1:x*=2;k-=1
    return log_unit(x)+k*LN2

def log(x):
    x=I(x);return I(log_point(x.a).a,log_point(x.b).b)
def H(x):
    x=I(x);return -x*log(x)-(1-x)*log(1-x)

def check_margins():
    p=I(Q(7,25));c=I(Q(43,200));ln3=log(3);half=I(Q(1,2))
    v=(LN2/ln3-half)/2
    assert Q(654648,10**7)<v.a<=v.b<Q(654650,10**7)
    # deliberately widen to short rational interval, avoiding large denominators
    v=I(Q(654648,10**7),Q(654650,10**7));q=p-v;w=half-q
    def gamma(r):
        r=I(r);return q/r+(1-q/r)*v/(1-q)
    gc=gamma(half);a=I(Q(3,2))-log(3*p/gc)/ln3
    vals={
      'valley_gap':H(q)-(p+v)*ln3,
      'F_q':(p+v)*ln3-H(q)+H(c)-p*H(c/p)-c*ln3,
      'F_half':H(c)-p*H(c/p)+c*log(gc/3),
      'Bp0':v*ln3-p*H(v/p)+(p-c)*ln3,
      'Bpv':2*v*ln3-(1-q)*H(v/(1-q))+(p-c)*ln3,
      'BpW':(v+w)*ln3-(1-q)*H(w/(1-q))+(p-c)*ln3,
      'ratio':gamma(Q(49,100))*Q(98,100)/(3*(p-Q(2,100))),
      'coefficient':a,
    }
    assert vals['valley_gap'].a>Q(14,100)
    for key in ['F_q','F_half','Bp0','Bpv','BpW']:
        assert vals[key].b<-Q(7,1000),(key,vals[key].show())
    assert vals['ratio'].b<Q(2,3)
    assert Q(98424,100000)<a.a<=a.b<Q(98426,100000)
    for k,x in vals.items():print(k,*x.show())
    print('PASS exact rational log/entropy certificates')

if __name__=='__main__':
    check_kernels();check_margins()
