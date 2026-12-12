#!/usr/bin/env python3
"""Exact new necessary terminal-fiber and representation-mass tests.
Usage: python3 terminal_fiber106.py 53 176 37 ambient < rows53-local.txt.
Only the unresolved size-12/13 A97 anchor rows are emitted.
"""
from functools import lru_cache
from collections import Counter
import sys
from rows97 import p,K,G,mass,disjoint

def anchor(r):
 return max(range(2),key=lambda j:(2*r[4+j]+r[6+j],r[4+j],-j))

def data(r):
 b,c,s,d,b0,b1,c0,c1,s0,s1=r;B=(b0,b1);C=(c0,c1);A=(b0+c0,b1+c1);S=(s0,s1);U=(p-s0,p-s1)
 D=tuple(tuple(max(0,d-min(C[1-j]-int(i==1-j),U[i^(1-j)])) for j in range(2)) for i in range(2))
 return b,c,s,d,B,C,A,S,U,D

@lru_cache(None)
def popular_possible(x,y,L,n):
 if L<=0:return True
 if L>min(x,y):return False
 return all(n*(L-k)<=x*y-k*min(p,x+y-k) for k in range(L))

@lru_cache(None)
def near_period_possible(x,H,n):
 if n<=1 or H>=x:return True
 if H<=0:return x in (0,p)
 return all(sum(min(p,1+(i//H)*(n-1)) for i in range(k))<=k*k for k in range(1,min(x,p-x)+1))

def degree_mass(row):
 b,c,s,d,B,C,A,S,U,D=data(row)
 for i in range(2):
  M=sum(U[i^j]*C[j] for j in range(2));fmax=sum(min(U[i^j],C[j]) for j in range(2))
  for k in range(1,fmax+1):
   if mass(U[i],C[0],U[i^1],C[1],k)>min(k*(p-B[i]),M-C[i]*max(0,d-k)):return False
  for j in range(2):
   M=U[i^j]*C[j]
   for k in range(1,min(U[i^j],C[j])+1):
    if k*min(p,U[i^j]+C[j]-k)>min(k*(p-B[i]),M-C[i]*max(0,D[i][j]-k)):return False
 return True

def terminal2(row):
 b,c,s,t,B,C,A,S,U,D=data(row);h=s-b-c-t
 if disjoint(*B,*C,*S):return 'D'
 if h<0:return 'h'
 lb=1
 for k in range(1,min(b,c)+1):
  M=0
  for z in range(2):
   R0=mass(B[0],B[z],B[1],B[z^1],k);E=mass(B[0],C[z],B[1],C[z^1],k)
   M+=max(0,k*(R0+E)-k*k*S[z])
  lb=max(lb,(M+b*c-1)//(b*c))
 for e in range(2):
  for l0 in range(min(B[0],B[e])+1):
   for l1 in range(min(B[1],B[e^1])+1):
    L=(l0,l1)
    if sum(L)<lb:continue
    if e==0 and any(0<B[i]<p and L[i]==B[i] for i in range(2)):continue
    Z=tuple(min(U[z^e],S[z]-max(K(A[0],L[z]),K(A[1],L[z^1]))) for z in range(2))
    if min(Z)<0 or sum(Z)<t:continue
    for p0 in range(min(B[0]-L[0],C[e])+1):
     for p1 in range(min(B[1]-L[1],C[e^1])+1):
      P=(p0,p1)
      if not sum(P):continue
      W=tuple(B[i]-L[i]-P[i] for i in range(2));w=sum(W)
      if w>h:continue
      if any(P[i] and sum(min(C[j],Z[i^j]) for j in range(2))<t for i in range(2)):continue
      rmax=tuple(min(S[j^k^e]-A[j^e] for k in range(2) if L[k]) for j in range(2))
      ymin=tuple(max(0,A[j]-A[j^e]-W[j],*(D[i^e][j] for i in range(2) if P[i])) for j in range(2))
      ymax=tuple(min(C[j],t+h-w,rmax[j]-W[j]) for j in range(2))
      if any(ymin[j]>ymax[j] for j in range(2)):continue
      for y0 in range(ymin[0],ymax[0]+1):
       for y1 in range(max(ymin[1],t-y0),min(ymax[1],t+h-w-y0)+1):
        Y=(y0,y1);R=(y0+W[0],y1+W[1])
        if any(P[i] and (sum(min(Y[j],Z[i^j]) for j in range(2))<t or P[i]*t>sum(G(P[i],Y[j],Z[i^j]) for j in range(2))) for i in range(2)):continue
        if any(P[i] and (D[i^e][j]>min(Y[j],Z[i^j]) or P[i]*D[i^e][j]>G(P[i],Y[j],Z[i^j])) for i in range(2) for j in range(2)):continue
        ok=True
        for i in range(2):
         if not P[i]:continue
         for k in range(2):
          if not L[k]:continue
          n=K(P[i],L[k]);f=i^k^e
          for j in range(2):
           z=i^j;slack=S[z]-A[z^k]-R[z^k^e]
           assert slack>=0
           lower=max(0,D[i^e][j]-slack)
           if not popular_possible(Y[j],R[j^f],lower,n):ok=False;break
           if f==0 and not near_period_possible(R[j],R[j]-lower,n):ok=False;break
          if not ok:break
          totlower=max(0,t-(s-b-c-sum(R)))
          if n*totlower>sum(Y[j]*R[j^f] for j in range(2)):ok=False;break
          for k0 in range(min(Y[0],R[f])+1):
           for k1 in range(min(Y[1],R[1^f])+1):
            if k0+k1>=totlower:continue
            cap=sum(Y[j]*R[j^f]-kk*min(p,Y[j]+R[j^f]-kk) for j,kk in enumerate((k0,k1)))
            if n*(totlower-k0-k1)>cap:ok=False;break
           if not ok:break
          if not ok:break
         if not ok:break
        if ok:return 'keep'
 return 'terminal-fiber'

if __name__=='__main__':
 count=Counter()
 for line in sys.stdin:
  row=tuple(map(int,line.split()));m=row[4+anchor(row)]
  if m not in (12,13):continue
  kind=terminal2(row)
  if kind in ('keep','D') and not degree_mass(row):kind='degree-mass'
  count[m,kind]+=1
  if kind in ('keep','D'):print(*row)
  else:print('EXCLUDED',*row,kind,file=sys.stderr)
 print(dict(count),file=sys.stderr)
