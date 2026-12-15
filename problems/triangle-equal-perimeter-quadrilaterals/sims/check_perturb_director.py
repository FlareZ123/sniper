"""Exact rational sign/interval regression for the fixed-perimeter perturbation.
The search uses floating sqrt ONLY to propose a rational target p. A successful
case is accepted solely by exact Fraction interval conditions and opposite signs.
The analytic theorem, not this finite regression, covers every real triangle.
"""
from fractions import Fraction as F
from math import sqrt
from itertools import combinations_with_replacement

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo, I):
            self.lo, self.hi = lo.lo, lo.hi
        else:
            self.lo, self.hi = F(lo), F(lo if hi is None else hi)
        assert self.lo <= self.hi
    def __add__(self, x):
        x=I(x); return I(self.lo+x.lo,self.hi+x.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,x): return self+-I(x)
    def __rsub__(self,x): return I(x)+-self
    def __mul__(self,x):
        x=I(x); v=[a*b for a in (self.lo,self.hi) for b in (x.lo,x.hi)]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,x):
        x=I(x)
        if x.lo<=0<=x.hi: raise ZeroDivisionError
        return self*I(1/x.hi,1/x.lo)
    def __rtruediv__(self,x): return I(x)/self
    def nz(self): return self.lo>0 or self.hi<0

def add(u,v): return (u[0]+v[0],u[1]+v[1])
def sub(u,v): return (u[0]-v[0],u[1]-v[1])
def mul(s,u): return (s*u[0],s*u[1])
def cross(u,v): return u[0]*v[1]-u[1]*v[0]

class Triangle:
    def __init__(self,a,b,c):
        self.a,self.b,self.c=map(F,(a,b,c))
        a,b,c=self.a,self.b,self.c
        self.h=(a+b+c)/3; self.e=min(a,a+b-self.h)
        u=(a*a+c*c-b*b)/(2*a)
        self.metric=c*c-u*u
        assert self.metric>0
        self.B=(F(0),F(0)); self.C=(a,F(0)); self.A=(u,F(1))
    def norm2(self,x): return x[0]*x[0]+self.metric*x[1]*x[1]
    def pts(self,t,e1,e2):
        a,b,c,h=self.a,self.b,self.c,self.h
        BP=t; CQ=h-a+t+e1; BR=h-t-e1-e2
        P=add(self.B,mul(BP/a,sub(self.C,self.B)))
        Q=add(self.C,mul(CQ/b,sub(self.A,self.C)))
        R=add(self.B,mul(BR/c,sub(self.A,self.B)))
        return (P,Q,R),(BP,a-BP,CQ,b-CQ,BR,c-BR)
    def center(self,P,Q,R,rad):
        v,w=sub(Q,P),sub(R,P)
        X=(self.norm2(Q)-self.norm2(P)+rad[0]*rad[0]-rad[1]*rad[1])/2
        Y=(self.norm2(R)-self.norm2(P)+rad[0]*rad[0]-rad[2]*rad[2])/2
        d=cross(v,w)
        return ((X*w[1]-Y*v[1])/d,(v[0]*Y-w[0]*X)/(d*self.metric))
    def residual(self,t,e1,e2,p):
        PQR,edges=self.pts(t,e1,e2)
        z=(p-self.h)/2
        rad=(z+e2,z-e1-e2,z+e1)
        O=self.center(*PQR,rad)
        return self.norm2(sub(O,PQR[0]))-rad[0]*rad[0],PQR,edges,rad,O
    def try_cert(self,t):
        PQR,ed=self.pts(t,F(0),F(0))
        O=self.center(*PQR,(F(0),)*3)
        if min(cross(sub(PQR[(i+1)%3],PQR[i]),sub(O,PQR[i])) for i in range(3))<=0: return False
        r2=self.norm2(sub(O,PQR[0])); q=float(self.h)+2*sqrt(float(r2))
        # Propose p to 14 decimal places. No floating comparison is a certificate.
        p=F(round(q*10**14),10**14)
        for k in range(3,10):
            width=self.e/F(10**k)
            lo,hi=t-width,t+width
            if not (0<lo<hi<self.e): continue
            d=width/F(1000)
            for s in (1,-1):
                e1,e2=s*d,2*s*d
                try:
                    f0=self.residual(lo,e1,e2,p)[0]; f1=self.residual(hi,e1,e2,p)[0]
                    if f0*f1>=0: continue
                    _,PQR,edges,rad,O=self.residual(I(lo,hi),e1,e2,p)
                    if not all(x.lo>0 for x in edges): continue
                    if not all((edges[2*i]-edges[2*i+1]).nz() for i in range(3)): continue
                    if min(rad)<=0 or len(set(rad))!=3: continue
                    if not all((x-r).nz() for x in edges for r in rad): continue
                    if not all(cross(sub(PQR[(i+1)%3],PQR[i]),sub(O,PQR[i])).lo>0 for i in range(3)): continue
                    return True
                except ZeroDivisionError: pass
        return False

def main():
    tested=0
    for a,b,c in combinations_with_replacement(range(1,11),3):
        if a+b<=c: continue
        T=Triangle(a,b,c)
        # Near-endpoint cases are represented by a finer rational grid.
        samples=(T.e*F(i,m) for m in (101,1001) for i in range(1,m))
        assert any(T.try_cert(t) for t in samples), (a,b,c)
        tested+=1
    print(f'PASS: {tested} integer-side triangle shapes, each with a certified fixed-p perturbation root, positive distinct radii, all six nonmidpoint/length guards and strict interior. Exact Fraction arithmetic; float only proposes p.')
if __name__=='__main__': main()
