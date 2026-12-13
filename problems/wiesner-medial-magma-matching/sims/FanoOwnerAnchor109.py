#!/usr/bin/env python3
"""Standalone exact proof of a case-13 four-row obstruction.
No A106 domain, rank caps, branch order or pruning code is imported.
"""
from itertools import product,combinations
G=((8,2,2,0,0,0,0),(0,8,0,2,0,2,0),(0,0,8,2,0,0,2),(2,0,0,8,2,0,0),(0,2,0,0,8,0,2),(0,0,2,0,2,8,0),(2,0,0,0,0,2,8))
B=[(g[0]+7,)+g[1:] for g in G]
S=((2,7,6,0,3,0,1),(2,5,0,0,1,6,5),(2,3,4,6,0,4,0),(2,0,0,5,5,0,7))
MASKS=(3,5,3,5)
def comp(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for x in comp(n-a,k-1):yield(a,)+x
def ov(a,b):return sum(min(x,y)for x,y in zip(a,b))
def words(mask,owner=False):
 D=[]
 for b,g in enumerate(G):
  p=[z for z,x in enumerate(g)if x]
  if b in (0,3,6):p=[0]if mask>>(b//3)&1 else [z for z in p if z]
  if owner and b==4:p=[4]
  D.append(p)
 return [(w,tuple(w.count(z)for z in range(7)))for w in product(*D)]
def fits(h,c):return all(x>=y for x,y in zip(h,c))
assert all(sum(h)==19 for h in S)
assert all(ov(a,b)<=9 for a,b in combinations(S,2))
assert all(ov(a,b)<=9 for a in S for b in B)
sel=[sum(fits(h,c)for w,c in words(m,True))for h,m in zip(S,MASKS)]
assert [n>0 for n in sel]==[True,False,False,True]
W=words(1,True);low=[];checked=0
for tail in comp(18,6):
 checked+=1;h=(1,)+tail
 if h[4]>=9 or any(ov(h,g)>9 for g in B+list(S)):continue
 for w,c in W:
  if fits(h,c):low.append((h,w,tuple(x-y for x,y in zip(h,c))))
assert checked==33649
assert len(low)==5
assert sorted({h for h,w,a in low})==[(1,0,12,0,2,4,0),(1,0,13,0,2,3,0),(1,0,14,0,2,2,0)]
assert all(not any(a[z]>0 and S[3][z]>0 for z in range(1,7))for h,w,a in low)
print('compositions',checked,'low owner (hist,word) pairs',len(low),'selected owner word counts',sel)
for h,w,a in low:print(h,w,a)
assert 2+1+4<8
print('owner4 capacity <= 2+1+4=7 < 8: anchor impossible')
