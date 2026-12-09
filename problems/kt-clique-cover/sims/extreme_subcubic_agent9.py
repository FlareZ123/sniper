from math import comb
from fractions import Fraction as F
from functools import lru_cache

# D(h)=min(modular sum, projective bound); h=0,1,2 are special.
# For h>=3 D(h)=1/(2*3^(h-1)).
# All cutoff tests are exact, with a suffix minimum to avoid a quadratic
# scan for each k. A cutoff L=m+1 has no tail (no possible l>=m+1).

def P(n,t):
 if t==0:return 1
 a,b=divmod(n,t);return a**(t-b)*(a+1)**b

def M(n):return 1 if n<2 else 3**(n//3) if n%3==0 else 4*3**((n-4)//3) if n%3==1 else 2*3**((n-2)//3)

@lru_cache(None)
def power3(i):return 3**i

def ceil_div(a,b):return (a+b-1)//b

class Cutoff:
 def __init__(self,m,M0,B):
  self.m=m;self.M=M0;self.B=B
  # scale sum B_l/3^l by 3^m, precompute minimum over all L>=start
  pre=[0]
  for l,v in enumerate(B):pre.append(pre[-1]+v*power3(m-l))
  self.pre=pre
  suf=[0]*(m+2);suf[m+1]=pre[m+1]
  for L in range(m,-1,-1):suf[L]=min(suf[L+1],pre[L]+M0*power3(m-L))
  self.suf=suf
 def closes(self,k,Qn,Qd):
  m,M0,B=self.m,self.M,self.B
  if M0*Qd<Qn:return True
  if k>=0 and (3*B[k]+M0)*Qd<4*Qn:return True
  # use common denominator 28 for special terms, projective tail separate
  start=max(0,k);sum28=0
  L=start
  while L<=m and L-k<3:
   w=(28,7,4)[L-k]
   if (sum28+w*M0)*Qd<28*Qn:return True
   sum28+=w*B[L];L+=1
  if L>m:return sum28*Qd<28*Qn
  # projective tails = 3^(k+1)/(2*3^m) * (suf[L]-pre[L])
  # numerator/denominator after accounting for sign of k+1
  a=power3(max(0,k+1));b=2*power3(m+max(0,-k-1))
  x=self.suf[L]-self.pre[L]
  return (sum28*b+28*a*x)*Qd<28*b*Qn

def Q(m,k):
 s=m-4*k
 return 5**s*4**max(0,k-s),4**max(0,s-k)

def Bcoarse(m,M0,b):
 B=[1]
 for l in range(1,m+1):
  j=min(b,l//2)
  v=min(M0,comb(m,l),(m+1)*3**(l-j)*4**j)
  if m<=4*l or l<=4:v=min(v,P(m,l))
  B.append(v)
 return B

@lru_cache(None)
def coeff(r2,r3,b):
 c=[1]
 for poly,num in [((1,2),r2),((1,3),r3),((1,6,8),b)]:
  for _ in range(num):
   d=[0]*(len(c)+len(poly)-1)
   for i,x in enumerate(c):
    for j,y in enumerate(poly):d[i+j]+=x*y
   c=d
 return c

# Precompute rational lower bounds on exp(j/4) for j=0..240.
# Choosing N=ceil((j/4)/p) yields expected altered size <=N+I/E_j.
# The finite j candidates can be selected using integer bit lengths only.
exp=[]
for j in range(241):
 z=F(j,4);term=F(1);ss=term
 for i in range(1,65):term*=z/i;ss+=term
 exp.append((ss.numerator,ss.denominator))

def alt(I,pn,pd):
 if I*pn<=pd:return I
 # estimate ln(I*p) by 0.7 log2; test 17 nearby quarter-unit exponents
 L=(I*pn).bit_length()-pd.bit_length()
 j0=max(0,min(240,(14*L)//5))
 best=I
 for j in range(max(0,j0-8),min(240,j0+8)+1):
  N=ceil_div(j*pd,4*pn)
  en,ed=exp[j]
  best=min(best,N+(I*ed)//en)
 return best

@lru_cache(None)
def Bspec(m,r2,r3,b):
 I=coeff(r2,r3,b);M0=2**r2*3**r3*8**b;B=[1]
 for l in range(1,m+1):
  if l>=len(I):B.append(0);continue
  j=min(b,l//2)
  v=min(M0,I[l],alt(I[l],1,3**(l-j)*4**j))
  if m<=4*l or l<=4:v=min(v,P(m,l))
  B.append(v)
 return Cutoff(m,M0,B)

# Large-core analytic threshold: f/P <= (3/2)(m+1)^2*(3/4)^(m/12).
# For m>=600, j=floor(m/12)>=50 and m+1<=12(j+1).
assert F(3,2)*(12*51)**2*F(3,4)**50<1
assert F(52,51)**2*F(3,4)<1
# m=0 and k<=-m-1 are covered by prior negative offset theorem.
# Also check the ratio Q/3^k >=(4/3)^(m/4), strict since s>=1.
assert F(5,4)**4>F(4,3)

bad=[];ncoarse=0
for m in range(1,600):
 M0=M(m);C=Cutoff(m,M0,Bcoarse(m,M0,m//6))
 for k in range(-m,(m-1)//4+1):
  Qn,Qd=Q(m,k);ncoarse+=1
  if not C.closes(k,Qn,Qd):bad.append((m,k))
print('coarse exact',ncoarse,'residual',len(bad),'last',bad[-10:],flush=True)
counts=[0,0,0,0];res=[]
for m,k in bad:
 Qn,Qd=Q(m,k)
 for b in range(m//6+1):
  for r3 in range((m-6*b)//3+1):
   x=m-6*b-3*r3
   if x%2:continue
   r2=x//2;M0=2**r2*3**r3*8**b
   if M0*Qd<Qn:counts[0]+=1;continue
   h=r2+r3+2*b-k
   assert h>0
   a=min(h,r2+b);c=min(h-a,r3+b);d=h-a-c;W=a+2*c+3*d
   if M0*Qd<Qn*(W+1):counts[1]+=1;continue
   C=Cutoff(m,M0,Bcoarse(m,M0,b))
   if C.closes(k,Qn,Qd):counts[2]+=1;continue
   if Bspec(m,r2,r3,b).closes(k,Qn,Qd):counts[3]+=1;continue
   res.append((m,k,r2,r3,b))
print('component exact',counts,'residual',len(res),'examples',res[:50],flush=True)
assert not res
print('PASS: all extremal component unions in 4t<n<=5t')
# The only n>=5t, t>=5 pairs unresolved in the previous generic theorem.
residual_pairs=[(25,5),(26,5),(27,5),(28,5),(30,6),(31,6),(32,6),(33,6),(35,7),(36,7),(37,7),(40,8),(41,8),(45,9),(46,9),(50,10)]
count=0
for n,t in residual_pairs:
 for b in range(n//6+1):
  for r4 in range((n-6*b)//4+1):
   for r3 in range((n-6*b-4*r4)//3+1):
    z=n-6*b-4*r4-3*r3
    if z%2:continue
    r2=z//2;h=r2+r3+r4+2*b-t
    assert h>0
    a=min(h,r2+b);c=min(h-a,r3+b);d=h-a-c;W=a+2*c+3*d
    M0=2**r2*3**r3*4**r4*8**b
    assert M0<P(n,t)*(W+1),(n,t,r2,r3,r4,b)
    count+=1
print('high ratio residual compositions',count,'PASS')
