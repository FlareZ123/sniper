#!/usr/bin/env python3
"""Exact dyadic interval certificate for the Mouaden contact-shape lemma."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
P=128
S=1<<P
def ceildiv(a,b): return -((-a)//b)
class I:
    __slots__=('l','h')
    def __init__(self,l=0,h=None,raw=False):
        if raw: self.l,self.h=l,h;return
        l=Q(l);h=l if h is None else Q(h)
        self.l=l.numerator*S//l.denominator;self.h=ceildiv(h.numerator*S,h.denominator)
    def __add__(a,b):
        b=asI(b);return I(a.l+b.l,a.h+b.h,True)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l,True)
    def __sub__(a,b):return a+-asI(b)
    def __rsub__(a,b):return asI(b)+-a
    def __mul__(a,b):
        b=asI(b);v=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(v)//S,ceildiv(max(v),S),True)
    __rmul__=__mul__
    def recip(a):
        assert a.l>0 or a.h<0
        return I(S*S//a.h,ceildiv(S*S,a.l),True)
    def __truediv__(a,b):return a*asI(b).recip()
    def __rtruediv__(a,b):return asI(b)*a.recip()
    def __pow__(a,n):
        if n<0:return a.recip()**(-n)
        if n==0:return I(1)
        if n==1:return a
        if n==2:
            h=max(a.l*a.l,a.h*a.h);l=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
            return I(l//S,ceildiv(h,S),True)
        return (a**(n//2))**2*(a if n%2 else 1)
    def __repr__(a):return '[%.12g,%.12g]'%(a.l/S,a.h/S)
    def absmax(a):return max(abs(a.l),abs(a.h))
    def widen(a,b):
        h=asI(b).absmax();return I(a.l-h,a.h+h,True)
    def pos(a):return a.l>0
    def neg(a):return a.h<0
def asI(x):return x if isinstance(x,I) else I(x)
def alternating(ar):
    s=sum(ar[:-1],Q(0));t=s+ar[-1];return I(min(s,t),max(s,t))
def arctan_inv(m):return alternating([Q((-1)**k,(2*k+1)*m**(2*k+1)) for k in range(100)])
PI=16*arctan_inv(5)-4*arctan_inv(239)
Z3=Q(5,2)*alternating([Q((-1)**(n-1),n**3*comb(2*n,n)) for n in range(1,80)])
M=PI**2/3-Q(37,12); M1=4*Z3-Q(25,6)
assert M.l>I(Q(1,5)).h and M.h<I(Q(1,4)).l
assert M1.l>0 and M1.h<I(1).l
@lru_cache(maxsize=200000)
def exp_point(x):
    assert 0<=x<=16*S
    y=I(x,x,True)/32
    term=I(1);total=term
    for k in range(1,49):
        term=-term*y/k;total+=term
    rem=term*y/49
    total=total.widen(rem)
    return total**32
def exp_neg(x):
    assert x.l>=0 and x.h<=16*S
    return I(exp_point(x.h).l, exp_point(x.l).h,True)
N=40
CS=[];DS=[];a=I(0);b=I(0)
for n in range(1,N+1):
    a+=I(Q(1,n*n));b+=I(Q(1,n**3))
    CS.append(M+2+2*a+(Q(13,12) if n>=2 else 0))
    DS.append(-M1-Q(25,3)+4*b+(Q(25,6) if n>=2 else 0))
ABC=[]
for n,(c,d) in enumerate(zip(CS,DS),1):
    A=Q(n**3,6);B=-n**3-Q(3*n*n,2);C=n**3*c+6*n*n+3*n;D=n**3*d-3*n*n*c-6*n-1
    ABC.append((I(A),I(B),C,D))
def qjet(lo,hi,order=2):
    assert 1<=lo<=hi<=15
    t=I(lo,hi);z=exp_neg(t);e=I(1);inv=t.recip();inv2=inv**2;inv3=inv2*inv
    total=[I(0) for _ in range(order+1)]
    for n,(A,B,C,D) in enumerate(ABC,1):
        k=n-1
        h=A*t*t+B*t+C+D*inv
        total[0]+=e*h
        if order:
            hp=2*A*t+B-D*inv2;total[1]+=e*(hp-k*h)
        if order>=2:
            hpp=2*A+2*D*inv3;total[2]+=e*(hpp-2*k*hp+k*k*h)
        e*=z
    assert z.h<I(Q(3,8)).l
    assert Q(N+2,N+1)**5*Q(3,8)<Q(1,2)
    for j in range(order+1):total[j]=total[j].widen(240*(N+1)**(3+j)*e)
    return total
def cover(lo,hi,pred,label,order=2):
    todo=[(Q(lo),Q(hi))];n=0
    while todo:
        l,h=todo.pop();jet=qjet(l,h,order)
        if pred(jet):n+=1;continue
        assert h-l>Q(1,2**24),(label,l,h,jet)
        m=(l+h)/2;todo.extend(((l,m),(m,h)))
    print(label,n,'closed cells',flush=True)
def main():
    print('M,M1',M,M1,flush=True)
    cover(1,Q(27,4),lambda x:(x[0]-Q(33,100)).neg(),'q<0.33 below 6.75',0)
    def logconc(x):
        q,qp,qpp=x
        return q.pos() and (q*qpp-qp**2).neg()
    cover(3,Q(33,8),logconc,'early q positive and log-concave')
    cover(Q(27,4),15,lambda x:logconc(x) and x[1].pos(),'late q positive increasing and log-concave')
    C=M+13;B=M1+3*M+Q(70,3)
    assert C.h<I(Q(53,4)).l and B.h<I(25).l and C.l>I(13).h
    assert Q(225,400)+Q(53,12)-Q(25,4)+Q(250,225)+Q(625,15**4)<0
    z=exp_neg(I(15)); assert z.h<I(Q(1,3000000)).l
    err=(8*15**2+16*15+Q(8,3))*z+256*15**2*z**2
    assert (err-Q(1,400)).neg()
    print('analytic tail scalar checks PASS',flush=True)
if __name__=='__main__':main()
