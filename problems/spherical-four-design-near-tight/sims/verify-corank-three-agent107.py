"""Exact Legendre/Gegenbauer trace majorization and rational determinant checks."""
from fractions import Fraction as F
from math import comb,isqrt,gcd
from functools import lru_cache
D=10**14

def require(c,msg):
 if not c:raise RuntimeError(msg)

def floor(x):return F(x.numerator*D//x.denominator,D)
def ceil(x):return -floor(-x)
def sqrt_interval(x):
 a=isqrt(x.numerator*D*D//x.denominator)
 lo,hi=F(a,D),F(a+1,D)
 require(lo*lo<=x<hi*hi,'sqrt')
 return lo,hi

@lru_cache(None)
def dimharm(c,l):
 return comb(c+l-1,l)-(comb(c+l-3,l-2) if l>=2 else 0)

@lru_cache(None)
def monomial_harm(c,m,l):
 # normalized Gegenbauer (Legendre when c=3) monomial expansion
 if m<l or (m-l)%2:return F(0)
 if m==0:return F(int(l==0))
 res=F(0)
 if l>=1:
  k=l-1
  a=F(1) if k==0 else F(k+c-2,2*k+c-2)
  res+=monomial_harm(c,m-1,k)*a
 k=l+1
 res+=monomial_harm(c,m-1,k)*F(k,2*k+c-2)
 return res

@lru_cache(None)
def central(m):return F(comb(2*m,m),4**m)

@lru_cache(None)
def params(d,c):
 N=d*(d+3)//2+c;eps=F(2*c*(d+2),d*(d+3));alpha2=F(d+3,1-eps)
 require(0<eps<1,('epsilon',d,c))
 return N,eps,alpha2

def coeff_lower(c,eps,K=36):
 coeffs=[F(0)]*(K+1)
 for m in range(K+1):
  a=central(m)*eps**m
  for l in range(m+1):
   v=monomial_harm(c,m,l)
   require(v>=0,'nonnegative coefficient')
   coeffs[l]+=a*v
  require(sum(monomial_harm(c,m,l) for l in range(m+1))==1,'sum of expansion')
 return coeffs

def tail_bounds(d,c,K=36):
 N,eps,alpha2=params(d,c)
 coeffs=coeff_lower(c,eps,K)
 norm,_=sqrt_interval(1-eps)
 pref=F(0);tail=[]
 for a in coeffs:
  pref+=norm*a
  require(0<=pref<=1,'prefix trace')
  tail.append(ceil(1-pref))
 return tail

def major(d,c,K=36):
 N,eps,alpha2=params(d,c);tail=tail_bounds(d,c,K)
 bs=[];rem=N;prev=F(1);l=0
 while rem:
  m=min(rem,(d+1)*dimharm(c,l));rem-=m
  gamma=min(prev,tail[l] if l<len(tail) else prev) if rem else F(0)
  avg=F(N,m)*(prev-gamma);bs.append((m,avg));prev=gamma;l+=1
  while len(bs)>1 and bs[-2][1]<bs[-1][1]:
   b,x=bs.pop();a,y=bs.pop();bs.append((a+b,(a*y+b*x)/(a+b)))
 require(sum(m for m,v in bs)==N and sum(m*v for m,v in bs)==N,'trace')
 return bs

def verify_shift(d,c,a,q):
 N,eps,alpha2=params(d,c)
 require(a>0 and q>0 and gcd(a,q)==1 and (q>1 or a*a>alpha2),('nonsingular',d,a,q))
 lo,hi=sqrt_interval(alpha2)
 delta=max(abs(a-q*lo),abs(a-q*hi))
 # Upper product using common rational denominator, compare exact integers.
 up=1
 for m,v in major(d,c):
  fac=ceil(delta+q*hi*v)
  up*=pow(int(fac*D),m)
 lower=pow(D,N)
 if a%2 and q%2:lower<<=N-1
 require(up<lower,('determinant',d,c,a,q))

def row_parity(d,c):
 N,eps,alpha2=params(d,c)
 K=36;co=coeff_lower(c,eps,K)
 tail=eps**(K+1)/(1-eps)
 hlo,hhi=sqrt_interval(F(d+3));alo,ahi=sqrt_interval(alpha2)
 flo,fhi=sqrt_interval(1/(1-eps))
 mu0=F(N)*co[0]/hhi-ahi
 mu1=F(N)*(co[0]+tail)/hlo-alo
 E=F(N*(d+2),d)*max(F(0),fhi-co[0]-co[1])/hlo
 return mu0,mu1,E

# Outward log interval using the positive atanh series on [1,2].
def log_unit(x,K=24):
 require(1<=x<=2,'log unit')
 u=(x-1)/(x+1);p=F(0)
 for j in range(K):p+=2*u**(2*j+1)/(2*j+1)
 return p,p+2*u**(2*K+1)/((2*K+1)*(1-u*u))
L2,U2=log_unit(F(2))
def log_interval(x):
 require(x>0,'positive log')
 k=0
 while x<1:x*=2;k-=1
 while x>2:x/=2;k+=1
 lo,hi=log_unit(x)
 return (lo+k*(L2 if k>=0 else U2),hi+k*(U2 if k>=0 else L2))

def verify_pseudo(d,c,k):
 n,e,a=params(d,c);lo,hi=sqrt_interval(a);G=lo-k;H=hi-k
 require(k>0 and k%2==1 and 0<G<=H<1,'odd shift below alpha')
 L=log_interval(H/2)[1];b=F(27,5)
 require(-L/G>=1/b and log_interval(b/2)[1]<1,'concave envelope')
 def fun(t):
  if t<=G:return L*(1-t/G)
  if t<=G+b:return (t-G)/b
  return 1+log_interval((t-G)/b)[1]
 total=sum(sz*fun(hi*v) for sz,v in major(d,c))+U2
 require(total<0,('pseudodeterminant',d,c,k))

# (inclusive first d, inclusive last d, numerator a, denominator q)
SHIFTS=[[20, 20, 17, 3], [22, 24, 6, 1], [25, 38, 7, 1], [40, 40, 64, 9], [41, 41, 36, 5], [42, 42, 22, 3], [43, 44, 15, 2], [45, 54, 8, 1], [55, 71, 9, 1], [72, 72, 136, 15], [73, 73, 46, 5], [74, 74, 28, 3], [75, 76, 19, 2], [77, 90, 10, 1], [91, 111, 11, 1], [112, 112, 254, 23], [113, 113, 56, 5], [114, 114, 34, 3], [115, 116, 23, 2], [117, 134, 12, 1], [135, 159, 13, 1], [160, 160, 391, 30], [161, 161, 66, 5], [162, 162, 40, 3], [163, 163, 27, 2], [164, 186, 14, 1], [187, 199, 15, 1]]

def main():
 seen=set()
 for d0,d1,a,q in SHIFTS:
  for d in range(d0,d1+1):
   require(d not in seen,'duplicate dimension')
   verify_shift(d,3,a,q);seen.add(d)
 require(seen==set(range(20,200))-{21,39},'determinant coverage')
 for d in (18,19,21):verify_pseudo(d,3,5)
 mu0,mu1,E=row_parity(39,3)
 require(F(119)<mu0 and mu1+E<F(121),'d39 parity')
 # Rational comparisons for the uniform d>=200 proof.
 require(F(697,7680)+F(41,112000)<F(1,10),'shift constant')
 require(F(300,97)<F(31,10) and F(1350,97)<14 and F(6750,97)<70,'tail constants')
 require(1+F(51,1000)*200**3<F(8,3)**14,'log bound 0')
 require(1+F(527,10000)*200**2<F(8,3)**8,'log bound 1')
 require(1+F(357,2500)*200<F(8,3)**4,'log bound 2')
 require(F(14,100)+F(24,100)+F(20,100)+F(7,182)<F(5,8),'uniform determinant')
 print('PASS: 178 rational determinants, 3 odd-shift pseudodeterminants, d=39 parity, uniform constants; all d>=18.')

if __name__=='__main__':main()
