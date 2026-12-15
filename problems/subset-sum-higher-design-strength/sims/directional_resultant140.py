"""Exact auxiliary diagnostics for the A140 directional resultant theorem."""
from fractions import Fraction as F
from itertools import product

def add(a,b):
    c=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def scale(a,k): return [x*k for x in a]

b=[0,F(1,2),-F(1,2),F(3,2),-F(23,4)]
f=add(add([0,-1,F(1,2)],mul([2,-4],b)),scale(mul(b,b),10))
assert f==[0,0,0,0,0,-F(99,2),80,-F(345,2),F(2645,8)]
assert sum(abs(c)*F(1,50)**(i-5) for i,c in enumerate(f[5:],5))<52

# Polynomial identities on artificial integer profiles, not a scalar-survivor scan.
count=0
for r,ell,e,j,Q in product(range(1,17),range(1,7),range(1,6),range(1,8),range(1,13)):
    s=e*j
    FF=r*r-ell*Q
    a=FF-s*(r-ell)
    M=8*r-ell-2*s
    T0=2*s*s-8*e*s+8*a
    G=(ell+2*s)**2-64*e*s
    R0=(s*(2*s-e)+a)**2-49*e*s**3
    assert 8*(FF-e*s)-s*M==T0-7*s*ell
    assert G==64*(r*r-e*s)-M*(8*r+ell+2*s)
    assert 64*R0==(7*s)**2*G+(T0-7*s*ell)*(T0+7*s*ell+28*s*s)
    count+=1

rows=[]
for m in (1,2,3):
    j=m*m
    a0=j*(7*m-2*j+1)
    A=F(3*j,a0)
    B1=-F(j,a0)*(j-F(1,2))-F(23,6)
    C,L,H=4-2*j,2*j-1,2*j-8*m
    J0=7*C/A
    mismatch=J0*B1-7*C*H-7*L/A
    assert 3*J0==int(3*J0)
    assert abs(mismatch)>30
    rows.append((j,a0,J0,mismatch))
assert rows==[(1,6,28,-F(119,3)),(4,28,-F(196,3),-F(497,9)),(9,36,-F(392,3),F(287,9))]
for m in range(4,101):
    assert 7*m-2*m*m+1<0

# Exact constant margins used in the uniform analytic inequalities.
z=F(99,100)
assert F(11,8)-F(25,3*16)>F(4,5)
assert F(4,5)*F(1,7)>F(1,10)
assert F(25,2)*F(1,4)<4
assert 10/z**2<11
assert F(300,27)<12
assert 300*100/z**4<32000
assert (90+F(36,10)+9)/z<120
assert 600/z**2<620
assert F(23,2)*10*3*100/(100*z**3)<360
assert F(100,200)/z<1
assert 11+12+32000+120+620+360+1<100000
assert F(1,4)*(F(17,2)+115+1000)<300
assert F(3000,1)/F(3,7)==7000
assert F(1,4)*(100000+F(23,2)*7000)<50000
assert 7*14*7000+7*14*10*10+7*18*100/z<1000000
assert 131*9+7*17*7000+7*(17*8+72)*10+F(7*72*8*10,100)+131*(F(9*10,100)+F(36*10,10000))<1000000
assert 131*50000+1000000<8000000
assert 8000000<30*4000000
assert 2*158**2<15**4
assert 82**2*912<10**7
assert 4*61952<10**7
assert 2*16000000**2<5000**4
assert F(27,2)*5000<70000
print(f"PASS: {count} artificial integer profiles; exact polynomial, mismatch table {rows}, and rational constant margins")
