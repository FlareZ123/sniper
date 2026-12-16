#!/usr/bin/env python3
"""Exact degree-29 reduction. Generates integer inputs for the cyclic convolution."""
from math import isqrt, prod
import sys
p=29; q=p**3; Q=q**3; m=q-1; M=(Q-1)//m; L=p*m
F1=[26,1]; F3=[26,27,25,1]; F9=[26,7,21,11,25,13,24,23,4,1]

def poly_mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):c[i+j]=(c[i+j]+u*v)%p
 return c

def mul(a,b,f):
 n=len(f)-1;c=poly_mul(a,b)
 for i in range(len(c)-1,n-1,-1):
  z=c[i]
  for j in range(n):c[i-n+j]=(c[i-n+j]-z*f[j])%p
 return (c+[0]*n)[:n]
def add(a,b):return [(u+v)%p for u,v in zip(a,b)]
def neg(a):return [-v%p for v in a]
def one(f):return [1]+[0]*(len(f)-2)
def zero(f):return [0]*(len(f)-1)
def elt(v,f):return [v%p]+[0]*(len(f)-2)
def x(f):return [-f[0]%p] if len(f)==2 else [0,1]+[0]*(len(f)-3)
def pw(a,k,f):
 b=one(f)
 while k:
  if k&1:b=mul(b,a,f)
  a=mul(a,a,f);k//=2
 return b

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def certify_order(a,f,factors):
 n=len(f)-1;N=p**n-1
 assert prod(l**e for l,e in factors.items())==N and all(prime(l) for l in factors)
 assert pw(a,N,f)==one(f)
 assert all(pw(a,N//l,f)!=one(f) for l in factors)
 # The ring has p^n elements. An element of order p^n-1 enumerates every nonzero element as a unit.
 return N

def tr(a,f):
 b=zero(f)
 for _ in range(len(f)-1):b=add(b,a);a=pw(a,p,f)
 assert not any(b[1:]);return b[0]
def weight(a,f):
 n=len(f)-1
 return mul(mul(a,add(a,one(f)),f),pw(add(a,elt(4,f)),p**n-2,f),f)
def crt(j,t):return j+m*((j-t)%p)

def main(path):
 factors={2:2,7:1,13:1,67:1,41203:1,14437:1}
 f3f={2:2,7:1,13:1,67:1}
 a=x(F9);b=x(F3);c=x(F1)
 assert poly_mul(poly_mul(poly_mul(F1,F3),F9),[1,2,1])==[2]+[0]*13+[28,1]
 assert certify_order(a,F9,factors)==Q-1
 assert certify_order(b,F3,f3f)==m
 assert certify_order(c,F1,{2:2,7:1})==28
 H=(Q-1)//2
 assert all(pw(x(f),H,f)==elt(-1,f) for f in (F1,F3,F9))
 for l in factors:
  if H%l==0:
   v=[pw(x(f),H//l,f) for f in (F1,F3,F9)]
   assert any(any(y[1:]) for y in v) or len({y[0] for y in v})!=1
 assert M*M>(2*p-1)**2*Q
 gamma=pw(a,M,F9)
 gamma_p=pw(gamma,p,F9);gamma_pp=pw(gamma,p*p,F9)
 G=[one(F9)]
 for root in (gamma,gamma_p,gamma_pp):
  out=[zero(F9) for _ in range(len(G)+1)]
  for i,u in enumerate(G):
   out[i]=add(out[i],mul(u,neg(root),F9));out[i+1]=add(out[i+1],u)
  G=out
 assert all(not any(y[1:]) for y in G)
 G=[y[0] for y in G];assert G[-1]==1
 assert certify_order(x(G),G,f3f)==m
 normc=pw(weight(a,F9),M,F9);v=one(F9);offset=None
 for j in range(m):
  if v==normc:offset=j;break
  v=mul(v,gamma,F9)
 assert offset is not None
 basis_tr=[tr([int(i==j) for i in range(3)],F3) for j in range(3)]
 trace=lambda v:sum(i*j for i,j in zip(v,basis_tr))%p
 small=[];u=weight(b,F3);w=weight(c,F1)[0]
 for j in range(m):
  small.append((trace(u)+w)%p);u=mul(u,b,F3);w=w*c[0]%p
 assert u==weight(b,F3) and w==weight(c,F1)[0]
 assert (small[0]+tr(weight(a,F9),F9))%p==1
 gt=[tr([int(i==j) for i in range(3)],G) for j in range(3)]
 idx=[];target=[];v=one(G)
 for j in range(m):
  t=sum(i*k for i,k in zip(v,gt))%p
  idx.append(crt(j,t));target.append(crt(j,-small[(j-offset)%m]%p));v=mul(v,x(G),G)
 assert v==one(G) and len(set(idx))==m and len(set(target))==m
 print('p,q,Q,m,M,L',p,q,Q,m,M,L,'G',G,'offset',offset,'H',H,'small0',small[0],file=sys.stderr)
 print('base contribution',3*m*(q//p),file=sys.stderr)
 with open(path,'w') as f:
  print(p,q,m,L,file=f);print(*idx,file=f);print(*target,file=f)
if __name__=='__main__':main(sys.argv[1])
