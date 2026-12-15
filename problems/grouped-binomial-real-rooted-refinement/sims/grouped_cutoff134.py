"""Exact rational and integer certificates for the finite 5e10 cutoff."""
from fractions import Fraction as F
from math import factorial,prod

def padd(p,q):
    a=[F(0)]*max(len(p),len(q))
    for j,c in enumerate(p): a[j]+=c
    for j,c in enumerate(q): a[j]+=c
    return a
def pmul(p,q):
    a=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): a[i+j]+=x*y
    return a
def pfactors(xs):
    a=[F(1)]
    for x in xs: a=pmul(a,[F(1),x])
    return a

a=[F(5,4),F(3,2),F(15,8),F(2)]
r=[x**3 for x in a]
s=[x+1/x-2 for x in r]
A=[-2/x*prod((-4-y)/(x-y) for j,y in enumerate(s) if i!=j) for i,x in enumerate(s)]
for k in range(4):
    assert sum(c*x**(k+1) for c,x in zip(A,s))==-2*(-4)**k
D=pfactors(s)
num=[2*x for x in D]
for i,(c,x) in enumerate(zip(A,s)):
    num=padd(num,[c*x*y for y in pmul([F(1),F(-4)],pfactors(s[:i]+s[i+1:]))])
assert len(num)==5 and num[:4]==[0]*4 and num[4]>0
assert num[4]/4**4==2*prod(1+x/4 for x in s)
C0=1-2*sum(A)
K=1+sum(c*(x*x+x**-2-2) for c,x in zip(A,a))
W=abs(C0)+2*sum(map(abs,A))
S2=abs(C0)+sum(abs(c)*(x**4+x**-4) for c,x in zip(A,a))
assert K<F(-217,2000) and W<321 and S2<569
print("Exact Lagrange moments, derivative numerator, and weights PASS")
print("K =",K,"W =",W,"S2 =",S2)
x0=4096;Y=x0**3;T=x0*x0
N=3*50_000_000_000-1
assert T==2**24 and N>8500*T and 3*T<N
assert F(569,17000)<F(67,2000)
assert F(19,12)**3<4 and F(19,12)+F(12,19)-2>F(1,5)
assert F(32,39)>=F(4,5)
assert (F(4,5)*F(9,10))**3>F(1,4)
assert F(9,10)*32-7>=F(2,3)*32 and F(3,2)**3<4
assert F(64,5)-F(64,40)-F(1,25)-4>=F(64,10)
assert F(6*321,2**25)<F(1,100)
assert F(2,3)*F(100,99)*2**20*F(3,8)**19<F(1,128)
assert F(8,3)*2**20/F(2**96)<F(1,1000)
assert F(5,2)**8>820 and F(1,4)*F(15,16)*F(127,128)*F(23,20)>F(1,4)
assert F(41,x0*x0)<F(1,1000)
assert F(1,128)+F(1,500)<F(1,100)
assert F(11,12)**3<F(4,5)
assert 508_000*factorial(8)*8**8<T**4
assert F(11,4)**3/(1-F(3,T))<22 and F(22*11,1000)<F(1,4)
print("All exact scalar budgets for n >= 50,000,000,000 PASS.")
