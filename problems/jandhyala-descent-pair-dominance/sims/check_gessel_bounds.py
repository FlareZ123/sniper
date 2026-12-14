"""Exact rational certificate for Sections 3, 6, 7 of the all-size proof.
No float enters an inequality or an upper bound. Only standard library.
"""
from fractions import Fraction as Q
from math import comb, factorial, prod
from functools import lru_cache
from collections import Counter

A=Q(1572,1000); b=Q(247,100); eta=Q(713,1000)
c=Q(81,100); C=Q(823,1000); x=b/2
piLo=Q(314159,100000); piHi=Q(314160,100000)
assert piHi/2<A and (piHi/2)**2<b and piHi**4/(16*12)<eta**2
assert piHi**2/12<C and piHi/4<C
assert 8/piHi**2-Q(1,3**16)>c
assert ((8/piLo**2)*(1-piLo/2+piHi**2/8)+Q(1,3**11))/c<Q(665,1000)
assert ((8/piLo**2)*(1-piLo/2+piHi**2/8)+Q(1,3**8))/c<Q(67,100)

def Ns(d):
    return (A+d*b, comb(d,2)*b**2+2*d*b*A+b,
            comb(d,3)*b**3+(comb(d,2)+d*d)*b**2*A+3*d*b**2+Q(5,6)*b*A)
def I(n,d):
    if d==1: return (Q(665,1000) if n>=23 else Q(67,100))**2
    return eta**(2*d)/c**2

def exp_upper(y,k):
    return sum(y**j/factorial(j) for j in range(k+1))+y**(k+1)/factorial(k+1)/(1-y/(k+2))
for d in range(1,6):
    low=I(23,d)
    for q,N in enumerate(Ns(d),1):
        u=min(C,eta**max(0,d-q),C*N/comb(23-q,q))
        low+=u*u/c**2*x**q/factorial(q)
    assert low<Q(52,100)
low6=eta**12/c**2+sum(eta**(2*(6-q))/c**2*x**q/factorial(q) for q in (1,2,3))
assert low6<Q(52,100)
assert exp_upper(x,10)<Q(344,100)
assert x+(b/3)*(b/4)/(1-b/4)<Q(26,10)
assert exp_upper(Q(26,10),15)<14
assert (C/c)**2*x**4/24/(1-x/5)<Q(133,1000)
assert (C/c)**2*b*b/(3*23)*(Q(344,100)-1)<Q(223,1000)
f=[Q(344,100)]
for s in range(1,8):
    f.append(sum(t*b**(t+1)/Q(t+2)*f[s-t] for t in range(1,s+1))/s)
ff=lambda n,s:prod(range(n-s+1,n+1))
tail2=(sum(f[s]/ff(23,s) for s in range(2,8)) +
       sum(14*Q(4)**s/ff(23,s) for s in range(8,21)) +
       14*Q(4)**21/ff(23,21)/(1-Q(4,24)))
assert tail2/c**2<Q(71,1000)
assert Q(52,100)+Q(133,1000)+Q(223,1000)+Q(71,1000)==Q(947,1000)<1
print('Universal n >= 23: exact bound < 947/1000; all inequalities passed')

@lru_cache(None)
def parts(w,k=2):
    if w==0: return ((),)
    return tuple((j,)+p for j in range(k,w+1) for p in parts(w-j,j))
def up(v):
    y=v*1000000
    assert y>=0
    return (y.numerator+y.denominator-1)//y.denominator

for n in range(17,23):
    profiles=[]
    for w in range(2,n+1):
        for p in parts(w):
            if not any(j%2==0 for j in p): continue
            q=len(p); l=n-w+q; r=w-q
            z=factorial(n-w)*prod(j**k*factorial(k) for j,k in Counter(p).items())
            weight=Q(factorial(l)**2,factorial(n)*z)*b**r/c**2
            profiles.append((q,l,r,w==2*q,weight))
    vals=[]
    for d in range(1,n-1):
        v=up(I(n,d))
        for q,l,r,pure,weight in profiles:
            u=min(C if l>=2 else 1,eta**max(0,d-r))
            if pure and q<=3: u=min(u,C*Ns(d)[q-1]/comb(l,q))
            v+=up(weight*u*u)
        vals.append(v)
    assert max(vals)<1000000
    print(n,len(profiles),max(vals))
