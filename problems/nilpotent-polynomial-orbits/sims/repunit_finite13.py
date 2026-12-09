#!/usr/bin/env python3
from math import gcd,log2, isqrt
from sympy import integer_nthroot,jacobi_symbol
from functools import lru_cache
import sys,time

# Largest modulus divisible by no prime of other.
def coprime_part(n,other):
 while (g:=gcd(n,other))>1:n//=g
 return n

def R(a,j):return sum(a**i for i in range(j))

def bounds(a,t):
 x=abs(a); q=abs(a-1); n2=abs(R(a,t-1))
 L=x*q*q-3*q-1
 assert L>0
 hi=int(integer_nthroot(n2//((x-1)*L),3)[0])
 # y^2+y+10 >= q. k^2-k-10 != 0 for integral k.
 lo=max(1,(isqrt(max(0,4*q-4*(t-1)+1))-1)//2)
 while lo*lo+lo+t-1<q:lo+=1
 return lo,hi

# family entries (modulus, degree, target lower bound, monic polynomial coeffs)
def families(a,t,Y,strip_q=True):
 q=abs(a-1);n1=R(a,t);n2=abs(R(a,t-1));x=abs(a)
 assert gcd(n1,n2)==1
 # B coprime to a(a-1), remove every shared prime in R11, no loss to B.
 N1=coprime_part(n1,q)
 if strip_q:
  Q=coprime_part(q,n2);N2=n2
 else:
  Q=q;N2=coprime_part(n2,q)
 B=max(1,a*(a-1)*Y-1)
 D=max(1,(Y*(x*Y-1)+(n2//N2)-1)//(n2//N2))
 f=[]
 if Q>1:f.append((Q,2,Q,[1-t,-1,1]))
 if N1>1 and B>1:f.append((N1,1,B,[pow(a*(a-1),-1,N1),1]))
 if N2>1 and D>1:f.append((N2,2,D,[0,-pow(a,-1,N2),1]))
 return f

def exponent_sum(d,degree,h):return sum(max(h-i//degree,0) for i in range(d))

def plan(a,t,Y,X,dmax=24):
 for d in range(3,dmax+1):
  for strip_q in (True,False):
   fs=families(a,t,Y,strip_q)
   hs=[max(range((d+e-1)//e+1),key=lambda h:h*log2(T)-log2(M)*exponent_sum(d,e,h)/d) for M,e,T,_ in fs]
   det=X**(d*(d-1)//2);T=1
   for (M,e,L,_),h in zip(fs,hs):
    det*=M**exponent_sum(d,e,h);T*=L**h
   # sqrt(d) * 2^((d-1)/4) * det^(1/d) < T
   if d**(2*d)*2**(d*(d-1))*det**4 < T**(4*d):return (d,fs,hs,T)
 return None

def poly_mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 return c

def poly_pow(a,n):
 c=[1]
 for _ in range(n):c=poly_mul(c,a)
 return c

def basis(X,plan):
 d,fs,hs,T=plan
 moduli=[M**h for (M,e,L,p),h in zip(fs,hs) if h]
 from math import prod
 P=prod(moduli)
 crt=[(P//M)*pow(P//M,-1,M) for M in moduli]
 rows=[]
 for i in range(d):
  lcs=[M**max(h-i//e,0) for (M,e,L,p),h in zip(fs,hs) if h]
  lc=prod(lcs)
  coeff=[0]*i+[lc]+[0]*(d-i-1)
  res=[]
  for (M,e,L,p),h in zip(fs,hs):
   if h==0:continue
   r=min(h,i//e)
   pp=[0]*(i-e*r)+poly_pow(p,r)
   assert len(pp)==i+1 and pp[-1]==1
   res.append([v*lc for v in pp])
  # CRT modulo product, then reduce by earlier triangular rows.
  for j in range(i):coeff[j]=sum(v[j]*C for v,C in zip(res,crt))%P
  for j in range(i-1,-1,-1):
   z=(coeff[j]+rows[j][j]//2)//rows[j][j]
   if z:
    for t in range(j+1):coeff[t]-=z*rows[j][t]
  rows.append(coeff)
 return [[v*X**i for i,v in enumerate(row)] for row in rows]

def reduce_basis(b,exe=None):
 import subprocess,os
 if exe is None:exe=os.path.join(os.path.dirname(__file__),'repunit_lll13')
 n=len(b);s=str(n)+'\n'+'\n'.join(' '.join(map(str,row)) for row in b)+'\n'
 out=subprocess.check_output([exe],input=s.encode())
 tr=[list(map(int,l.split())) for l in out.splitlines()]
 assert len(tr)==n and all(len(r)==n for r in tr)
 return tr

def short_polys(a,Y,X,plan,exe=None):
 d,fs,hs,T=plan;b=basis(X,plan);tr=reduce_basis(b,exe)
 pol=[];pows=[X**i for i in range(d)]
 for row in tr:
  v=[sum(row[j]*b[j][i] for j in range(d)) for i in range(d)]
  if not any(v) or sum(map(abs,v))>=T:continue
  assert all(vi%p==0 for vi,p in zip(v,pows))
  pol.append([vi//p for vi,p in zip(v,pows)])
 assert pol, ('no short poly',a,Y,X,plan)
 return pol,tr

# Exact modular no-common-root checks; the modulus need not be prime.
def primitive(p):
 g=gcd(*p);return [v//g for v in p]

def evalmod(p,k,m):
 s=0
 for v in reversed(p):s=(s*k+v)%m
 return s

def modular_excludes(ps):
 for m in (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131):
  if not any(all(evalmod(p,k,m)==0 for p in ps) for k in range(m)):return m
 return None

def check(a,t,k):
 if not k:return False
 q=a-1;B=1+a*q*k;d=k*(a*k-1)
 if (k*k-k-(t-1))%q or R(a,t)%B or R(a,t-1)%d:return False
 L=R(a,t-1)//d
 cnum=L-1-q*(k-1)
 if cnum%(q*B):return False
 c=cnum//(q*B)
 return a**t==1+q*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a)

def search(a,t,lo,hi):
 return [k for k in range(lo,hi+1) for k in (k,-k) if check(a,t,k)]

PRIMES11=(7,11,13,17,29,47,53,67,89,101,137,151,547,683,1093,1223,1871,2851,3187,3851,5501,6481,16921,82219,221101,363889,603901,647753,956353)
assert all(all(p%d for d in range(2,isqrt(p)+1)) for p in PRIMES11)

def run(a,t,step=6):
 lo,hi=bounds(a,t)
 # If the quadratic numerator is exactly zero, those fixed k must also be tested.
 delta=4*t-3;r=isqrt(delta)
 if r*r==delta:
  assert all(not check(a,t,k) for k in ((1+r)//2,(1-r)//2))
 if hi<=10000:
  assert not search(a,t,lo,hi)
  return (0,0,'brute')
 q=abs(a-1);Q=coprime_part(q,2*delta)
 if t==11 and any(q%p==0 and pow(delta,(p-1)//2,p)==p-1 for p in PRIMES11):return (0,0,'sieve')
 if jacobi_symbol(delta,Q)==-1:return (0,0,'sieve')
 Y=lo;n=0;dim=0
 while Y<=hi:
  if hi-Y<=5000:
   assert not search(a,t,Y,hi);break
  X=min(hi,Y*max(2,int(integer_nthroot(abs(a),step)[0])))
  p=plan(a,t,Y,X)
  # The search strategy may narrow an interval, but cannot skip any integer.
  while p is None and X>Y:
   X=(X+Y)//2;p=plan(a,t,Y,X)
  assert p is not None, (a,t,Y,X)
  ps,tr=short_polys(a,Y,X,p)
  m=modular_excludes([primitive(v) for v in ps])
  assert m, ('no modular certificate',a,t,Y,X,p[0])
  n+=1;dim=max(dim,p[0]);Y=X+1
 return n,dim,'lattice'

if __name__=='__main__':
 t=int(sys.argv[1]) if len(sys.argv)>1 else 11
 start=int(sys.argv[2]) if len(sys.argv)>2 else 1
 end=int(sys.argv[3]) if len(sys.argv)>3 else 71
 step=int(sys.argv[4]) if len(sys.argv)>4 else 6
 begin=time.monotonic();n=dim=0;counts={'brute':0,'sieve':0,'lattice':0}
 for s in range(start,end+1):
  for sg in (-1,1):
   a=sg*3**s;i,j,typ=run(a,t,step);n+=i;dim=max(dim,j);counts[typ]+=1
  if s%10==0 or s==end:print('s',s,'intervals',n,'dimension',dim,'counts',counts,'elapsed',round(time.monotonic()-begin,2),flush=True)
 print('FINITE PASS',t,start,end,n,dim,counts)
