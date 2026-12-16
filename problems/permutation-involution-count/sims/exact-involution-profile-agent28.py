#!/usr/bin/env python3
"""Exact arithmetic certificate for the degree-dependent involution profiles.
Run in the sims directory, with sharp-upper-natural-agent28.py present.
No floating point or unbounded group enumeration.
"""
from fractions import Fraction as F
from math import isqrt
from importlib.machinery import SourceFileLoader
from pathlib import Path
base=SourceFileLoader("natural",str(Path(__file__).with_name("sharp-upper-natural-agent28.py"))).load_module()
D4=F(9,2)

def g(n):
    q,r=divmod(n,4)
    if r==1 and q:
        return 6*D4**(q-1)
    return D4**q*(1,1,2,3)[r]

def h(n):
    if n==1: return F(1)
    q,r=divmod(n,4)
    if r==1: return F(169,30)*D4**(q-1)
    if r==3: return F(8,3)*D4**q
    return g(n)

def below_exp(value,n,factor):
    return (value/factor)**4<=D4**n

def above_exp(value,n,factor):
    return (value/factor)**4>=D4**n

def ratio_constants():
    for n in range(2,6):
        assert above_exp(g(n),n,F(9,10))
        assert below_exp(g(n),n,F(1))
    for n in (3,5):
        assert above_exp(h(n),n,F(17,20))
        assert below_exp(g(n),n,F(243,250))
    assert F(24,25)**2*F(243,250)**3<F(17,20)
    assert F(243,250)**7<F(17,20)
    z=F(414,1000)
    assert (1+z)**2<2
    for b in range(7,11):
        assert 5**(b-1)<(F(9,10)*z*g(b))**6
    assert 5**4<D4**6
    X5,X6=F(32,5),F(93,10)
    assert 7<(X5*z)**2 and 5**5<(X6*z)**6
    assert (6+F(8,3))**2/2<g(10)
    for b,X,lo in ((5,X5,3),(6,X6,2)):
        for k in range(lo,lo+4):
            assert X**k<g(b*k)
        assert X**4<D4**b
    assert 6**3*F(49,54)<h(15)
    for k in (5,7):
        assert 6*X5**(k-1)<h(5*k)
    for m in (1,3,5,7,9):
        for e in (0,2,4,6,8):
            assert h(m)*g(e)<=h(m+e)
    # Sole rounded-weight GAP exception: five D10 reflections with s=2,
    # exact upper weight squared 1/2.
    assert 2**5*F(5,2)**2/5==40<g(10)
    print("PASS profile constants and large-block inequalities")

def small_top():
    count=0
    equal=[]
    for b,cut in ((2,12),(3,5),(4,3)):
        for k in range(2,cut+1):
            for kind,d,e in base.states(k,b):
                order=2**d*3**e*len(base.masks(k,kind))
                if b==2:
                    fun=lambda s:base.binary(k,kind,s)
                elif e==1:
                    fun=lambda s:base.line(k,b,d,kind,s)
                else:
                    fun=lambda s:base.general(k,b,d,e,kind,s)
                for c in base.tops(k):
                    q,ms=base.top(k,c)
                    num=sum(m*fun(s) for s,m in ms)
                    sq=F(num*num,order*q)
                    assert sq<=g(b*k),(b,k,kind,d,e,c,sq)
                    if sq==g(b*k):
                        equal.append((b,k,kind,d,e,c))
                    if b*k%2 and c in ("S","A"):
                        assert sq<h(b*k),(b,k,kind,d,e,c,sq)
                    count+=1
    assert equal==[(2,2,"full",0,0,"S"),(3,3,"zero",0,2,"odd"),(4,2,"full",3,0,"S")]
    print("PASS",count,"small-top profile inequalities, equality candidates",equal)

def natural_seeds():
    for n in range(2,12):
        for c in base.tops(n):
            q,ms=base.top(n,c)
            sq=F(sum(m for s,m in ms)**2,q)
            assert sq<=g(n)
            if n>3: assert sq<g(n)
            if n%2 and c in ("S","A"):
                assert sq<=h(n)
                if n>5: assert sq<h(n)
            if n>=10:
                assert below_exp(sq,n,F(17,20))
    for b,a,z,cut in ((2,F(2),F(71,100),12),
                       (3,F(3),F(58,100),5),
                       (4,F(9,2),F(1,2),3)):
        assert (1-z)**2*(cut+4)>=1
        for k in range(cut+1,cut+4):
            for c in base.tops(k):
                q,ms=base.top(k,c)
                sq=sum(m*z**s for s,m in ms)**2*a**k/q
                assert sq<g(b*k)
                if k>=cut+2:
                    assert below_exp(sq,b*k,F(9,10))
                    if b==3: assert below_exp(sq,b*k,F(17,20))
    print("PASS natural primitive and large natural-top recurrence seeds")

def motion_and_partition():
    P=[1]+[0]*299
    for j in range(1,len(P)):
        for n in range(j,len(P)):
            P[n]+=P[n-j]
    for n in range(11,300):
        assert P[n]<g(n)
        if n>=13 and n%2:
            assert P[n]<h(n)
    S=10**10
    def sqrthi(x):
        x=F(x)
        return F(isqrt((x.numerator*S*S)//x.denominator)+1,S)
    count=0
    for b,a,z,cut in ((2,F(2),F(71,100),126),
                       (3,F(3),F(58,100),72),
                       (4,F(9,2),F(1,2),60)):
        for k in range(cut+1,300):
            w=z**max(2,(k+5)//6)*sqrthi(P[k])+sqrthi(F(1,k))
            sq=w*w*a**k
            assert sq<g(b*k),(b,k)
            if b==3 and k%2:
                assert sq<h(b*k),(b,k)
            count+=1
    print("PASS",count,"strict motion-profile inequalities and partition bounds")

if __name__=="__main__":
    ratio_constants()
    small_top()
    natural_seeds()
    motion_and_partition()
