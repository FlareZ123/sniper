#!/usr/bin/env python3
"""Exact polynomial signs for RR coefficients, a=-q in [0,1/2], p in [2,3].
Use a=x/(2(1+x)), x>=0; b=3-p>=0. Every term has common (x+2)^n.
Integer polynomial products in x are packed into a power-of-two base; a proved
coefficient bound avoids all digit carries. Signed balanced unpacking is exact.
"""
from math import factorial,comb
import sys

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):c[i+j]+=u*v
 return c

def add(a,b):
 c=a+[0]*max(0,len(b)-len(a))
 for i,x in enumerate(b):c[i]+=x
 return c

def D(j):
 # A=2+2x, B=x. Pair alternating terms as positive (A-B)A^k B^i.
 A=lambda k:[2**k*comb(k,i) for i in range(k+1)]
 out=[]
 for i in range(0,j-1,2):out=add(out,[0]*i+mul([2,1],A(j-2-i)))
 if j%2:out=add(out,[0]*(j-1)+[1])
 assert len(out)==j and min(out)>0
 return out

def tri(j):return j*(j-1)//2

def multiplicities(n,J):
 m=[0]*(J+1)
 def visit(j,left):
  if j==2:
   m[2]=left;yield m.copy();return
  for v in range(left//tri(j)+1):
   m[j]=v;yield from visit(j-1,left-v*tri(j))
 yield from visit(J,n)

def check(n,verbose=False):
 J=2
 while tri(J+1)<=n:J+=1
 ds=[[]]*(J+1);E=[0]*(J+1)
 for j in range(2,J+1):ds[j]=D(j);E[j]=n//tri(j)
 deg=sum((j-1)*E[j] for j in range(2,J+1))-n
 # absolute coefficient sum bounded by evaluation at (x,b)=(1,1):
 # <= #terms * n! * prod D_j(1)^E_j * (2n)^(n-1).
 # Extra factor 2^n is conservative.
 bound=2**(2*n)*factorial(n)*(2*n)**(n-1)
 for j in range(2,J+1):bound*=sum(ds[j])**E[j]
 bits=bound.bit_length()+2;base=1<<bits;mask=base-1
 pack=lambda p:sum(v<<(bits*i) for i,v in enumerate(p))
 # all intermediates nonnegative; all products <base in each coefficient.
 powers=[None]*(J+1)
 for j in range(2,J+1):
  d=pack(ds[j]);powers[j]=[1]
  for k in range(E[j]):powers[j].append(powers[j][-1]*d)
 vals=[0]*n; terms=0;fac=[factorial(i) for i in range(n+1)]
 for m in multiplicities(n,J):
  terms+=1;M=sum(m);L=sum((j-1)*m[j] for j in range(2,J+1));den=1
  for j in range(2,J+1):den*=fac[m[j]]
  assert fac[n]%den==0
  coeff=fac[n]//den
  if sum(j*m[j] for j in range(2,J+1))%2:coeff=-coeff
  xp=1;tail=0
  for j in range(J,1,-1):
   tail+=m[j];assert tail<=E[j];xp*=powers[j][E[j]-tail]
  # (L+1-p)_{M-1} = product_{i=0}^{M-2}(L-2+i+b).
  bp=[1]
  for i in range(M-1):bp=mul(bp,[L-2+i,1])
  xp*=coeff
  for i,v in enumerate(bp):vals[i]+=xp*v
 def unpack(v):
  out=[]
  for _ in range(deg+1):
   r=v&mask
   if r>=base//2:r-=base
   out.append(r);v=(v-r)>>bits
  assert v==0
  return out
 coeffs=[unpack(v) for v in vals]
 assert all(min(row)>=0 for row in coeffs)
 # x=0,b=1 and x=infinity,b>=0 strict; interior x>0 strict
 # from positive leading x coefficient of constant-in-b row.
 assert sum(row[0] for row in coeffs)>0 and coeffs[0][-1]>0
 if verbose:print(n,'terms',terms,'degrees',deg,n-1,'bits',bits,'sign OK',flush=True)
 return True
if __name__=='__main__':
 N=int(sys.argv[1]) if len(sys.argv)>1 else 44
 for n in range(4,N+1):assert check(n,True)
 print('all n=4..%d exact coefficientwise positive'%N)
