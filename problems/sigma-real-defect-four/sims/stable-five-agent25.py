#!/usr/bin/env python3
import sys
from itertools import combinations
from collections import Counter
def det(a):
 n=len(a);a=[list(r) for r in a];prev=1;sign=1
 for k in range(n-1):
  if a[k][k]==0:
   j=next((j for j in range(k+1,n) if a[j][k]),None)
   if j is None:return 0
   a[k],a[j]=a[j],a[k];sign=-sign
  pivot=a[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=a[i][j]*pivot-a[i][k]*a[k][j];assert z%prev==0;a[i][j]=z//prev
  for i in range(k+1,n):a[i][k]=0
  prev=pivot
 return sign*a[-1][-1]
def hermite(q):
 d=len(q)-1;s=[d]
 for i in range(1,2*d-1):s.append(-sum(q[j]*s[i-j] for j in range(1,min(i-1,d)+1))-(i*q[i] if i<=d else 0))
 return [[s[i+j] for j in range(d)] for i in range(d)]
def real(q):
 H=hermite(q);d=len(H)
 if all(det([r[:k] for r in H[:k]])>0 for k in range(1,d+1)):return True
 for k in range(1,d+1):
  for S in combinations(range(d),k):
   if det([[H[i][j] for j in S] for i in S])<0:return False
 return True
if __name__=='__main__':
 cnt=Counter();bad=[];seen=set()
 for l in sys.stdin:
  a=list(map(int,l.split()));assert len(a)==8;q=tuple(a[:6]);assert q[0]==1 and q[5]>0 and q not in seen;seen.add(q);cnt[a[6]]+=1
  if not real(q):bad.append(a)
 print('distinct polynomial counts by witness order',cnt,'nonreal',len(bad))
 for a in bad:print(*a)
 assert cnt=={9:86,10:460,11:5981} and not bad
