#!/usr/bin/env python3
"""Exact certificate for the exponent-dividing-27 BGGH reduction.
Run with assertions enabled; Python standard library and C++17.
Uses the exact rational Fourier utilities from exponent49_agent4.py.
"""
import exponent49_agent4 as e
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
from math import isqrt
from functools import lru_cache
from collections import defaultdict,Counter
F=lambda m:1+(max(0,m)+1)**2//4

def Q(c,L):
 c=max(c,0);q,s=divmod(c,L)
 return 1+(L-s)*(F(q)-1)+s*(F(q+1)-1)

def amax(M,N,m):
 T=min(N-1,(F(m)-1)//(M//N));return isqrt(4*T-1)-1

def davenport(D):return 26*(D//3)+(0,2,8)[D%3]+1

def rows():
 for D in range(3,16):
  M=3**D
  for m in range(max(1,isqrt(2*M)-4),2*isqrt(M)+3):
   if 2*F(m)>M and F(m-1)<M:yield D,M,m

@lru_cache(None)
def lift(M,m,b,a,cap=3):
 N=9;T=min(F(m),M)
 while N<M:
  am=amax(M,N,m); z0=min(M//N,Q(m-am-b,cap*N//3))
  if F(a)*(M//3)+(3-F(a))*(N//3)*z0>=T:
   N*=3;continue
  for aa in range(a,am+1):
   z=min(M//N,Q(m-aa-b,cap*N//3))
   bound=max(F(a)*(M//3)+(3-F(a))*(N//3)*z,
             F(aa)*(M//N)+(N-F(aa))*z)
   if bound<T:return False
  N*=3
 return True

def stage(D,M,m,a,cap):
 T=min(M,F(m));B=davenport(D-1)-a; Wmax=0;pairmax=0;triplemax=0;bad=[]
 def line_bound(q):return F(a)*(M//3)+(3-F(a))*min(M//3,q)>=T
 if cap==3 and line_bound(F(m-a-B-1)) and lift(M,m,2,a,3):return (B,2*B,0)
 if cap==2 and line_bound(F(m-a-B-2)) and lift(M,m,4,a,2):return (1-a,0 if a else 2,0)
 for n3 in range(min(B//2,(m-a)//3)+1) if cap==3 else range(1):
  for n2 in range(min(B-2*n3,(m-a-3*n3)//2)+1):
   n1=m-a-3*n3-2*n2
   if n1+n2+n3>M//3-1:continue
   W=n2+2*n3
   opts=[]
   if n3:opts.append((2,n1+1,n2,n3-1))
   if a and n2:opts.append((2,n1,n2-1,n3))
   if not a and n2>=2:opts.append((4,n1,n2-2,n3))
   if any(lift(M,m,b,a,cap) and line_bound(1+(F(x+y+z)-1)+(F(y+z)-1)+(F(z)-1)) for b,x,y,z in opts):continue
   Wmax=max(Wmax,W);pairmax=max(pairmax,2*n2+6*n3);triplemax=max(triplemax,n3)
 return Wmax,pairmax,triplemax
@lru_cache(None)
def bounds(D,M,m):
 As=range(amax(M,3,m)+1)
 first=[stage(D,M,m,a,3) for a in As];cap=3
 if max(x[2] for x in first)==0:
  cap=2;first=[stage(D,M,m,a,2) for a in As]
 return max(x[0] for x in first),max(x[1] for x in first),cap

@lru_cache(None)
def higher(M,m,W):
 # Bounds for the total duplicate excess E_N = m-|pi_N(S)|.
 # Bound for N=3 supplied by directional weight; stronger than occupancy.
 E={3:W}; N=9;T=min(F(m),M)
 while N<M:
  # Prove a uniform bound E_N by excluding full affine N extraction.
  A=amax(M,N,m);B=0;ok=True
  gperiod=max(N//J-1+ej for J,ej in E.items())
  for a in range(A+1):
   g=max(N-F(a),gperiod);b=2*g
   if g<=0:raise ValueError((M,m,N,a,g))
   NN=N
   while NN<M:
    L=min(NN//J+ej for J,ej in E.items())
    am=amax(M,NN,m)
    z=min(M//NN,Q(m-am-b,L))
    if F(a)*(M//N)+(N-F(a))*(NN//N)*z<T:
     for aa in range(a,am+1):
      z=min(M//NN,Q(m-aa-b,L))
      if max(F(a)*(M//N)+(N-F(a))*(NN//N)*z,
             F(aa)*(M//NN)+(NN-F(aa))*z)<T:
       ok=False;break
    if not ok:break
    NN*=3
   if not ok:break
   B=max(B,max(0,a-1)+g-1)
  if not ok:break
  E[N]=B;N*=3
 return tuple(E.items())

@lru_cache(None)
def localcaps(M,m,W):
 E=dict(higher(M,m,W));N=3*max(E);T=min(F(m),M)
 if N>=M:return ()
 A=amax(M,N,m);out=[]
 gperiod=max(N//J-1+ej for J,ej in E.items())
 for a in range(A+1):
  g=max(N-F(a),gperiod)
  def ok(b):
   NN=N
   while NN<M:
    L=min(NN//J+ej for J,ej in E.items());am=amax(M,NN,m)
    z=min(M//NN,Q(m-am-b,L))
    if F(a)*(M//N)+(N-F(a))*(NN//N)*z<T:
     for aa in range(a,am+1):
      z=min(M//NN,Q(m-aa-b,L))
      if max(F(a)*(M//N)+(N-F(a))*(NN//N)*z,F(aa)*(M//NN)+(NN-F(aa))*z)<T:return False
    NN*=3
   return True
  lo,hi=0,g+1
  while lo+1<hi:
   mid=(lo+hi)//2
   if ok(2*mid):lo=mid
   else:hi=mid
  out.append((a,g-1,lo))
 return N,tuple(out)
from math import gcd
from collections import Counter,defaultdict

@lru_cache(None)
def types(D,u,v):
 w=D-3*u-2*v;K=3**(u+v+w)
 res=[];prev=prev0=1
 for k in (1,2,3):
  r=3**k;T=3**(min(k,3)*u+min(k,2)*v+w);T0=3**(min(k,2)*u+v)
  for h,c in [(K,T0-prev0),(K//3,(T-prev)-(T0-prev0))]:
   if c:res.append((r,h,c//(r-r//3)))
  prev,prev0=T,T0
 assert sum(n*(r-r//3) for r,h,n in res)==3**D-1
 return res

def pack(r,t,C,m,a,W):
 n0=min(a,C+W,m);extras=W-max(0,n0-C);rem=m-n0;b=min(extras,rem)
 s=e.sorted_nonzero(r,t);q,x=divmod(rem-b,C)
 if q>len(s) or (q==len(s) and x):return e.INF
 return b*s[0]+C*sum(s[:q])+(x*s[q] if x else 0)

@lru_cache(None)
def extra_floor(M,m,r,W,t):
 ans=localcaps(M,m,W)
 if not ans:return 0
 N,params=ans;H=M//r
 if H<N or any(not l for a,g,l in params):return 0
 k=H//N;ah=amax(M,H,m);cost=sorted(e.costs(r,t));total=0
 for j in range(1,r):
  def excess(z,g,l):return 0 if not z else g if z<=l else z*g//l
  U=max(min(a+j*k-1+excess(j*k-1,g,l),ah+(j-1)*k+excess((j-1)*k,g,l)) for a,g,l in params)
  total+=(cost[j]-cost[j-1])*max(0,m-U)
 return total

@lru_cache(None)
def floor_cost(M,m,r,h,W,P,t=0,local=False):
 C=M//(r*3);A=(M//(r*h))*(m+P*(h-1)//2)
 if C==0: # r=M (only cyclic order27), kernel trivial, no duplicates at all
  return sum(e.sorted_nonzero(r,t)[:m])
 return max([e.cauchy_floor(r,t,m,A),(extra_floor(M,m,r,W,t) if local else 0)]+[pack(r,t,M//(r*N),m,amax(M,M//r,m),E) for N,E in higher(M,m,W) if N<=M//r])

def orbit(M,m,r,h,W,P,L,local=False):
 units=[t for t in range(1,(r+1)//2) if gcd(t,r)==1]
 PP=[max(2*L,floor_cost(M,m,r,h,W,P,t,local)) for t in units]
 return max(2*sum(e.exp_upper(max(x,2*y-x),2*e.S) for y in PP)
            for x in [2*L]+[y for y in PP if y>=2*L])


def test_row(D,M,m,u,v,W,P,local=False):
 d=min(F(m)-1,M-1);ts=types(D,u,v)
 Ls=[floor_cost(M,m,r,h,W,P,local=local) for r,h,n in ts]
 if all(e.exp_upper(L)*(M-1)**2<e.V or e.exp_upper(L)*d*(M-1)<e.V*(M-d) for L in Ls):return 'max'
 mass=sum(n*(r-r//3)*e.exp_upper(L) for (r,h,n),L in zip(ts,Ls))
 if mass*d<e.V*(M-d):return 'mass'
 mass=sum(n*orbit(M,m,r,h,W,P,L,local) for (r,h,n),L in zip(ts,Ls))
 if mass*d<e.V*(M-d):return 'orbit'
 return 'bad'

def cutoff(M,m):
 d=min(F(m)-1,M-1);lo,hi=0,30*e.S
 assert e.exp_upper(hi)*(M-1)**2<e.V
 while lo<hi:
  x=(lo+hi)//2
  if e.exp_upper(x)*(M-1)**2<e.V or e.exp_upper(x)*d*(M-1)<e.V*(M-d):hi=x
  else:lo=x+1
 return lo

def small_groups():
 with TemporaryDirectory() as td:
  for name in ('exponent27_cyclic_agent4','exponent27_c81_agent4'):
   src=Path(__file__).with_name(name+'.cpp');exe=Path(td)/name
   subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra','-Werror',str(src),'-o',str(exe)],check=True)
   if 'cyclic' in name:
    print(subprocess.run([str(exe)],capture_output=True,text=True,check=True).stdout, end='',flush=True)
   else:
    inputs=[]
    for i,(r,k,l) in enumerate([(3,1,0),(3,0,1),(9,1,0),(9,1,3),(27,1,0)]):
     inputs.append(' '.join(map(str,(i,r,k,l,*e.single_cost(r),*(cutoff(81,m) for m in range(12,18))))))
    out=subprocess.run([str(exe)],input='\n'.join(inputs)+'\n',capture_output=True,text=True,check=True).stdout
    assert [int(x.split()[1]) for x in out.splitlines()]==list(range(5))
    print(out,end='',flush=True)

def main():
 stats=Counter();res=[];orders=Counter();weak=[]
 for D,M,m in rows():
  orders[D]+=1;W,P,cap=bounds(D,M,m)
  if W>1:weak.append((D,m,W,P,cap))
  for u in range(1,D//3+1):
   for v in range((D-3*u)//2+1):
    z=test_row(D,M,m,u,v,W,P)
    stats[z]+=1
    if z=='bad':res.append((D,M,m,u,v,W,P))
 print('order rows:',dict(orders),'weak directional rows:',weak,flush=True)
 print('first stage:',dict(stats),flush=True)
 rest=[];stats2=Counter()
 for D,M,m,u,v,W,P in res:
  z=test_row(D,M,m,u,v,W,P,True);stats2[z]+=1
  if z=='bad':rest.append((D,u,v,m))
 print('second stage:',dict(stats2),flush=True)
 small_groups()
 rest=[x for x in rest if x[0]>4]
 expected=[(5,1,1,21),(5,1,1,22),(5,1,0,30),(5,1,1,30),(5,1,1,31),(6,1,1,38),(6,2,0,38),(6,2,0,39),(6,1,0,53),(6,1,1,53),(6,2,0,53)]
 assert rest==expected,(rest,expected)
 print('RESIDUAL',rest,flush=True)

if __name__=='__main__':main()
