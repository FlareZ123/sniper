#!/usr/bin/env python3
"""Exact degree-12/16 reduction and rational coloring certificates; stdlib only."""
from fractions import Fraction as R
from math import comb,isqrt,lcm,ceil,floor
from itertools import product

def const(x):return (R(x),R(x))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 w=[x*y for x in a for y in b];return (min(w),max(w))
def div(a,b):
 assert b[0]*b[1]>0
 return mul(a,(1/b[1],1/b[0]))
def scale(a,c):return mul(a,const(c))
def amin(a):return min(map(abs,a)) if a[0]*a[1]>0 else R(0)
def evalpoly(a,x):
 y=R(0)
 for t in reversed(a):y=y*x+t
 return y

def intervals(m):
 endpoints={8:[765366864,1847759065],16:[390180644,1111140466,1662939224,1961570560]}[m]
 p={8:[2,0,-4,0,1],16:[2,0,-16,0,20,0,-8,0,1]}[m]
 t=[(R(k,10**9),R(k+1,10**9)) for k in endpoints]
 assert all(evalpoly(p,x)*evalpoly(p,y)<0 for x,y in t)
 t+=list(map(neg,t));assert len(t)==len(p)-1
 assert all(a[1]<b[0] for a,b in zip(sorted(t),sorted(t)[1:]))
 return t

def p_q(t,non):
 T=mul(t,t);P=mul(t,sub(T,const(4)))
 if not non:P=mul(P,sub(T,const(1)))
 return P,sub(T,const(2))

def cases(non):
 t8=intervals(8);t16=intervals(16);a=2 if non else 1
 assert all(amin(p_q(t,non)[0])>1 and amin(p_q(t,non)[1])>1 for t in t8)
 assert all(amin(p_q(t,non)[0])>R(1,4) and amin(p_q(t,non)[1])>R(3,4) for t in t16)
 assert all(amin(sub(t,u))>R(1,10) for t in t8 for u in t16)
 out=set()
 for s in [-1,1]:
  for A in range(-11499,11500):
   for N in ([1,-7] if non else [1]):
    n=(s-4*A)**2-N
    if n<0 or n%8 or isqrt(n//8)**2!=n//8:continue
    z=isqrt(n//8)
    def linear(t):
     P,B=p_q(t,non)
     return mul(P,B),add(mul(P,add(add(scale(mul(t,B),a),scale(t,A)),const(z))),const(s))
    f16=[linear(t) for t in t16]
    for t in t8:
     B,C=linear(t)
     lo,hi=div(sub((R(-9),R(9)),C),B)
     for c in range(ceil(lo),floor(hi)+1):
      if z==0 and c<0:continue
      if all(amin(add(scale(D,c),E))>12 for D,E in f16):continue
      out.add((s,A,z,c))
 return sorted(out)

def conv(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def poly(p,non):
 s,A,z,c=p;a=2 if non else 1
 F=conv([0,-4,0,1] if non else [0,4,0,-5,0,1],[z-2*c,A-2*a,c,a]);F[0]+=s
 r=len(F)-1;f=[0]*(2*r+1)
 for k,b in enumerate(F):
  for j in range(k+1):f[r-k+2*j]+=b*comb(k,j)
 assert sum(f)==s and f==f[::-1]
 return f

def matrix(f,m,anti):
 M=[[0]*m for i in range(m)]
 for i in range(m):
  for j,x in enumerate(f):
   q,r=divmod(i+j,m);M[i][r]+=x*(-1 if anti and q%2 else 1)
 return M

def adj_scaled(M):
 m=len(M);A=[[R(v) for v in row]+[R(int(i==j)) for j in range(m)] for i,row in enumerate(M)]
 for j in range(m):
  p=next((i for i in range(j,m) if A[i][j]),None)
  if p is None:return None
  A[j],A[p]=A[p],A[j];v=A[j][j];A[j]=[x/v for x in A[j]]
  for i in range(m):
   if i!=j and A[i][j]:
    v=A[i][j];A[i]=[x-v*y for x,y in zip(A[i],A[j])]
 B=[r[m:] for r in A];D=lcm(*(x.denominator for r in B for x in r))
 return D,[[int(x*D) for x in r] for r in B]

def verify(f,cert,k):
 kind,D,V=cert;m=len(V);V=list(V)
 if kind=='A':V+= [-v for v in V]
 else:assert kind=='P'
 assert D>0 and all(2*k*abs(v)<=(k-2)*D for v in V)
 assert all((sum(f)*D+2*sum(x*V[(i+j)%len(V)] for j,x in enumerate(f)))%(2*D)==0 for i in range(len(V)))
 return len(V)

EXTRA_N={
 (-1,16,23,9):('A',58,[7,-9,-3,-9,7]),
 (1,-1,2,-1):('A',658,[67,-67,103,61,-81,-101,23,23,-101,-81,61,103]),
 (1,0,0,3):('A',656,[37,-78,21,75,62,-37,37,-62,-75,-21,78,-37,21,34,21]),
 (1,8,11,5):('A',118,[-1,-17,13,-13,17]),
 (1,8,11,6):('A',44,[-7,3,-3,7,-2]),
}
EXTRA_M={
 (-1,4,6,3):('A',62,[-7,-13,-7,15,-15]),
 (-1,-1,1,-1):('P',4,[0,1,-1,1,-1,1,-1,0,1,1,1,-1,-1,-1]),
}

def search(f,k):
 for m in [5,7,8,9,6,10,1,2,3,4]:
  for anti in [True,False]:
   r=adj_scaled(matrix(f,m,anti))
   if r is None:continue
   D,B=r
   for w in product([-1,1],repeat=m-1):
    w=(1,)+w;V=[sum(x*y for x,y in zip(row,w)) for row in B]
    if all(k*abs(v)<=(k-2)*D for v in V):return ('A' if anti else 'P',2*D,V)
 return None

def run(non):
 C=cases(non);bad=[];n=0;k=3 if non else 4;ex=EXTRA_N if non else EXTRA_M
 for p in C:
  f=poly(p,non);cert=ex.get(p) or search(f,k)
  if cert is None:bad.append(p);continue
  n+=verify(f,cert,k)
 print('noninteger' if non else 'monic','cases',len(C),'covered',len(C)-len(bad),'shifts',n,'remaining',bad,flush=True)
 assert bad==([(1,1,1,2)] if non else [])

if __name__=='__main__':run(True);run(False)
