"""Exact planar relation-lattice classification at E=4."""
from math import gcd
from collections import Counter
from itertools import product
import sys
def egcd(a,b):
 if b==0:return abs(a), (1 if a>=0 else -1),0
 g,x,y=egcd(b,a%b);return g,y,x-(a//b)*y
def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def norm_basis(N):
 a,b,c=N;g,s,t=egcd(a,b)
 if g==0:return (1,0,0),(0,1,0),(0,0,c)
 assert g>0
 h,r,z=egcd(g,c);assert h==1
 return (-b//g,a//g,0),(-s*c,-t*c,g),(r*s,r*t,z)
def coords(P,Q,K,N,x):
 v=dot(N,x);w=sub(x,mul(v,K))
 if Q[2]:y=w[2]//Q[2];assert y*Q[2]==w[2]
 else:y=w[1]
 t=sub(w,mul(y,Q));i=next(i for i in range(3) if P[i]);u=t[i]//P[i];assert mul(u,P)==t
 return (u,y,v)
def supers(V,h):
 for m in range(1,h+1):
  if h%m:continue
  for a in range(1,m+1):
   if m%a:continue
   b=m//a
   for c in range(a):
    if all(y%b==0 and (x-y//b*c)%a==0 for x,y in V):yield a,b,c
def red(a,b,c,x,y,z):return ((x-y//b*c)%a,y%b,z)
def options(E,i,n=4):
 for t in product(range(E+1),repeat=n-1):
  if sum(t)==E:
   v=list(t);v.insert(i,-1);yield v[1:]
def classify(P,Q,K,N,L,Emax):
 a,b,c=L
 def f(x):return red(a,b,c,*coords(P,Q,K,N,x))
 S=[f((0,0,0)),f((1,0,0)),f((0,1,0)),f((0,0,1))]
 prev=set();cur={S[0]};F=None;O=None
 for E in range(Emax+1):
  ts=[{f(x) for x in options(E,i)} for i in range(4)]
  align=set.intersection(*ts);obs={z for z in cur-prev if all(red(a,b,c,*add(z,s)) in cur for s in S)}
  assert obs<=align
  if align and F is None:F=E
  if obs and O is None:O=E
  if F is not None and O is not None:break
  prev=cur;cur={red(a,b,c,*add(x,s)) for x in cur for s in S}
 return F,O,S
def normalize_bad(S):
 # Index 2 => one torsion digit is always zero. Check all allowed
 # normal sign, common label shift and parity automorphisms.
 labels=[(x+y,z) for x,y,z in S]
 for sign,alpha,beta in product((-1,1),(0,1),(0,1)):
  lo=min(sign*z for p,z in labels)
  Q={(sign*z-lo,(p+alpha*z+beta)%2) for p,z in labels}
  if Q=={(0,0),(0,1),(1,0),(2,0)}:return True
 return False
def run(Emax,lines):
 C=Counter();records=set();maxthreshold=0
 for line in lines:
  n,E,h,*v=map(int,line.split())
  if E>Emax:continue
  assert n==4
  rows=[tuple(v[i*n+1:(i+1)*n]) for i in range(n)]
  V=[sub(x,rows[0]) for x in rows[1:]]
  N=next(cross(a,b) for a,b in product(V,repeat=2) if any(cross(a,b)));g=gcd(*N);N=tuple(x//g for x in N)
  if next(x for x in N if x)<0:N=mul(-1,N)
  P,Q,K=norm_basis(N);V2=[coords(P,Q,K,N,x)[:2] for x in V];assert gcd(*(x[0]*y[1]-x[1]*y[0] for x,y in product(V2,repeat=2)))==h
  for L in supers(V2,h):
   a,b,c=L;hp=a*b
   if hp<2:continue
   key=(N,L)
   if key in records:continue
   records.add(key)
   f,o,S=classify(P,Q,K,N,L,Emax)
   assert f is not None
   C[(f,o)]+=1
   spread=max(0,*N)-min(0,*N);maxthreshold=max(maxthreshold,(hp//2)*(Emax+1)*spread)
   if f!=o:
    assert hp==2
    if f==3:assert o is None and spread==1
    else:assert f==4 and o is None and normalize_bad(S)
 print('records',len(records),'counts',C,'maxthreshold',maxthreshold)
 assert C=={(4,4):32,(3,3):8,(4,None):8,(3,None):6,(2,2):4,(1,1):1}
 assert maxthreshold==20
if __name__=='__main__':run(4,sys.stdin)
