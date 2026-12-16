"""Exact arithmetic diagnostics for Agent21's family log-derivative bound.
The proof is analytic; randomized finite tests are only regression checks.
"""
from fractions import Fraction as F
from random import Random
from math import comb
from collections import Counter

T=F(1,50); pi0=F(157,50); a=1/(1-T); b=1/(1+T); y=F(4)/(2*pi0)
N=F(1,3)*(a/(1-(y*a)**2)**2-b/(1+y*y)**2)+F(1,6)*(a-b)
assert y*a<1 and N<F(861,1000)<1

def mul(a,b,h):
 c=[0]*(min(h+1,len(a)+len(b)-1))
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b[:len(c)-i]):c[i+j]+=x*y
 return c

def path(d,n,k,delta):
 m=k-n;t=d*n-k;M=(d-1)*n
 assert len(delta)==m and delta==sorted(delta) and all(0<=j<=t//d for j in delta)
 rem={M-j+1-d*delta[j-1] for j in range(1,m+1)}
 assert len(rem)==m and all(1<=x<=M for x in rem)
 O=[x+(x-1)//(d-1) for x in range(1,M+1) if x not in rem]
 A=sum(x//d for x in O);H=list(range(k+1,d*n+1));D=k*t-d*sum(delta)
 assert len(H)==len(O) and all(e<=h for e,h in zip(O,H))
 mu=F(2*A+sum(H)-sum(O),2)
 assert 2*mu==D+A and D>=n*t
 s=0 if m==0 or t<d else min(m,t-int(t%d!=0))
 B=F(n*t,2) if d!=3 else F(t*(8*n-t-3),8)
 if d==3:assert B>=F((7*n-3)*s,8)
 assert mu>=B
 return A,H,O,mu,s,B

def series(A,H,O,cap):
 H,O=Counter(H),Counter(O);H,O=H-O,O-H
 num=[comb(A,j) for j in range(min(A+1,cap+1))];den=[1]
 for j in H.elements():num=mul(num,[comb(j,v+1) for v in range(min(j,cap+1))],cap)
 for j in O.elements():den=mul(den,[comb(j,v+1) for v in range(min(j,cap+1))],cap)
 D=den[0];dp=[D**i for i in range(cap+1)];v=[]
 for j in range(cap+1):
  z=(num[j] if j<len(num) else 0)*dp[j]-sum(den[i]*dp[i-1]*v[j-i] for i in range(1,min(j+1,len(den))))
  v.append(z)
 return v,D

rng=Random(7128);nb=0;nc=0;nd=0
for d in [3,4,5,7,10]:
 for _ in range(80):
  n=rng.randrange(2,31);k=rng.randrange(n,d*n+1);m=k-n;t=d*n-k
  delta=sorted(rng.choices(range(t//d+1),k=m))
  A,H,O,mu,s,B=path(d,n,k,delta);nb+=1
  cap=min(12,1+int(min(B/51,4*B/(d*n+4))))
  v,D=series(A,H,O,cap)
  assert all(x>=0 for x in v)
  nc+=cap+1
  for j in range(1,cap+1):
   assert j*v[j]>=(mu-j+1)*v[j-1]*D
   nd+=1
# Product families: no disjointness needed for this analytic bound.
for _ in range(80):
 d=rng.choice([3,4,5]);nmax=rng.randrange(20,41)
 nlist=sorted(rng.sample(range(1,nmax+1),rng.randrange(2,6)))
 A=0;H=[];O=[];mu=B=F(0);S=0
 for n in nlist:
  k=rng.randrange(n,d*n+1);t=d*n-k;m=k-n
  x,y,z,u,s,b=path(d,n,k,sorted(rng.choices(range(t//d+1),k=m)))
  A+=x;H+=y;O+=z;mu+=u;B+=b;S+=s
 cap=min(15,1+int(min(B/51,4*B/(d*nmax+4))))
 v,D=series(A,H,O,cap)
 assert all(x>=0 for x in v)
 nc+=cap+1
 for j in range(1,cap+1):
  assert j*v[j]>=(mu-j+1)*v[j-1]*D
  nd+=1
print('PASS: rational constant < 0.861;',nb,'single paths, 80 product families;',nc,'coefficients and',nd,'growth ratios')
