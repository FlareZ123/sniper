from math import isqrt
from functools import lru_cache
from collections import Counter
F=lambda a: 1+(a+1)**2//4
T=lambda a:a*(a+1)//2
def Q(c,b):
 c=max(c,0); t,r=divmod(c,b)
 return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
@lru_cache(None)
def primes(h):return [p for p in range(3,h+1,2) if h%p==0 and prime(p)]
@lru_cache(None)
def divs(h):return sorted({d for i in range(1,isqrt(h)+1) if h%i==0 for d in (i,h//i)})
def ceildiv(x,y):return -(-x//y)
def oddUp(q):return q+(q%2==0)
def qmin(h,lo):return oddUp(lo) if h%3==0 else 6*((lo+2)//6)+3
@lru_cache(None)
def zbound(h,m,c,a):
 b=2 if h==5 and a==2 else min(h//3+1 if p==3 else h//p*isqrt(4*p-5) for p in primes(h))
 z=Q(c,(b+1)//2)
 for l in primes(h):
  if l!=3 and m<8*(l-1):continue
  e=min(c,0 if h==3 and a else 1) if l==3 else min(c,l-2)
  z=max(z,Q(c-e,(h//l+1)//2)+e)
 return z
@lru_cache(None)
def invcredit(h,a):
 D=[]
 for d in divs(h):
  if d<=1 or (1<<a)<=d//2:continue
  r=1
  while (1<<r)<=d//2:r+=1
  B=(d+1)//2
  if prime(d):B=max(B,T(r)+1)
  if r>=3:B=max(B,r+4)
  D.append(h//d*B)
 return min(D,default=h+1)
def oc(h,a):return max(F(a),T(a)+1 if prime(h) else 0,a+4 if a>=3 else 0)

from collections import Counter

def qmax(h,hi):return hi-(hi%2==0) if h%3==0 else 6*((hi-3)//6)+3

def origin(h,s,m,q):
 A=min(s,isqrt(4*min(h-1,(F(m)-1)//q)-1)-1)
 if prime(h):A=min(A,(isqrt(8*h-15)-1)//2)
 return A

def worstz(h,s,m,A):
 z=zbound(h,m,s-A,A)
 if h==5 and A==2:z=min(z,zbound(h,m,s-A,0))
 return z

def tri_exact(s,h,m):
 lo=max(1127,(s+1)**2,F(m-1)+1);hi=2*F(m)-2
 q0=qmin(h,max(9,ceildiv(lo,h)))
 if q0*h>hi:return True
 A=origin(h,s,m,q0)
 if A<1:return True
 counts['tri_exact_profiles']+=1
 if worstz(h,s,m,A)*((h+1)//2)>=T(s)+1:return True
 for a in range(1,A+1):
  B=invcredit(h,a)
  if B==h+1:continue
  z=zbound(h,m,s-a,a)
  q=qmin(h,max(q0,z+1))
  if q>min(hi//h,(F(m)-1)//F(a)):continue
  counts['tri_nonfull']+=1
  C=max(B,oc(h,a));mar=z*C-T(s)-1
  if mar<0:bad.append(('triangle',s,h,m,a,q,z,C,mar));return False
 return True

def endpoint_exact(s,h,m):
 lo=max(1127,(s+1)**2,F(m-1)+1);hi=min(2*F(m)-2,(s+2)**2-1)
 q0=qmin(h,max(9,ceildiv(lo,h)));qh=qmax(h,hi//h)
 if q0>qh:return True
 A=origin(h,s,m,q0)
 counts['end_exact_profiles']+=1
 if worstz(h,s,m,A)>=qh:return True
 for a in range(A+1):
  z=zbound(h,m,s-a,a);qhi=qmax(h,min(qh,(F(m)-1)//F(a)))
  if qhi<q0 or z>=qhi:continue
  counts['end_nonfull']+=1
  if 2*z<qhi+2:bad.append(('overlap',s,h,m,a,qhi,z));return False
  k=s+1;M=k*k+k+1
  if k%2==1 and M%h==0 and lo<=M<=hi and q0<=M//h<=qhi and M//h>=13 and z<M//h:bad.append(('fulldirection',s,h,m,a,M//h,z));return False
 return True

counts=Counter();bad=[]
for mode,s0 in [('tri',22),('end',32)]:
 for s in range(s0,100):
  m0=2*s+(-1 if mode=='tri' else 1);m1=2*s+3
  lo=max(1127,(s+1)**2,F(m0-1)+1);hi=2*F(m1)-2
  if mode=='end':hi=min(hi,(s+2)**2-1)
  for h in range(5,min(6*(s+2)-1,hi//9)+1,2):
   q0=qmin(h,max(9,ceildiv(lo,h)));qh=qmax(h,hi//h)
   if q0>qh:continue
   A=origin(h,s,m1,q0)
   if A<1 and mode=='tri':continue
   counts[mode+'_profiles']+=1
   z=worstz(h,s,m0,A)
   if (mode=='tri' and z*((h+1)//2)>=T(s)+1) or (mode=='end' and z>=qh):counts[mode+'_coarse']+=1;continue
   counts[mode+'_refined']+=1
   for m in range(m0,m1+1):
    if mode=='tri':tri_exact(s,h,m)
    else:endpoint_exact(s,h,m)
print(counts,'bad',len(bad));print(bad[:30])
assert not bad

assert counts["tri_profiles"]==14324 and counts["end_profiles"]==3932
from math import isqrt, comb
from fractions import Fraction
from collections import Counter
F=lambda a:1+(a+1)**2//4
def powers(p,b,lo=1):
 r=lo
 while r<=b:yield r;r*=p
def nmark(m,p):return m+1-isqrt((m+1)**2//p)-(1 if m%2 else 2)
def tail(n,t):return Fraction(sum(comb(n,k) for k in range(min(n,t)+1)),2**n)
def union(m,Rs):return sum(Fraction(2*(R-1),p-1)*tail(nmark(m,p),p+2) for p,R in zip((3,5,7),Rs))
counts=Counter();bad=[];worst=(Fraction(0),None)
for m in range(47,61):
 lo=max(1127,F(m-1)+1);hi=2*F(m)-2
 for R3 in powers(3,min(hi,m+3),3):
  for R5 in powers(5,hi//R3):
   for R7 in powers(7,hi//(R3*R5)):
    P=R3*R5*R7
    q=(lo+P-1)//P;q+=q%2==0
    if P*q>hi:continue
    counts['rankprofiles']+=1
    U=union(m,(R3,R5,R7))
    if U>worst[0]:worst=U,(m,R3,R5,R7,P,q)
    if U>=1:bad.append((m,R3,R5,R7,P,q,float(U)))
print(counts,'bad',len(bad),'worst',float(worst[0]),worst[1]);print(bad)

assert not bad and counts["rankprofiles"]==188
for m in range(61,66):
 n3=2*(m+1)//5-1;n5=11*(m+1)//20-1;n7=3*(m+1)//5-1
 c=(m+1)**2-6
 U=(m+2)*tail(n3,5)+Fraction(c,12)*tail(n5,7)+Fraction(c,18)*tail(n7,9)
 print("tail",m,U);assert U<1
for R,k,d in [(5,1,0),(5,1,2),(7,1,4),(11,Fraction(3,4),0)]:
 s=100;s0=k*s-d;v=(Fraction(R,4)-Fraction(R**2,4)/(R+1+Fraction(s0)/2-Fraction(s,7)))*s0**2
 print("analytic",R,k,d,v-(s+2)**2);assert v>(s+2)**2
