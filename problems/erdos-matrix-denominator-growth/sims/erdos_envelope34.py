#!/usr/bin/env python3
"""Exact recurrence and quadratic-field checks for the universal envelope.

Uses only the Python standard library. The imported A36 function evaluates
the previously proved integer recurrence; all new envelope and inequality
checks below are independent. This is finite supporting evidence for the
analytic theorem in envelope-correction-agent34.md, not its proof.
"""
from fractions import Fraction as F
from math import comb
from erdos_all_orders_certificate import mixed_h, sorted_triples, best_witness


class Quad:
    def __init__(self, a=0, b=0, d=0):
        self.a, self.b, self.d = F(a), F(b), d
    def coerce(self, other):
        if isinstance(other, Quad):
            assert self.d == other.d
            return other
        return Quad(other, 0, self.d)
    def __add__(self, other):
        q=self.coerce(other)
        return Quad(self.a+q.a, self.b+q.b, self.d)
    __radd__=__add__
    def __neg__(self): return Quad(-self.a,-self.b,self.d)
    def __sub__(self, other): return self+-self.coerce(other)
    def __rsub__(self, other): return self.coerce(other)+-self
    def __mul__(self, other):
        q=self.coerce(other)
        return Quad(self.a*q.a+self.d*self.b*q.b,
                    self.a*q.b+self.b*q.a,self.d)
    __rmul__=__mul__
    def inverse(self):
        den=self.a*self.a-self.d*self.b*self.b
        assert den
        return Quad(self.a/den,-self.b/den,self.d)
    def __truediv__(self,other): return self*self.coerce(other).inverse()
    def __rtruediv__(self,other): return self.coerce(other)*self.inverse()
    def __pow__(self,n):
        if n<0:return self.inverse()**(-n)
        z=Quad(1,0,self.d); q=self
        while n:
            if n&1:z=z*q
            q=q*q;n>>=1
        return z
    def sign(self):
        a,b,d=self.a,self.b,self.d
        if b==0:return (a>0)-(a<0)
        if a==0:return (b>0)-(b<0)
        if a>0 and b>0:return 1
        if a<0 and b<0:return -1
        z=a*a-d*b*b
        return ((z>0)-(z<0)) * (1 if a>0 else -1)
    def __lt__(self,other):return (self-self.coerce(other)).sign()<0
    def __le__(self,other):return (self-self.coerce(other)).sign()<=0
    def __eq__(self,other):
        q=self.coerce(other)
        return self.a==q.a and self.b==q.b


def envelope(n):
    a=n-2;b=n-4;T=2*n-4
    P=[0,1];S=[2,a]
    for _ in range(1,T):
        P.append(a*P[-1]-P[-2]);S.append(a*S[-1]-S[-2])
    A=(a*a+2*a-2)*(a**3-4*a*a+3*a+4)
    B=a**5-9*a**3+16*a+4
    return F(A*S[T]+b*B*P[T]-12*a,2*b**3)


def exact_gap_checks(max_n=32):
    count=0
    for n in range(8,max_n+1):
        a=n-2;b=n-4;T=2*n-4
        x=Quad(F(a,2),F(-1,2),a*a-4)
        E=envelope(n)
        q=1-x-4*x**2+6*x**3+6*x**5+x**6+x**7+2*x**8
        rr=x**8-x**7-4*x**6+6*x**5+6*x**3+x**2+x+2
        L=q/(x*x*(1-x)**6*(1+x))
        R=x*rr/((1-x)**6*(1+x))
        assert E == L*x**(-T)-F(6*a,b**3)+R*x**T
        C=2*a/((1-x)**2*b*b)
        for r,s,t in sorted_triples(n):
            h,_=mixed_h(n,(r,s,t))
            ratio=(E-h)/(C*x**(r-T))
            center=1+x**(s-r)+x**(t-r)
            error=F(71,96)*x**(r-1)
            assert -error <= ratio-center <= error,(n,(r,s,t))
            assert E>h
            if r>=3:
                assert 1-x*x<=ratio<=1+x+2*x*x
            count+=1
    for n in (5,6,7):
        arms,D=best_witness(n)
        assert envelope(n)>D
    print('PASS exact quadratic-field envelope identities and bounds:',count,'triples')
    print('PASS additional exact upper envelopes for n=5,6,7')


def series_coefficients(order=8):
    size=order+2
    def add(a,b):return [a[i]+b[i] for i in range(size)]
    def scale(a,c):return [c*t for t in a]
    def mul(a,b):
        return [sum((a[j]*b[i-j] for j in range(i+1)),F(0)) for i in range(size)]
    def power(a,k):
        z=[F(1)]+[F(0)]*(size-1)
        for _ in range(k):z=mul(z,a)
        return z
    def log1p(a):
        assert a[0]==0
        z=[F(0)]*size
        for k in range(1,size):z=add(z,scale(power(a,k),F((-1)**(k+1),k)))
        return z
    x=[F(0)]+[F(comb(2*k,k),k+1) for k in range(1,size)]
    qminus=[F(0)]*size
    for k,c in ((1,-1),(2,-4),(3,6),(5,6),(6,1),(7,1),(8,2)):
        qminus=add(qminus,scale(power(x,k),c))
    logq=log1p(qminus); logminus=log1p(scale(x,-1)); logplus=log1p(x)
    logf=[logq[i]-6*logminus[i]-4*logplus[i+1]+3*logplus[i]
          for i in range(order+1)]
    logf[0]+=4
    assert logf[0]==0
    coefs=[F(1)]
    for i in range(1,order+1):
        coefs.append(sum((k*logf[k]*coefs[i-k] for k in range(1,i+1)),F(0))/i)
    expected=[F(1),F(2),F(5,3),F(-5,3),F(-581,45),F(-1663,45),
              F(-134567,5670),F(606667,1134),F(425854381,85050)]
    assert coefs==expected[:order+1]
    print('PASS rational all-order-series coefficients through order',order)
    print('coefficients:',[str(c) for c in coefs])


if __name__=='__main__':
    exact_gap_checks()
    series_coefficients()
