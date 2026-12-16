"""Exact certificate check, no optimization solver. Run Python 3 + NumPy."""
import numpy as np
from math import comb
CERT = np.array([list(map(int,l.split())) for l in '''
-107 -29 470 218 -256 73 -172 3411 507 -3293 -490 -1536 1283 1031 -2362 -1635 316 1005 10001 8303 1968 -1325 10001 89 -363 1099 -1025 1187 888
0 0 -99 0 0 0 0 0 83 0 0 0 0 529 446 628 810 -8 0 0 0 0 0 0 0 0 0 0 1000
-42 10 82 173 48 -42 -25 820 704 -736 -757 -369 406 1001 -735 -667 797 385 943 1001 653 -290 1001 476 -363 147 -214 182 1000
-355 370 497 211 302 393 93 2992 -199 -1277 -2726 2020 1176 84 -503 548 -319 137 7158 8901 10001 -1136 10001 -3289 -1323 2674 505 425 10000
-162 34 1018 575 34 -162 -97 3101 -4644 -4557 -4079 -1402 1535 8921 9918 10001 3947 -1846 10001 8762 3239 -2024 6691 2188 -2055 556 -815 686 0
-243 389 -9999 -9999 50 -1546 81 342 -9999 -9999 -2030 2959 373 -9999 -9999 -9999 -9999 -9999 -9999 -9999 -9999 -9999 10001 4520 -982 10001 714 235 0
-201 338 -9999 113 -9999 -201 -318 86 -9999 -1720 -9999 -354 2001 -9999 -9999 -9999 -9999 -9999 -9999 -9999 10001 -6628 -9999 -9999 -9999 689 -1752 1543 0
'''.strip().splitlines()],dtype=np.int64)
assert CERT.shape==(7,29) and np.all(CERT[:,-1]>=0)
def comps(n,k):
 if k==1:
  yield (n,);return
 for a in range(n+1):
  for b in comps(n-a,k-1):yield (a,)+b
pairs=[(i,j) for i in range(7) for j in range(i,7)]
def pair(h):return np.array([h[i]*h[j] if i!=j else comb(h[i],2) for i,j in pairs],np.int64)
lines=np.array([b for b in comps(12,7) if sum(i*x for i,x in enumerate(b))%11==8],np.int64)
assert len(lines)==1687
P=np.array([pair(b) for b in lines],np.int64)
I=np.all(lines==[10,0,1,0,0,0,1],axis=1).astype(np.int64)
P=np.column_stack([P,I])
z=np.array([[c*i%11 for i in range(7)] for c in range(1,11)])
r=np.array([8*c%11 for c in range(1,11)])
line_s=(lines@z.T-r)//11
min_z=np.array([[min(z[c,i] for i,x in enumerate(b) if x) for c in range(10)] for b in lines])
maxpair_z=np.array([[sum(sorted([z[c,i] for i,x in enumerate(b) for _ in range(x)],reverse=True)[:2]) for c in range(10)] for b in lines])
def hist(e):
 W=96+11*e;C=616-33*e;E=C-2*W
 h=[]
 def rec(a,left):
  i=len(a)+1
  if i==6:
   w=W-sum(j*x for j,x in enumerate(a,1)); n0=133-sum(a)-w//6
   if w>=0 and w%6==0 and n0>=0 and left%22==0:h.append((n0,)+tuple(a)+(w//6,))
   return
  c=i*(6-i)
  for j in range(left//c+1):rec(a+[j],left-c*j)
 rec([],E)
 return h
def transform(h):
 Z=z@h
 if np.any((Z-12*r)%11):return
 d=(Z-12*r)//11
 if h[0] and np.any(d<0):return
 if np.any((Z[:,None]-z)[:,np.array(h)>0]<12*((r[:,None]-z)%11)[:,np.array(h)>0]):return
 D=(z*(r[:,None]-z))@h
 if np.any(D%11):return
 V=d*d+(r-12)*d+r*r-r-D//11
 if np.any(V<0) or np.any(V%2) or np.any(V>10*(r+12*d)):return
 return d
for e,counts in [(6,(236,61)),(5,(1519,847))]:
 hs=hist(e);tr=0
 for h in hs:
  d=transform(h)
  if d is None:continue
  tr+=1
  S=(616-33*e-sum(i*(8-i)*h[i] for i in range(7)))//11
  C=min(h[6]*h[2],S//2*(h[6]+h[2]))
  b=np.append(pair(h),C)
  mask=np.all(lines<=h,axis=1)&np.all(line_s<=d+min_z,axis=1)&np.all(line_s>=maxpair_z-r-10*d,axis=1)
  A=P[mask]
  assert np.any((CERT@b<0)&np.all(A@CERT.T>=0,axis=0)),(e,h)
 assert (len(hs),tr)==counts
 print('PASS',e,len(hs),tr,'all certified')
