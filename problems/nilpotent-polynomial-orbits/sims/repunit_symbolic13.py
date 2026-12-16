#!/usr/bin/env python3
"""Symbolic polynomial lattice: proof search, verified by individual ideal expansions."""
from sympy.polys.rings import ring
from sympy import QQ
from fractions import Fraction as F
from math import gcd,lcm
from functools import lru_cache
import sys
R,a=ring('a',QQ)

def mul(p,q):
 c=[R.zero]*(len(p)+len(q)-1)
 for i,u in enumerate(p):
  for j,v in enumerate(q):c[i+j]=c[i+j]+u*v
 return c

def power(p,n):
 c=[R.one]
 for _ in range(n):c=mul(c,p)
 return c

def inv(p,q):
 u,v,g=p.gcdex(q);assert g==1;return u.rem(q)

@lru_cache(None)
def fam(t):
 q=a-1;n1=sum(a**i for i in range(t));n2=sum(a**i for i in range(t-1))
 return [(q,2,[R(-t+1),R(-1),R.one]),(n1,1,[inv(a*q,n1),R.one]),(n2,2,[R.zero,-inv(a,n2),R.one])]

@lru_cache(None)
def base(t,d,hs):
 fs=fam(t);ms=[M**h for (M,e,p),h in zip(fs,hs) if h];P=R.one
 for m in ms:P*=m
 crt=[P.exquo(m)*inv(P.exquo(m),m) for m in ms]
 rows=[]
 for i in range(d):
  lc=R.one
  for (M,e,p),h in zip(fs,hs):lc*=M**max(h-i//e,0)
  coeff=[R.zero]*i+[lc]+[R.zero]*(d-i-1)
  res=[]
  for (M,e,p),h in zip(fs,hs):
   if h==0:continue
   r=min(h,i//e);pp=[R.zero]*(i-e*r)+power(p,r)
   res.append([v*lc for v in pp])
  for j in range(i):coeff[j]=sum((v[j]*C for v,C in zip(res,crt)),R.zero).rem(P)
  for j in range(i-1,-1,-1):
   z=coeff[j].quo(rows[j][j]);
   if z:
    for k in range(j+1):coeff[k]=coeff[k]-z*rows[j][k]
  rows.append(coeff)
 return tuple(tuple(r) for r in rows)

def wd(row,gamma):return max((F(v.degree())+i*gamma,i) for i,v in enumerate(row) if v)

def reduce(rows,gamma):
 rows=[list(r) for r in rows];steps=0
 while True:
  ds=[wd(row,gamma) for row in rows];pos={};done=True
  for i,(deg,p) in enumerate(ds):
   if p not in pos:pos[p]=i;continue
   j=pos[p];i,j=(i,j) if ds[i][0]>=ds[j][0] else (j,i)
   v,w=rows[i][p],rows[j][p];ex=v.degree()-w.degree();assert ex>=0
   fac=v.LC/w.LC*a**ex
   rows[i]=[u-fac*u0 for u,u0 in zip(rows[i],rows[j])];assert wd(rows[i],gamma)<ds[i]
   steps+=1;done=False;break
  if done:break
 return sorted(rows,key=lambda r:wd(r,gamma))

def denom_poly(p):return lcm(*(v.denominator for v in p.values())) if p else 1

def member(row,M,f,h):
 """Clear denominators in representation in (M,G)^h where G=D_f f."""
 deg=len(f)-1;Df=lcm(*(denom_poly(v) for v in f));den=1;j=0;p=list(row)
 while p:
  while p and not p[-1]:p.pop()
  if not p:break
  n=len(p)-1
  # quotient/remainder by monic f in k
  q=[R.zero]*max(0,n-deg+1)
  for i in range(n,deg-1,-1):
   c=p[i];q[i-deg]=c
   if c:
    for l,v in enumerate(f):p[i-deg+l]=p[i-deg+l]-c*v
  for v in p[:deg]:
   if v:
    u,r=v.div(M**max(h-j,0));assert not r
    den=lcm(den,denom_poly(u/Df**j))
  p=q;j+=1
 return den

def certify(t,row,hs):
 den=lcm(*(denom_poly(v) for v in row))
 for (M,e,f),h in zip(fam(t),hs):
  if h:den=lcm(den,member(row,M,f,h))
 out=[v*den for v in row]
 assert all(denom_poly(v)==1 for v in out)
 return out

def coeff_bound(row):return sum(sum(abs(int(c)) for c in v.values())*2**i for i,v in enumerate(row))


def primitive(row):
 c=gcd(*(int(u) for v in row for u in v.values()))
 e=min(i[0] for v in row for i in v.keys())
 return [v.exquo(a**e)/c for v in row]

def mod_witness(rows):
 # A divisible by 3^s. Inspect specialization at A=0, only modular root lifts.
 cs=[[int(v.get((0,),0)) for v in primitive(row)] for row in rows]
 rs=[0]
 for i in range(1,21):
  m=3**i
  new=[]
  for r in rs:
   for z in range(3):
    k=r+z*(m//3)
    if i==1 and k==0:continue
    if all(sum(v*pow(k,j,m) for j,v in enumerate(p))%m==0 for p in cs):new.append(k)
  rs=new
  if not rs:return i
  if len(rs)>5000:return None
 return None


# For each interval of width 1/12, list dimension and exponents h,m,l.
TABLE11=[(6,2,1,0),(7,3,1,0),(6,2,1,0),(7,3,1,0),
 (7,3,1,1),(9,4,2,1),(9,4,2,1),(8,3,2,1),
 (9,4,2,1),(9,4,2,1),(8,3,2,1),(7,3,2,1),
 (8,3,2,1),(7,3,2,1)]

def check_interval(t,S,beta,gamma,d,hs):
 h,m,l=hs;T=h+(2+beta)*m+(1+2*beta)*l
 low=F(9,10) if beta==F(1,2) else F(1)
 up=F(11,10) if gamma==F(t-6,3) else F(1)
 C=F(100,99)**(h+m+l)*(t-1)**max(h,l)*low**(-m-2*l)
 good=[]
 for r in reduce(base(t,d,tuple(hs)),gamma):
  gap=T-wd(r,gamma)[0]
  if gap<=0:continue
  p=certify(t,r,hs)
  L=sum(sum(abs(int(c)) for c in v.values())*up**i for i,v in enumerate(p))
  N=L*C
  if 3**(S*gap.numerator)*N.denominator**gap.denominator>N.numerator**gap.denominator:
   good.append(p)
 assert good and mod_witness(good) is not None, (t,S,beta,gamma,d,hs)
 return len(good),mod_witness(good)

def verify(t,S,table):
 beta=F(1,2);top=F(t-6,3)
 for d,h,m,l in table:
  gamma=min(beta+F(1,12),top)
  assert beta<gamma
  n,w=check_interval(t,S,beta,gamma,d,(h,m,l))
  assert w<=S
  print(t,beta,gamma,'auxiliaries',n,'3-adic modulus exponent',w)
  beta=gamma
 assert beta==top
 print('SYMBOLIC PASS',t,S)

if __name__=='__main__':verify(11,72,TABLE11)
