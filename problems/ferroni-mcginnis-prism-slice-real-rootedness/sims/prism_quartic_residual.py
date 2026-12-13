"""Exhaustive residual for q=8,9, C<=k, K=k-C/2<q+1.
Integer bounded-composition DP and signed primitive pseudo-remainder Sturm.
"""
from math import comb,gcd
import sys

def trim(p):
 while p and p[-1]==0:p.pop()
 return p

def primitive(p):
 p=trim(p)
 if not p:return p
 g=gcd(*p)
 return [x//g for x in p]

def rem_pos(a,b):
 # Multiply by positive leading coefficient, so remainder scaling stays positive.
 b=[x if b[-1]>0 else -x for x in b];lc=b[-1];a=a[:]
 while len(a)>=len(b):
  k=len(a)-len(b);v=a[-1];a=[lc*x for x in a]
  for i,x in enumerate(b):a[k+i]-=v*x
  a=primitive(a)
 return a

def variations(s):
 s=[(x>0)-(x<0) for x in s if x]
 return sum(a!=b for a,b in zip(s,s[1:]))

def simple_negative(p):
 assert p and p[0]>0
 if len(p)==1:return True
 chain=[primitive(p[:]),primitive([j*p[j] for j in range(1,len(p))])]
 while len(chain[-1])>1:
  r=rem_pos(chain[-2],chain[-1]);
  if not r:return False # gcd not constant
  chain.append([-x for x in r])
 return variations([s[-1]*(-1)**(len(s)-1) for s in chain])-variations([s[0] for s in chain])==len(p)-1

def partitions(n,lo=1):
 if n==0:yield ()
 else:
  for a in range(lo,n+1):
   for tail in partitions(n-a,a):yield (a,)+tail

def count(m,k,caps):
 N=m*k;coeff=[1]+[0]*N
 for c in caps:
  width=m*c+1;s=0;nxt=[0]*(N+1)
  for j in range(N+1):
   s+=coeff[j]
   if j>=width:s-=coeff[j-width]
   nxt[j]=s
  coeff=nxt
 return coeff[N]

def hstar(k,active,f):
 caps=active+(k,)*f;n=len(caps);L=[count(m,k,caps) for m in range(n)]
 return trim([sum((-1)**j*comb(n,j)*L[i-j] for j in range(i+1)) for i in range(n)])

if __name__=='__main__':
 for q in map(int,sys.argv[1:] or (8,9)):
  Q=q+1;profiles=degrees=0
  for k in range(1,2*Q):
   for C in range(k+1):
    if 2*k-C>=2*Q:continue
    for a in partitions(C):
     if a and a[-1]>=k:continue
     H=hstar(k,a,Q);assert simple_negative(H),(q,k,a,H)
     profiles+=1;degrees+=len(H)-1
  print('PASS q',q,'profiles',profiles,'degrees',degrees,flush=True)
