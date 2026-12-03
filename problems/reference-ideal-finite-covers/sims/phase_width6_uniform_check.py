#!/usr/bin/env python3
"""Independent exact diagnostic for the uniform width-six conditional kernel."""
import itertools
from phase_width6_agent16 import add,scale,mul,mon,accum,cum_at
T=(1,-1);T2=(1,-2,1)

def check(N):
 Z=mon(N)
 X=[mon(a) for a in range(N+1)];Y=[mon(N-a) for a in range(N+1)]
 U=[add(X[a],scale(Z,-1)) for a in range(N+1)]
 V=[add(Y[a],scale(Z,-1)) for a in range(N+1)]
 Q=[add(Z,U[a],V[a]) for a in range(N+1)]
 D=[add(U[a],V[a]) for a in range(N+1)]
 F=[(2,)]+[add(X[a],Y[a]) for a in range(1,N+1)]
 def K(a,b):
  a,b=sorted((a,b));return (0,)*(N+b-a)+mul((1,)*a,(1,)*(N-b)) if a and b<N else ()
 def triple(a,b,c):
  x,y,z=sorted((a,b,c));return mul(K(x,z),D[y])
 def P8(a,b,c,d):
  x,y,v,u=sorted((a,b,c,d));return add(scale(mul(K(a,b),Q[c],Q[d]),4),scale(add(mul(triple(a,b,c),Q[d]),mul(triple(a,b,d),Q[c])),-2),mul(K(x,u),D[y],D[v]),scale(mul(T2,K(x,v),K(y,u)),2),scale(mul(T2,K(a,b),K(c,d)),-2))
 def P(a,c):
  assert c<a
  return add((0,)*(N-c)+(1,)*c,(0,)*(2*a-1-c)+(1,)*c) if c else ()
 def B(a,c):return add(scale(X[c],2),mul(T,P(a,c)))
 def cond(a,b,c,d):
  c,d=sorted((c,d))
  if c>b:return cond(N-b,N-a,N-d,N-c)
  if d<a:
   # 4 Xc Xd +(1+r/s)(2Xc Vd + Vc Fd), with Fd=X_d+Y_d even if d=0
   return add(scale(mul(X[c],X[d]),4),mul(T,add(scale(mul(X[c],P(a,d)),2),mul(P(a,c),add(X[d],Y[d])))))
  if c<a:
   if d>b:return mul(B(a,c),B(N-b,N-d))
   return mul(B(a,c),F[d])
  if d>b:return mul(F[c],B(N-b,N-d))
  return mul(F[c],F[d])
 n=early=0
 for a,b in itertools.combinations_with_replacement(range(1,N),2):
  for c,d in itertools.combinations_with_replacement(range(N),2):
   actual=add(P8(a,b,c,d),scale(P8(a-1,b,c,d),-1),scale(P8(a,b+1,c,d),-1),P8(a-1,b+1,c,d))
   predicted=(0,)*(N+b-a)+cond(a,b,c,d)
   assert actual==add(predicted),(N,a,b,c,d,actual,predicted)
   A=accum(cond(a,b,c,d));Fprod=accum(mul(F[c],F[d]));assert min(A)>=0,(N,a,b,c,d,'negative')
   for j in range(N):assert cum_at(A,j)>=cum_at(Fprod,j),(N,a,b,c,d,j)
   n+=1;early+=N
 return n,early

if __name__=='__main__':
 n=e=0
 for N in range(2,13):
  a,b=check(N);n+=a;e+=b;print(N,a,b,flush=True)
 print('PASS',n,'conditional identities;',e,'early coefficient comparisons')
