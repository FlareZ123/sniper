import numpy as np, sympy as sp, math, sys, time, subprocess, tempfile
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
x=sp.symbols('x')
Q=10**8

def sqbr(t):
 assert t>=0
 a=math.isqrt(t.numerator*Q*Q//t.denominator)
 return F(a,Q),F(a+1,Q)
@lru_cache(maxsize=None)
def logbr(t):
 assert t>0
 if t<1:
  a,b=logbr(1/t);return -b,-a
 k=0
 while t>2:t/=2;k+=1
 def series(s):
  z=(s-1)/(s+1);zz=z*z;p=z;a=F(0)
  for j in range(25):a+=p/(2*j+1);p*=zz
  return 2*a,2*a+2*p/(51*(1-zz))
 a,b=series(t)
 if k:
  c,d=series(F(2));a+=k*c;b+=k*d
 return F(a.numerator*Q//a.denominator,Q), F(-(-b.numerator*Q//b.denominator),Q)

def Bbr(n):
 s,t=sqbr(F((n+2)**2-16));r=(n-4+s)/2;R=(n-4+t)/2
 return r,R,r-(n-4),R-(n-4)

def poslog(t):return t*t*max(F(0),logbr(t)[1])

def check_stop(n,roots):
 r,R,t,T=Bbr(n)
 H0=r*r*logbr(r)[0]+t*t*logbr(t)[0]
 H1=r*r*logbr(r/T)[0]
 for a,k in roots:
  if a>1:H0-=k*poslog(a)
  if a>t:H1-=k*a*a*max(F(0),logbr(a/t)[1])
 assert H0>0 and H1>=0,(n,roots,float(H0),float(H1))
 return H0,H1

def charpoly(S):
 n=len(S);assert n*(n-1)**n < 2**63;P=np.eye(n,dtype=np.int64);tr=[];c=[1]
 for k in range(1,n+1):
  P=P@S;tr.append(int(np.trace(P)))
  z=-sum(c[i]*tr[k-i-1] for i in range(k));assert z%k==0;c.append(z//k)
 return min(tuple(c),tuple((-1)**i*v for i,v in enumerate(c))),tr[3]

def seidel(n,mask):
 S=np.ones((n,n),dtype=np.int64)-np.eye(n,dtype=np.int64)
 for t,(i,j) in enumerate((i,j) for i in range(n-1) for j in range(i)):
  if mask>>t&1:S[i,j]=S[j,i]=-1
 return S

def roots_upper(c):
 P=sp.Poly.from_list(c,x,domain=sp.ZZ);out=[]
 for (a,b),m in P.intervals(eps=sp.Rational(1,10**9)):
  v=max(abs(F(a)),abs(F(b)));v=F(-(-v.numerator*Q//v.denominator),Q);out.append((v,m))
 assert sum(m for _,m in out)==len(c)-1
 return out

def atlas_test():
 # Generate all unlabeled graph masks independently, without a graph database.
 with tempfile.TemporaryDirectory() as d:
  exe=Path(d)/'gen'
  subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('graphcanon_agent41.cpp')),'-o',str(exe)],check=True)
  rows=subprocess.check_output([str(exe)],text=True)
 masks_by_order={n:[] for n in range(1,9)}
 for row in rows.splitlines():
  n,m=map(int,row.split());masks_by_order[n].append(m)
 assert [len(masks_by_order[n]) for n in range(1,9)]==[1,2,4,11,34,156,1044,12346]
 for n in range(5,10):
  masks=masks_by_order[n-1]
  B=seidel(n,1);_,E4=charpoly(B);counts={};skip=0
  for m in masks:
   c,e4=charpoly(seidel(n,m))
   if e4>=E4:skip+=1;continue
   counts[c]=counts.get(c,0)+1
  mins=[None,None];start=time.monotonic()
  for c in counts:
   h=check_stop(n,roots_upper(c));mins=[x if y is None else min(x,y) for x,y in zip(h,mins)]
  print('atlas',n,len(masks),skip,len(counts),[float(z) for z in mins],time.monotonic()-start,flush=True)

def pd(A):
 A=[list(map(F,row)) for row in A]
 for i in range(len(A)):
  t=A[i][i]
  if t<=0:return False
  for j in range(i+1,len(A)):
   for k in range(j,len(A)):
    A[k][j]=A[j][k]=A[j][k]-A[i][j]*A[i][k]/t
 return True

def graphcore(n,edges):
 m=1+max(max(e) for e in edges);N=n-m
 a=np.ones((n,n),dtype=np.int64)-np.eye(n,dtype=np.int64)
 for i,j in edges:a[i,j]=a[j,i]=-1
 return a,m,N

def certify_U(n,edge_types):
 data=[graphcore(n,e) for e in edge_types];rho=max(float(np.linalg.eigvalsh(a)[-1]) for a,m,N in data)
 U=F(math.ceil(rho*10**6)+1,10**6)
 for a,m,N in data:
  P=[[U*(i==j)-int(a[i,j]) for j in range(m)] for i in range(m)]
  if N:
   for row in P:row.append(-N)
   P.append([-N]*m+[N*(U-(N-1))])
  assert pd(P),(n,U)
 return U

def gcert(n,U):
 M=n-1;A=M-1
 assert U>1 and 2*(U-1)**2>=A*A
 l,L=sqbr(F(A*A)-(U-1)**2);l+=1;L+=1
 r,R,t,T=Bbr(n);assert U<r and l>=T and L<=U
 g=r*r*logbr(r)[0]+t*t*logbr(t)[0]-U*U*logbr(U)[1]-L*L*logbr(L)[1]+l-1-(M-U)
 assert g>0,(n,float(g),float(U),float(l))
 return g

def entropy_test():
 two=[[(0,1),(2,3)],[(0,1),(1,2)]]
 three=[[(0,1),(2,3),(4,5)],[(0,1),(1,2),(3,4)],[(0,1),(0,2),(0,3)],[(0,1),(1,2),(2,3)],[(0,1),(1,2),(0,2)]]
 mins=[]
 for n in range(10,64):
  U=certify_U(n,three if n<15 else two);g=gcert(n,U);mins.append((g,n,U))
  if n<15:
   for edges in two:
    a,_,_=graphcore(n,edges);c,_=charpoly(a);check_stop(n,roots_upper(c))
 print('entropy',len(mins),'minimum',[(float(a),b,float(c)) for a,b,c in sorted(mins)[:3]],flush=True)
if __name__=='__main__':
 entropy_test();atlas_test()
