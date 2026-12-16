#!/usr/bin/env python3
"""Exact rational certificate of a T_2(Ai) zero, no numerical special functions."""
from fractions import Fraction as Q
from math import factorial

def gamma_integral(k):
    # Integral x^k exp(-x^3) dx on [0,infinity).
    # Odd/even Taylor polynomials enclose exp(-x^3) on [0,4].
    def poly(N):
        return sum((Q((-1)**j*4**(3*j+k+1),factorial(j)*(3*j+k+1)) for j in range(N+1)),Q(0))
    lo=poly(399);hi=poly(400)
    tail=Q(1,2**64)*(Q(1,48) if k==0 else Q(4,48)+Q(1,48**2))
    assert 0<lo<hi
    return lo,hi+tail

g0lo,g0hi=gamma_integral(0);g1lo,g1hi=gamma_integral(1)
cubelo=Q(1442249570307,10**12);cubehi=Q(1442249570308,10**12)
assert cubelo**3<3<cubehi**3
qlo=-cubehi*g1hi/g0lo;qhi=-cubelo*g1lo/g0hi
q=Q(-729011133,10**9);err=Q(1,10**9)
assert q-err<qlo<qhi<q+err

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,s):return (a[0]*s,a[1]*s)
def sub(a,b):return add(a,scale(b,-1))
def norm1(a):return abs(a[0])+abs(a[1])
def norm2(a):return a[0]**2+a[1]**2
z=(Q(-279,100),Q(-547,500));r=Q(1,1000)
assert norm2(z)<(3-r)**2
N=80
# For |q|<=1, bound absolute coefficient series by majorant a0=a1=1,a2=0.
a=[Q(1),q,Q(0)];b=[Q(1),Q(1),Q(0)];d=[Q(0),Q(1),Q(0)]
for j in range(3,N+4):
    den=j*(j-1)
    a.append(a[j-3]/den);b.append(b[j-3]/den);d.append(d[j-3]/den)
powz=[(Q(1),Q(0))]
for j in range(1,N+1):powz.append(mul(powz[-1],z))
f=(Q(0),Q(0));g=f
for j in range(N+1):
    f=add(f,scale(powz[j],a[j]))
    if j:g=add(g,scale(powz[j-1],j*a[j]))
# For k>=81, ratios along each residue class <=1/2 for f and f' at radius 3.
assert Q(27,(N+4)*(N+3))<Q(1,2)
assert Q(27,(N+3)*(N+1))<Q(1,2)
tailf=2*sum(b[j]*3**j for j in range(N+1,N+4))
tailg=2*sum(j*b[j]*3**(j-1) for j in range(N+1,N+4))
Ef=tailf+err*sum(d[j]*3**j for j in range(N+1))
Eg=tailg+err*sum(j*d[j]*3**(j-1) for j in range(1,N+1))
assert Ef<Q(1,10**6) and Eg<Q(1,10**6)
assert norm2(f)>(Q(37,10)+Ef)**2 and norm2(f)<(4-Ef)**2
assert norm2(g)<(7-Eg)**2
T=sub(mul(z,mul(f,f)),mul(g,g))
ET=3*Ef*(2*norm1(f)+Ef)+Eg*(2*norm1(g)+Eg)
assert norm2(T)<(Q(63,10000)-ET)**2 and ET<Q(63,10000)
# On disk of radius r, sup max(|f|,|f'|)<8 via M <= 7+3rM.
assert Q(7)/(1-3*r)<8
# T2'=f^2, T2''=2ff'; Rouche against f(z0)^2(z-z0).
assert Q(63,10000)+64*r*r < Q(37,10)**2*r
# Turning deficit c = 2^(2/3)*(sqrt(3)/2*(-Re w)+Im(w)/2) on this lower disk.
S=Q(173205081,10**8);A=Q(158740106,10**8)
assert S*S>3 and A**3>4
upper=A*(S*(Q(279,100)+r)+(-Q(547,500)+r))/2
assert upper<Q(297,100)
Sl=Q(173205080,10**8);Al=Q(158740105,10**8)
assert Sl*Sl<3 and Al**3<4
lower=Al*(Sl*(Q(279,100)-r)+(-Q(547,500)-r))/2
assert lower>Q(296,100)
print('PASS: one T_2(Ai) zero in D(-2.79-1.094i,0.001), turning deficit in (2.96,2.97)')
print('q error',float(err),'f/g enclosure errors',float(Ef),float(Eg),'|T(center)|',float(norm2(T))**.5,'c bound',float(lower),float(upper))
