#!/usr/bin/env python3
"""Exact divisor-census verifier for the normalized quotient-19 branch."""
import json,sys,time
from math import gcd,isqrt,prod
from q19_prime_plus111 import verify_prime

def sqrt_mod_prime(a,p):
 a%=p
 if not a:return 0
 if pow(a,(p-1)//2,p)!=1:return None
 q=p-1;s=0
 while q%2==0:q//=2;s+=1
 if s==1:return pow(a,(p+1)//4,p)
 z=2
 while pow(z,(p-1)//2,p)!=p-1:z+=1
 c=pow(z,q,p);r=pow(a,(q+1)//2,p);t=pow(a,q,p);m=s
 while t!=1:
  i=1;tt=t*t%p
  while tt!=1:i+=1;tt=tt*tt%p
  assert i<m
  b=pow(c,1<<(m-i-1),p);r=r*b%p;t=t*b*b%p;c=b*b%p;m=i
 assert r*r%p==a
 return r

def roots(p,e):
 if p==73:return [37] if e==1 else []
 z=sqrt_mod_prime(73,p)
 if z is None:return []
 rr=[]
 for z in [z,-z]:
  r=(1+z)*pow(2,-1,p)%p;q=p
  for _ in range(e-1):
   assert (r*r-r-18)%q==0
   r+=q*(-((r*r-r-18)//q)*pow(2*r-1,-1,p)%p);q*=p
  rr.append(r)
 assert len(set(rr))==2 and all((r*r-r-18)%p**e==0 for r in rr)
 return rr

def residues(a,f,cert,proved):
 q=abs(a-1);Q=1;rs=[0]
 for ps,e in f.items():
  p=int(ps);assert p>2 and p!=3 and e>=1
  verify_prime(p,cert,proved);pe=p**e
  assert q%pe==0 and gcd(pe,Q)==1
  rr=roots(p,e);iv=pow(Q,-1,pe)
  rs=[r+Q*((z-r)*iv%pe) for r in rs for z in rr];Q*=pe
 assert q%Q==0 and len(set(rs))==len(rs)
 return Q,rs

def cubert(n):
 if n<1:return 0
 x=1<<((n.bit_length()+2)//3)
 while True:
  y=(2*x+n//(x*x))//3
  if y>=x:return x
  x=y

def bounds(a,M):
 x=abs(a);q=abs(a-1);L=x*q*q-3*q-1;assert L>0
 hi=cubert(M//((x-1)*L));lo=max(1,(isqrt(max(0,4*q-71))-1)//2)
 while lo*lo+lo+18<q:lo+=1
 assert hi**3<=M//((x-1)*L)<(hi+1)**3
 return lo,hi

def divs(f,H):
 out=[1]
 for p,e in f:
  powers=[p**j for j in range(e+1)]
  out=[u*z for u in out for z in powers if u*z<=H]
 return out

def census(s,sg,row,cert,proved):
 a=sg*3**s;q=a-1;M=abs((a**18-1)//q);N=(a**19-1)//q
 f={int(p):e for p,e in row['M'].items()}
 assert all(e>=1 for e in f.values()) and prod(p**e for p,e in f.items())==M
 for p in f:verify_prime(p,cert,proved)
 Q,rs=residues(a,row['Q'],cert,proved);assert gcd(M,Q)==1
 if not rs:return {'no quadratic roots':True}
 lo,hi=bounds(a,M);count=[]
 for eps in (1,-1):
  if sg<0 and eps<0 or sg>0 and s%2==1 and eps>0 or a%19==1 and eps<0:continue
  F=19**f.get(19,0) if eps>0 and a%19!=1 else 1
  assert a%19==1 or 19 in f
  for e2 in ([f[2]] if a%4==3 else [0,f[2]]):
   D=F*2**e2;H=hi//D
   sides=[[],[]];sizes=[1,1]
   for p,e in sorted(f.items(),key=lambda z:(z[1],z[0]),reverse=True):
    if p in (2,19):continue
    j=int(sizes[0]>sizes[1]);sides[j].append((p,e));sizes[j]*=e+1
   A=divs(sides[0],H);V=divs(sides[1],H)
   if len(A)<len(V):A,V=V,A
   tab={}
   for v in V:tab.setdefault(v%Q,[]).append(v)
   targets=[eps*r*pow(D,-1,Q)%Q for r in rs]
   hits=valid=adjacent=rep19=terminal=0
   for u in A:
    inv=pow(u,-1,Q)
    for t in targets:
     for v in tab.get(t*inv%Q,()):
      hits+=1;k=eps*D*u*v
      if not lo<=abs(k)<=hi or (k*k-k-18)%q:continue
      valid+=1;C=a*k-1
      if M%(k*C):continue
      adjacent+=1;B=1+a*q*k
      if N%B:continue
      rep19+=1
      L=(a**18-1)//q//(k*C);n=L-1-q*(k-1)
      if n%(q*B):continue
      terminal+=1;c=n//(q*B)
      assert a**19==1+q*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a)
      raise AssertionError(('COUNTEREXAMPLE',s,sg,k,c))
   count.append([eps,e2,len(A),len(V),len(rs),hits,valid,adjacent,rep19,terminal])
 return count

def main():
 data=json.load(open(sys.argv[1]));cert=data['primes'];proved=set()
 for key,row in sorted(data['cases'].items(),key=lambda kv:tuple(map(int,kv[0].split(',')))):
  if len(sys.argv)>2 and key not in sys.argv[2:]:continue
  s,sg=map(int,key.split(','));start=time.monotonic()
  result=census(s,sg,row,cert,proved)
  print('EXCLUDED',key,json.dumps(result,separators=(',',':')),'seconds',round(time.monotonic()-start,3),flush=True)
 print('verified primes',len(proved),flush=True)
if __name__=='__main__':main()
