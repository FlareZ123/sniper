"""Exact rational certificate excluding p=163 (and Jensen above it)."""
from fractions import Fraction as F
from math import factorial
from scan8_tables import PI,ERR,hi
p=163
A,B,C,D=map(F,('0.06106','0.06273','0.00185','0.000214'))
def cos_bounds(r,h):
 u=h*r%p;u=min(u,p-u);x=2*PI*u/p
 v=sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(15)),F(0));e=abs(x)**30/factorial(30)+2*ERR*u/p
 return v-e,v+e
for r in range((p+1)//2):
 l1,_=cos_bounds(r,1);_,u3=cos_bounds(r,3);l5,_=cos_bounds(r,5)
 assert F(r*r,p*p)>A-B*l1+C*u3-D*l5, r
assert F(1276,100)**2<163
assert A-(B+C+D)*F(700,1276)>F(1,40)
z=F(987,1000);assert hi**2/10<z
assert 1-z/2+z*z/24-z**3/720>F(109,200)
assert 49/F(109,200)**2<165
print('PASS: 82 rational cos inequalities; exclude 163 and all primes >=167')
