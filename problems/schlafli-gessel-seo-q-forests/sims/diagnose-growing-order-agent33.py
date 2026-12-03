#!/usr/bin/env python3
"""Exploratory high-precision finite Gram diagnostics; NOT proof evidence."""
import mpmath as mp
import numpy as np
mp.mp.dps=200

def calc(q,B,k):
 q=mp.mpf(q);p=1/q;rho=q**B
 C=mp.fprod(1-p**j for j in range(1,max(100,int(700/mp.log(q)))))
 c=q**2*(q-1)**2*(1-p)*C
 def logpsi(L):
  return mp.log(c,q)-2*B-L+mp.fsum(mp.log(1+q**(L-j),q) for j in range(2,k+1))
 lo=mp.mpf(0);hi=mp.mpf(2*B+10*k)
 for _ in range(100):
  mid=(lo+hi)/2
  if logpsi(mid)<0:lo=mid
  else:hi=mid
 L0=(lo+hi)/2
 mp.mp.dps=int(100+(2*k*L0+4*B+k*k)*mp.log10(q))
 def eig(L):
  t=q**(-L);d=t/rho
  S=[mp.mpf(1)];M=[mp.mpf(1)];pp=[mp.mpf(1)]
  for n in range(1,2*k-1):
   S.append(S[-1]*(1+t*q**n));pp.append(pp[-1]*(1-p**n))
   M.append(mp.fprod(1+t*q**j+d*q**(n+1) for j in range(1,n+1)))
  P=mp.matrix(k)
  for j in range(k):
   A=mp.sqrt(S[j]*t**(-j)*q**(-mp.mpf(j*j+3*j)/2)/pp[j])
   for i in range(j+1):
    P[j,i]=(-1)**(j+i)*A*p**(i*(i-1)//2)*pp[j]/pp[i]/pp[j-i]/S[i]
  H=mp.matrix([[M[i+j] for j in range(k)] for i in range(k)])
  vals=np.linalg.eigvalsh(np.array((P*H*P.T).tolist(),float))
  return vals[0],vals[1]
 print('q B k',q,B,k,'Lpred',float(L0),'precision',mp.mp.dps,'eig',eig(L0),flush=True)
 for eps in [-.05,.05]:
  print(' ',eps,'eig',eig(L0+mp.mpf(eps)/min(k,2*B**.5)),flush=True)
 mp.mp.dps=200
for q,B,k in [('2',100,10),('2',100,20),('2',100,23),('2',100,30),('3',100,22),('1.5',225,25),('1.5',225,33)]:
 calc(q,B,k)
