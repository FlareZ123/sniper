"""Exact rational guards and finite frontier for the Sonin real-rootedness theorem."""
from fractions import Fraction as F
from math import gcd

for P, U in [(F(49,48),F(17,10)),(F(4,3),F(11,6))]:
    l=1-5*P/12-P*P/144
    u=F(1,2)+P/12
    dl=3*l/2-2*P*(F(1,3)+P/48)
    du=3*u/2-1+P/3
    assert l>0 and dl<=du
    if P==F(49,48):
        assert dl>0
        assert F(13,16)*8*l*l+2*dl*dl>F(17,8)
    assert 8*u*u+F(32,13)*max(dl*dl,du*du)<U*U
    assert 8*u*u<U*U
assert F(3,2)-F(7,16)*4+F(11,384)*16>0
assert -F(7,16)+F(22,384)*4<0
assert F(8,5)**6>16
assert (2*F(17,10)*F(8,5))**2<32
assert F(3,5)**2>F(1,3)
pi=F(157,50)
assert F(7,15)+5/(3*pi*pi)<F(16,25)
x=F(9,25)*pi
assert x-x**3/6+x**5/120-x**7/5040>F(9,10)
assert F(17,8)/(1+3/(pi*pi)+F(19,81))>F(49,36)
assert F(99,35)**2>8
for D,T in [(F(51,35),F(19,100)),(F(11,7),F(2,11))]:
    assert D*F(99,35)*T/(1-T)<1

def cert(a,c):
    M=a*c*(a*a-c*c)
    B=F(2,a+c)
    T=F(2,11) if c==1 else F(19,100)
    if c>=2 and F(1024,M)<=T**3:
        return 0
    H=F(0)
    for R in range(1,10):
        H+=F(1,R)
        d=T-B*(H-(F(2,5) if c==1 else 0))
        if d>0 and F(432,M*R)<=d**3:
            return R
    return None

frontier=[]
table=[]
for c in range(1,30):
    a0=c+1
    while cert(a0,c) is None:
        a0+=1
    pairs=[(a,c) for a in range(c+1,a0) if gcd(a,c)==1]
    frontier.extend(pairs)
    table.append((c,a0,cert(a0,c),len(pairs)))
assert cert(31,30)==5
assert len(frontier)==248
assert max(a for a,c in frontier)==44
assert max(c for a,c in frontier)==29
assert max(a*c for a,c in frontier)==870
print(table)
print("248 primitive pairs; max a=44, c=29, ac=870. All exact guards PASS.")
