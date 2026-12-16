"""Exact projective-line certificate over F_65537 for pattern (1,1,2,2).
Requires Python, SymPy, NumPy and g++ (C++17). No external data.
"""
import sys,time
from check_diamond_equal27 import R,x,y,z,t,arc,modrank
import numpy as np
from sympy.polys.rings import ring
from sympy import GF
p=65537
F,W,Y,Z=ring('w,y,z',GF(p),'lex')
X=F.one;h=2+3*Z
r=2*(X+Z)*h-h*h-(X-Z)**2
u=X+Z+h-2*Y;v=X+Z+h-2*W
L=12*r-4*u*v;K=12*r*(u-v)**2

def mul(a,b):
 c,d=a;e,f=b
 return (c*e-K*d*f,c*f+d*e+L*d*f)
qpow=[(F.one,F.zero)]
for i in range(4):qpow.append(mul(qpow[-1],(F.zero,F.one)))

def bh(k,C,U,V):
 f=arc(x,y,z,1,k)
 if k==1:f=f.exquo((y-1)**2*(z-1)**2)
 d=max(sum(m[:3]) for m in f.monoms());o=F.zero
 for (i,j,l,m),a in f.items():o+=a*C**i*U**j*V**l*h**(d-i-j-l)
 return o

def an(k,C):
 f=arc(x,y,z,t,k);d=max(sum(m[:3]) for m in f.monoms());e=f.degree(t)
 a,b=F.zero,F.zero
 for (i,j,l,m),v in f.items():
  q=v*C**i*Y**j*W**l*h**(d-i-j-l)*(4*r)**(e-m)
  a+=q*qpow[m][0];b+=q*qpow[m][1]
 return a,b

def norm(a,b):
 N=a*a+L*a*b+K*b*b
 for _ in range(20):
  q,rem=N.div(r)
  if rem:break
  N=q
 return N

def build(pat):
 a,b,c,d=pat
 B=bh(b,Y,Z,X);D=bh(d,W,X,Z)
 if b==d:D=(D-B).exquo(W-Y)
 assert B.LM==(0,B.degree(Y),0) and D.LM==(D.degree(W),0,0)
 B=B.monic();D=D.monic()
 print('B/D',B.degree(Y),D.degree(W),flush=True)
 aa,ab=an(a,X);ca,cb=an(c,Z)
 if a==c:ca,cb=(aa-ca).exquo(1-Z),(ab-cb).exquo(1-Z)
 print('a/c len',len(aa),len(ab),len(ca),len(cb),flush=True)
 A=norm(aa,ab);C=norm(ca,cb)
 print('norm len',len(A),len(C),'deg',max(map(sum,A.monoms())),max(map(sum,C.monoms())),flush=True)
 start=time.monotonic();A=A.div([D,B])[1];C=C.div([D,B])[1]
 print('reduced norm len',len(A),len(C),'sec',time.monotonic()-start,flush=True)
 return B,D,A,C


def check_fibers(pat,pts):
 F,W,Y,Z,X,T,S=ring('w,y,z,x,T,S',GF(p),'lex');h=2*X+3*Z
 r=2*(X+Z)*h-h*h-(X-Z)**2;u=X+Z+h-2*Y;vv=X+Z+h-2*W
 
 def arc_h_fiber(k,C,U,V,t0=None):
  f=arc(x,y,z,t if t0 is None else 1,k)
  if t0 is not None and k==1:f=f.exquo((y-1)**2*(z-1)**2)
  d=max(sum(m[:3]) for m in f.monoms());e=f.degree(t);o=F.zero
  for (i,j,l,m),a in f.items():
   q=a*C**i*U**j*V**l*h**(d-i-j-l)
   if t0 is None:q*=T**m*S**(e-m)
   o+=q
  return o
 
 def check_inner(pat,pts):
  a,b,c,d=pat
  B=arc_h_fiber(b,Y,Z,X,1);D=arc_h_fiber(d,W,X,Z,1)
  if b==d:D=(D-B).exquo(W-Y)
  A=arc_h_fiber(a,X,Y,W);C=arc_h_fiber(c,Z,Y,W)
  if a==c:C=(A-C).exquo(X-Z)
  G=4*r*T*T-(12*r-4*u*vv)*T*S+3*(u-vv)**2*S*S
  F0,t0,w0,y0=ring('t,w,y',GF(p),'lex')
  def spec(f,x0,z0):
   return sum((c*pow(x0,l,p)*pow(z0,k,p)*t0**m*w0**j*y0**i for (j,i,k,l,m,n),c in f.items()),F0.zero)
  for x0,z0 in pts:
   b0,d0=spec(B,x0,z0),spec(D,x0,z0);a0,c0,g0=[spec(f,x0,z0) for f in [A,C,G]]
   assert b0.LM==(0,0,b0.degree(y0)) and d0.LM==(0,d0.degree(w0),0)
   b0=b0.monic();d0=d0.monic()
   arr=[g0,a0,c0];choice=None
   for i0,f in enumerate(arr):
    n=f.degree(t0)
    if n>0 and f.LM==(n,0,0):choice=i0;break
   assert choice is not None,(x0,z0)
   q=arr[choice].monic();reducers=[q,d0,b0];n=q.degree(t0)
   basis=[(k,j,i) for i in range(b0.degree(y0)) for j in range(d0.degree(w0)) for k in range(n)];ind={m:i for i,m in enumerate(basis)}
   rows=[]
   for i0,f in enumerate(arr):
    if i0==choice:continue
    g=f.div(reducers)[1]
    for k,j,i in basis:
     q0=(g*t0**k*w0**j*y0**i).div(reducers)[1];row=np.zeros(len(basis),np.int64)
     for m,c in q0.items():row[ind[m]]=int(c)%p
     rows.append(row)
   M=np.array(rows);rank=modrank(M,p)
   print('fiber',pat,x0,z0,'choice',choice,'rank',rank,'size',len(basis),flush=True)
   assert rank==len(basis)
 return check_inner(pat,pts)

def ntt(a,inverse=False):
 n=len(a);j=0
 for i in range(1,n):
  bit=n>>1
  while j&bit:j^=bit;bit>>=1
  j^=bit
  if i<j:a[i],a[j]=a[j],a[i]
 length=2
 while length<=n:
  w=pow(3,(p-1)//length,p)
  if inverse:w=pow(w,-1,p)
  for i in range(0,n,length):
   q=1
   for j in range(length//2):
    u=a[i+j];v=a[i+j+length//2]*q%p
    a[i+j]=(u+v)%p;a[i+j+length//2]=(u-v)%p;q=q*w%p
  length*=2
 if inverse:
  inv=pow(n,-1,p);a[:]=[v*inv%p for v in a]
 return a


def poly(lines):
 a=[]
 for l in lines:
  i,v=map(int,l.split());assert i==len(a);a.append(v)
 assert len(a)&(len(a)-1)==0
 ntt(a,True)
 return trim(np.array(a,dtype=np.int64))

def trim(a):
 nz=np.flatnonzero(a);return a[:nz[-1]+1] if len(nz) else a[:0]

def gcd(a,b):
 while len(b):
  b=b*pow(int(b[-1]),-1,p)%p
  a=a.copy();lb=len(b)
  for i in range(len(a)-lb,-1,-1):
   c=a[i+lb-1]
   if c:a[i:i+lb]=(a[i:i+lb]-c*b)%p
  a,b=b,trim(a)
 return a*pow(int(a[-1]),-1,p)%p if len(a) else a

def certify(pat):
 import subprocess,tempfile,pathlib
 fs=build(pat)
 m,n=fs[0].degree(Y),fs[1].degree(W)
 da,dc=[max(map(sum,g.monoms())) for g in fs[2:]]
 data=[f'{m} {n} {da} {dc}']
 for g in fs:
  data.append(str(len(g)))
  data.extend(f'{j} {i} {k} {int(v)%p}' for (j,i,k),v in g.items())
 raw='\n'.join(data)+'\n'
 L0=1
 while L0<=m*n*max(da,dc):L0*=2
 with tempfile.TemporaryDirectory() as td:
  exe=str(pathlib.Path(td)/'normdet')
  subprocess.run(['g++','-O3','-std=c++17',str(pathlib.Path(__file__).with_name('diamond_normdet27.cpp')),'-o',exe],check=True)
  polys=[]
  for mode in (0,1):
   result=subprocess.run([exe,'0',str(L0),str(mode)],input=raw,text=True,stdout=subprocess.PIPE,check=True)
   f=poly(result.stdout.splitlines());polys.append(f)
   assert len(f)-1 <= m*n*(da if mode==0 else dc)
  g=gcd(*polys)
  print('degrees',*[len(f)-1 for f in polys],'gcd',len(g)-1,flush=True)
  expected=np.array([1],np.int64)
  for _ in range(22):expected=np.convolve(expected,np.array([1,1],np.int64))%p
  assert np.array_equal(g,expected)
  assert (128*128*4+1)%p==0 and 128!=p-128
  for z0 in (128,p-128):assert (7+12*z0)%p!=0
  check_fibers(pat,[(1,p-1),(1,128),(1,p-128),(0,1)])
  print('1122 complete projective-line certificate PASS',flush=True)
if __name__=='__main__':certify((1,1,2,2))
