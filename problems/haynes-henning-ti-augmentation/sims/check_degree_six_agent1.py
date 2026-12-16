"""Independent exact scalar check of the degree-six TI bound."""
from fractions import Fraction as F
from math import prod

p, q, kappa = F(1,6), F(1,5), F(99,25000)
f = p**6+(1-p)**6/2
a = (q-p)*((1-q)**5/2-q**5-F(1,8))
s, z = kappa-(f-p), p/2-q*q-kappa
assert (a,s,z)==(F(321,250000),F(306787,97200000),F(2953,75000))
assert s*106>F(1,3) and z*9>F(1,3)
for h in range(7):
    l=6-h
    gain=(q**h*p**l+(1-q)**h*((1-p)**l-1+l*p)/2)/(7*l) if l>=2 else F(0)
    assert a*h+gain>=kappa
def fall6(x):
    return prod(range(x-5,x+1)) if x>=6 else 0
count = group = fixed = 0
for n in range(12,318):
    k,r=divmod(n,6)
    for b in range(2*k+1,n//2+1):
        for c in range(n-2*b+1):
            i=n-b-c
            if c==1 or i<6 or n-i<6: continue
            count+=1
            if 16200000*n<97200000*k+48600000+306787*b+3827088*c:
                group+=1
                continue
            assert r in (4,5) and b<=105 and c<=8 and k<=52
            fixed+=1
            denom=i*fall6(i)
            assert any(0<=t<=i and
                2*t*(i+c)*fall6(i)+b*i*(2*fall6(t)+fall6(i-t)) < (2*k+1)*denom
                for t in (max(0,i//6-1),i//6,i//6+1,i//6+2)), (n,b,c)
print("PASS",count,group,fixed)
