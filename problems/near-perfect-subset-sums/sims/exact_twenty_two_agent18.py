#!/usr/bin/env python3
"""Exact effective-radius-22 sieve; imports Agent52's pinned prime digit lift."""
from math import comb,isqrt,gcd
from fractions import Fraction as F
from prime_quotient_digit_lift_agent52 import moment_initial,digit_lift
R=22
primes=[p for p in range(2,8467) if all(p%d for d in range(2,isqrt(p)+1))]
def smooth(m):
 h=m
 for p in primes:
  if p>R:break
  while h%p==0:h//=p
 return m//h
def order(g,p):
 x=g;n=1
 while x!=1:x=x*g%p;n+=1
 return n
def root2(m):
 for b in range(m//2+1):
  x=m-2*b;u0=1;u1=x
  for k in range(1,R):u0,u1=u1,x*u1-k*(m-k+1)*u0
  if u1==0:return True
 return False
def cutoff():
 U=92;a,b=1,U
 for n in range(1,R):
  a,b=b,(U+n)*b-2*U*n*a
  assert b>0
 k=R-1;maxm=U*U+2;bound=comb(U+k-1,k)**2
 can=[]
 for m in range(2*R,maxm+1):
  if m<4*k:can.append(m);continue
  C=comb(m,k)
  betaC=F(4*k*C,m)+sum(F(4**d*comb(m,2*d-R)*comb(m-2*d,k-d),comb(2*d,2*d-R)) for d in range(R//2+1,k+1))
  if C-betaC<=bound:can.append(m)
 assert can==list(range(44,1224))
 print('Newton/packing',U,len(can),max(can),flush=True);return can
def resonance(m):
 for p in primes:
  if p>m:break
  if p<=R or m%p!=1:continue
  c=m//p
  if not 1<=c<=min(p-2,R//2):continue
  L=order(R*pow(R-1,-1,p)%p,p);d=(p-1)//L
  if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):return p
def first(m,p,d):
 return next((k for k in range(1,p) if sum((-1)**l*comb(m//d,l)*pow(R-l*d,k-1,p) for l in range(R//d+1))%p==0),p)
def scalar_first(m,p):
 j=m%p
 return next((k for k in range(j+1,p-1) if sum((-1)**l*comb(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p==0),p-1)
def check_mixed(m,p,t,method,A,B):
 N=comb(m,R);c,j=divmod(m,p);M=m//t
 assert p in primes and p>R and N%p==0 and N%(p*p)!=0 and 1<=c<p and 1<=j<R
 assert t>1 and gcd(R,t)==1 and m%t==0 and N%t==0 and gcd(p,t)==1
 ds=[d for d in range(2,t+1) if t%d==0]
 assert all(any(d%l==0 and comb(m//d-1,R//d)%l for l in primes if l<=d) for d in ds)
 assert A==scalar_first(m,p) and B==min(first(m,p,d) for d in ds)
 assert B==p or (M<p and B>=2*M)
 if method=='sparse':
  K=M+j-1;assert K<p-1 and A>K
 else:
  assert method=='weighted' and A==p-1 and c+j<p and (j==1 or 2*j*m<t*p*(p-j)) and t*(p-j)*(c*pow(t,-1,p)%p)>m
 print('mixed exclusion',m,p,t,method,A,B,flush=True)
def main():
 can=cutoff();c2=[]
 for m in can:
  N=comb(m,R);d=smooth(m)
  if d<m and (d<=R//2 or any(smooth(m-j)!=m-j for j in range(1,R))):continue
  if N%2==0 and not root2(m):continue
  c2.append(m)
 assert c2==[44,54,55,57,63,95,119,126,150,182,190,247,255,286,342,343,350,351,374,375,510,567,630,663,702,726,735,798,855,918,950,990,1014,1078,1183,1215]
 print('smoothness/order-two',len(c2),c2,flush=True)
 c3=[m for m in c2 if not resonance(m)]
 assert c3==[44,55,57,63,126,190,247,255,286,342,343,351,375,630,663,726,855,950,990]
 print('resonance',len(c3),c3,flush=True)
 rows=[(57,23,19,'sparse',22,11),(126,59,7,'sparse',35,59),(190,29,19,'sparse',28,29),(247,23,247,'sparse',22,7),(255,61,17,'sparse',41,61),(286,71,13,'sparse',46,71),(342,107,19,'sparse',106,104),(343,31,343,'sparse',11,12),(351,31,27,'sparse',30,31),(375,23,375,'sparse',22,9),(630,103,7,'sparse',102,103),(663,31,221,'sparse',30,7),(726,179,3,'weighted',178,179),(855,53,19,'sparse',52,53),(950,41,475,'sparse',40,6)]
 for row in rows:check_mixed(*row)
 rem=sorted(set(c3)-{row[0] for row in rows});assert rem==[44,55,63,990]
 assert rem[0]==2*R and R%2==0 and R.bit_count()>1 # Agent35's analytic theorem
 for m,q,expected in [(55,3,[1,1,1,0]),(63,5,[0]),(990,7,[0])]:
  assert comb(m,R)%q==0
  ini=moment_initial(m,R,q);sols,stats=digit_lift(m,R,q,initial=ini)
  assert not sols and stats==expected
 print('PASS: all effective radius 22 sizes excluded',flush=True)
if __name__=='__main__':main()
