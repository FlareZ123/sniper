#!/usr/bin/env python3
"""Exact effective Wilson rounding: affine-factor polynomial monotonicity certificates."""
from fractions import Fraction as F
from math import comb
from collections import Counter

class Prod:
    def __init__(self,constant=1,factors=None):
        self.c=F(constant);self.f=Counter(factors or {})
    def __mul__(self,other):
        if not isinstance(other,Prod):other=Prod(other)
        r=Prod(self.c*other.c,self.f);r.f.update(other.f);return r
    __rmul__=__mul__
    def __truediv__(self,other):
        if not isinstance(other,Prod):other=Prod(other)
        return self*other**-1
    def __pow__(self,p):
        return Prod(self.c**p,{k:v*p for k,v in self.f.items()})
    def value(self,m):
        v=self.c
        for a,e in self.f.items():
            if e==0:continue
            if a[0]=='L':_,p,q=a;x=p*m+q
            else:_,p,q,r,s=a;x=comb(p*m+q,r*m+s)
            assert x>0
            v*=F(x)**e
        return v
    def monotone(self,m0):
        factors=Counter()
        for a,e in self.f.items():
            if a[0]=='L':
                _,p,q=a;factors[p,q+p]+=e;factors[p,q]-=e
            else:
                _,p,q,r,s=a;assert p>=r>=0
                for i in range(1,p+1):factors[p,q+i]+=e
                for i in range(1,r+1):factors[r,s+i]-=e
                for i in range(1,p-r+1):factors[p-r,q-s+i]-=e
        def polynomial(sign):
            c=[1]
            for (p,q),e in factors.items():
                for _ in range(max(0,sign*e)):
                    v=p*m0+q;assert v>0
                    out=[0]*(len(c)+1)
                    for i,z in enumerate(c):
                        out[i]+=z*v;out[i+1]+=z*p
                    c=out
            return c
        num=polynomial(1);den=polynomial(-1)
        n=max(len(num),len(den));num+=[0]*(n-len(num));den+=[0]*(n-len(den))
        return all(a<=b for a,b in zip(num,den))

def B(p,q,r,s):return Prod(factors={('B',p,q,r,s):1})
def L(p,q):return Prod(factors={('L',p,q):1})

def terms(t):
    D=t+2
    N=B(t+1,0,1,t-1);beta=B(2,0,1,0)/2
    d=B(1,t-1,0,t-1)*B(t,1-t,1,0)
    ell=3*N/(2*d);bb=beta*ell**2
    eps=[B(t,1-2*t,1,-1)**-1]
    if t==3:
        R12=L(1,t-2)*L(1,-1)/L(t-1,4-2*t)
        R01=L(1,t-1)*L(1,-1)/L(t-1,3-2*t)
        eps.append(R12*R01/B(t,3-2*t,1,-1))
    E=[bb*e for e in eps];delta=[2*e/N for e in E]
    support=B(t+1,-4*D,1,t-1-2*D)
    yield 'round',[9*4**(D+1)*x*B(t+1,0,0,2*D) for x in delta]
    fall=Prod()
    for i in range(D):fall*=L(t+1,-i)
    yield 'density',[3*x*fall for x in delta]
    for s in range(t):
        ds=B(1,t-1,0,s)*B(t,1-t,1,t-1-s)
        near=B(t,1-t-2*D,1,t-1-s-D)
        yield 'independent '+str(s),[bb/(support*near)]+[8*x*ds/(support*near) for x in E]
        yield 'neighbor '+str(s),[ell/near]+[4*x/near for x in E]

def run(t,m0):
    for name,group in terms(t):
        val=sum(x.value(m0) for x in group)
        mono=all(x.monotone(m0) for x in group)
        print(t,m0,name,float(val),'monotone',mono,flush=True)
        assert val<1 and mono

if __name__=='__main__':
    run(2,43);run(3,20)
