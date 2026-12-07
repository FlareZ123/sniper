"""Exact integer polynomial arithmetic for the degree-13 Bonferroni theorem."""
from math import comb
from fractions import Fraction
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c
def scale(a,k): return [k*x for x in a]
def sub(a,b): return add(a,scale(b,-1))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def product(*xs):
    a=[1]
    for b in xs: a=mul(a,b)
    return a
def mon(i): return [0]*i+[1]
def shift(a,k):
    return [sum(c*comb(i,j)*k**(i-j) for i,c in enumerate(a) if i>=j) for j in range(len(a))]
one=[1]; x=mon(1); Q=mon(13); P=[1,0,1,0,1]; P4=[1]*4
Q2=mul(Q,Q); M=add(add(mul(Q2,Q2),Q2),one)
T=mul(P,[1]*10); h1=product(mon(4),sub(mon(4),one),add(x,one)); n=mul(P,h1)
h2=mul(mon(4),add(x,one)); hp=mul([1,1,1],P4)
C=add(mul(mon(2),h2),mul(add(x,one),mon(4)))
l=sub(sub(Q,mon(2)),mul(add(x,one),mon(3)))
d=sub(mul(sub(l,one),sub(l,one)),mul(P,Q))
assert all(c>=0 for c in shift(sub(l,[2]),43))
assert all(c>=0 for c in shift(d,43)) and shift(d,43)[0]>0
S1=add(mul(T,add(mul(add(Q,one),Q2),one)),mul(P,add(Q2,one)))
a=scale(sub(M,S1),750)
b=scale(product(n,sub(n,h1),d),60)
c=scale(product(Q,n,sub(n,one),sub(n,[2])),4)
j=add(add(mul(n,sub(n,one)),scale(product(n,h1,P4),3)),scale(product(n,C,hp),3))
N=sub(add(a,b),scale(add(c,product(j,add(Q,one),add(Q,one))),8))
assert len(N)==53 and N[-3:]==[-1704,-790,20]
assert max(map(abs,N[:-3]))==3620
assert Fraction(20)-Fraction(790,43)-Fraction(1704,43**2)-Fraction(4000,43**2*42)>0
assert all(c>0 for c in shift(N,43))
print("PASS: positive grid bound; degree 52 numerator; all shifted coefficients positive at 43")
