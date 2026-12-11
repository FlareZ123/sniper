from fractions import Fraction
from math import lcm, gcd

s,t=2738,937080
k,B,a=s*(t+1),s*t,s-1
roots=[-69598,1369,73703]
for x in roots:
    assert x*(x-a)**2-B*x-k*(x-a)==0
w=[1/(1+Fraction(x*x,k)+Fraction((x*(x-a)-k)**2,k*B)) for x in roots]
assert w==[Fraction(72071005,274855191),Fraction(1281926808,2566663489),Fraction(33384434,140074791)]
assert sum(w)==1
L=lcm(*(x.denominator for x in w))
K=k*B*B
rows=[(L//gcd(L,1+k+k*B+K//R),R) for R in range(2,t+2) if K%R==0]
assert len(rows)==1311 and min(rows)==(46691597,22784)
assert min(rows)[0]>t
print("k,B,K,weights,L,divisors,min:",k,B,K,w,L,len(rows),min(rows))
