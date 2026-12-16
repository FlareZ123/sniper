from collections import Counter
from math import comb
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 12
one=Counter({(0,0,0):1})
# Red peaks p, high marks h, low marks l. Blue pairs are indexed separately.
def mul(A,B,cap):
 c=Counter()
 for (p,h,l),a in A.items():
  for (q,i,j),b in B.items():
   if p+q<=cap:c[p+q,h+i,l+j]+=a*b
 return c
A=Counter({(p,1,0):1 for p in range(1,N+1)})
AA=mul(A,A,N);L=Counter({(0,0,1):1});LA=mul(L,A,N)
P=A+AA;C=L+A+LA+AA;H0=one+A+LA+AA;J=H0+P;PC=mul(P,C,N)
M=[one];M0=[one]
for d in range(1,N):
 cap=N-d
 v=mul(J,M[-1],cap)
 w=mul(H0,M0[-1],cap)
 for i in range(d-1):
  v+=mul(PC,mul(M[i],M[d-2-i],cap),cap)
  w+=mul(PC,mul(M[i],M0[d-2-i],cap),cap)
 M.append(v);M0.append(w)
expected=Counter()
for m in range(1,N):
 for (p,h,l),a in mul(A,M0[m-1],N-m).items():
  if a:expected[m,p,h,l]=a
actual=Counter();full=Counter();total=0
level=[()]
for n in range(N+1):
 for p in level:
  total+=1; w=sum(x>=i for i,x in enumerate(p,1));h=int(n>0 and p[0]>1);l=0
  for i in range(1,n):
   if p[i]-p[i-1]>1:
    if p[i]>=i+1:h+=1
    else:l+=1
  if n>=2 and all(max(p[:j])!=j for j in range(1,n)):actual[n-w,w,h,l]+=1
  full[n-w,w,h,l]+=1
 if n==N:break
 nxt=[]
 for p in level:
  for i in range(n,-1,-1):
   if i<n-1 and p[i]>p[i+1]:break
   nxt.append(p[:i]+(n+1,)+p[i:])
 level=nxt
assert expected==actual,(expected-actual,actual-expected)
# Check the full unrestricted Motzkin formula against same direct counts.
F=Counter({(0,p,0,0):1 for p in range(N+1)})
for m in range(1,N):
 for (p,h,l),a in mul(P,M[m-1],N-m).items():
  for r in range(N-m-p+1):F[m,p+r,h,l]+=a
assert F==full,(F-full,full-F)
print('321 avoiders',total,'refined primitive cells',len(actual),'full refined cells',len(full))
