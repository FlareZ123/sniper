#!/usr/bin/env python3
"""Exact Rouche root witnesses for low-energy domination graph kernels."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb

WITNESSES={
 (1,1):(-2233,793), (1,2):(-2529,743), (1,3):(-2795,611),
 (1,4):(-457,759), (2,2):(-2815,788), (2,3):(-3074,754),
 (2,4):(-527,756), (3,3):(-3328,794),
 (1,1,1):(-1781,914), (1,1,2):(-1957,899),
 (1,1,3):(-2066,864), (1,1,4):(-2130,832),
 (1,2,2):(-2161,902), (1,2,3):(-2299,870),
 (1,2,4):(-2386,830), (1,3,3):(-2472,834),
 (2,2,2):(-2369,946), (2,2,3):(-2522,938),
 (1,1,1,1):(-1500,866), (1,1,1,2):(-1624,872),
 (1,1,1,3):(-1694,873), (1,1,1,4):(-1736,878),
 (1,1,2,2):(-1761,878), (1,1,2,3):(-1842,874),
 (1,2,2,2):(-1915,894),
 (1,1,1,1,1):(-2373,830), (1,1,1,1,2):(-2509,808),
 (1,1,1,1,3):(-1470,816), (1,1,1,2,2):(-1522,814),
 (1,1,1,1,1,1):(-2109,934), (1,1,1,1,1,2):(-2213,923),
 (1,1,1,1,1,1,1):(-1897,956),
}
def mul(p,q):
 r=[0]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):r[i+j]+=a*b
 return r
def A(l):
 p=[comb(l,i) for i in range(l+1)];p[l-1]+=1;return p
def kernel(ls):
 p=[1,1]
 for l in ls:p=mul(p,A(l))
 p[sum(l-1 for l in ls)]-=1
 return p
def cadd(a,b):return a[0]+b[0],a[1]+b[1]
def cmul(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def cscale(a,s):return a[0]*s,a[1]*s
def disk(p,center,r=F(1,100)):
 c=tuple(F(v,1000) for v in center);n=len(p)-1
 powers=[(F(1),F(0))]
 for _ in range(n):powers.append(cmul(powers[-1],c))
 b=[]
 for j in range(n+1):
  z=(F(0),F(0))
  for k in range(j,n+1):z=cadd(z,cscale(powers[k-j],p[k]*comb(k,j)))
  b.append(z)
 upper=lambda z:abs(z[0])+abs(z[1])
 lower=lambda z:max(abs(z[0]),abs(z[1]))
 assert lower(b[1])*r>upper(b[0])+sum(upper(b[j])*r**j for j in range(2,n+1)),(p,center)
 assert c[1]-r>F(1,2),(p,center)
 return True
def verify():
 a=F(3147899,1000000);b=F(3147900,1000000)
 p=lambda x:x**3-4*x*x+3*x-1
 j=lambda x:(3*x*x-8*x-4)/2
 assert 3<a<b<4 and p(a)<0<p(b)
 assert 0<j(a)<j(b)<F(273,1000)
 assert 14*F(273,1000)<4 and 18*F(273,1000)<6
 assert 3*(18*F(273,1000)-4)<3
 assert 3*(18*F(273,1000)-2)<9
 disk(A(4),(-460,633));disk(A(5),(-500,866))
 cases={ls for k in range(2,8) for ls in combinations_with_replacement(range(1,5),k)
        if sum(ls)<=7 and sum(max(l-2,0) for l in ls)<=2}
 assert cases==set(WITNESSES) and len(cases)==32
 for ls in sorted(cases):disk(kernel(ls),WITNESSES[ls])
 print('PASS: sharp energy, 32 one-unsupported-vertex kernels and 2 high-leaf stars; exact disks; J_star<273/1000',flush=True)
if __name__=='__main__':verify()
