#!/usr/bin/env python3
"""Exact certificates for Davidson degree-ten and degree-fourteen partial bounds."""
from fractions import Fraction
from math import comb, isqrt

# v = numerator/denominator, u=1/2+v. A means v[n+m]=-v[n]; P means v[n+m]=v[n].
# C gives u directly modulo three. All are checked on complete periods.
NONINTEGER = {
 (-16,-27): ('A',4244798,[-21015,-21015,-88157,7015,-47091,47091,-7015,88157]),
 (-16,19): ('A',1038782,[-139879,-139879,-106833,-60237,-22803,22803,60237,106833]),
 (-4,-10): ('A',62462,[-2143,-2143,-4211,-899,-1719,1719,899,4211]),
 (-4,2): ('C',3,[1,1,1,2,1,2,2,2,1,2]),
 (-1,-6): ('A',2462,[-79,-79,-213,-85,-257,257,85,213]),
 (-1,-2): ('P',122,[5,13,5,19,19]),
 (0,-4): ('A',898,[121,121,31,7,-89,89,-7,-31]),
 (0,-5): ('A',34,[3,-1,1,-3,5,1,1,5]),
 (0,-3): ('A',706,[91,91,19,-37,-87,87,37,-19]),
 (1,-5): ('A',34,[5,3,1,1,3,5,-1,1]),
 (1,-3): ('A',706,[87,87,-37,-19,91,-91,19,37]),
 (3,-8): ('A',13726,[1387,1979,1979,1387,1795,-491,491,-1795]),
 (3,0): ('A',926,[75,75,-53,107,35,-35,-107,53]),
 (8,-15): ('A',317246,[35385,35385,26827,13807,7005,-7005,-13807,-26827]),
 (8,7): ('A',5694334,[400171,91765,287999,843391,-574981,553591,-251731,251731,-553591,574981,-843391,-287999,-91765,-400171,-440427,-440427]),
 (25,-39): ('A',17518142,[846919,846919,640169,343621,151459,-151459,-343621,-640169]),
 (25,31): ('A',6761662,[759,759,130149,-56639,96579,-96579,56639,-130149]),
}
MONIC = {
 (-4,-8): ('A',31774,[569,161,-1563,-1563,161,569,-911,911]),
 (-4,4): ('A',1438,[39,-67,67,-39,-177,-239,-239,-177]),
 (1,-3): ('A',94,[-9,11,-5,21,21,-5,11,-9]),
 (1,-1): ('A',158,[-15,9,27,27,9,-15,-29,29]),
 (25,-37): ('A',305218,[6903,6687,2325,2325,6687,6903,2909,-2909]),
 (25,33): ('A',8971486,[-39979,-49011,97235,97235,-49011,-39979,108163,-108163]),
}

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b): c[i+j]+=x*y
 return c

def trace(P,Q,s=1):
 F=mul(P,Q); F[0]+=s
 r=len(F)-1; a=[0]*(2*r+1)
 for k,b in enumerate(F):
  for j in range(k+1): a[r-k+2*j]+=b*comb(k,j)
 assert sum(a)==s and a==a[::-1]
 return a

def survivors(bound,shift,norms):
 out=set()
 for c in range(-bound+1,bound):
  A=1-4*c
  for N in norms:
   w=A*A-N
   if w>=0 and w%8==0 and isqrt(w//8)**2==w//8:
    z=isqrt(w//8);out.update({(c,z-shift),(c,-z-shift)})
 return out

def character(a,cert,k):
 kind,D,x=cert
 if kind=='C':u=[Fraction(t,D) for t in x]
 else:
  v=[Fraction(t,D) for t in x]
  if kind=='A':v=v+[-t for t in v]
  else:assert kind=='P'
  u=[Fraction(1,2)+t for t in v]
 assert all(Fraction(1,k)<=t<=1-Fraction(1,k) for t in u)
 assert all(sum(a[j]*u[(i+j)%len(u)] for j in range(len(a))).denominator==1 for i in range(len(u)))
 return len(u)

def phi5_mod2(a):
 r=[x%2 for x in a]
 for i in range(len(r)-1,3,-1):
  if r[i]:
   for j in range(i-4,i+1):r[j]^=1
 assert not any(r)
 # explicit homomorphism to a 4-color target: F_2^4 -> F_2^2,
 # images of 1,z,z^2,z^3,z^4 are all nonzero and sum to zero.
 w=[1,1,1,2,3]
 assert all(w) and (w[0]^w[1]^w[2]^w[3]^w[4])==0

if __name__=='__main__':
 P0=[0,-4,0,1];P1=[0,4,0,-5,0,1]
 assert survivors(40,4,[1,-7])==set(NONINTEGER)
 n=sum(character(trace(P0,[d,c,2]),cert,3) for (c,d),cert in NONINTEGER.items())
 assert survivors(30,2,[1])==set(MONIC)|{(0,-2)}
 m=sum(character(trace(P1,[d,c,1]),cert,4) for (c,d),cert in MONIC.items())
 phi5_mod2(trace(P1,[-2,0,1]))
 pairs={(s,c) for s in (-1,1) for c in range(-3,4) if (s-4)**2-8*c*c==1}
 assert pairs=={(1,-1),(1,1)}
 for s,c in pairs:phi5_mod2(trace(P1,[c,1],s))
 print(f'PASS: 17 noninteger cases ({n} cyclic shifts), 6 monic degree-14 cases ({m} shifts), 3 cyclotomic-mod-2 cases.')
