#!/usr/bin/env python3
"""Explicit F4 rank-five one-high paired core, exact direct point census.
F4 is GF(2)[w]/(w^2+w+1); K=F4[t]/(t^3+w).
The six columns define a genuinely F2-linear label twist, not F4-linear.
"""
from collections import Counter
MUL=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
B=(52,20,21,26,39,42)
A=((0,0,0,0,0,0,0,2,0),(0,1,0,0,3,0,0,2,0),
   (0,0,3,2,0,0,1,1,2),(0,0,3,2,1,1,3,0,3),
   (2,1,2,2,1,0,2,3,2),(0,1,1,0,2,2,2,0,1))
def mul(a,b):
 c=[0]*5
 for i in range(3):
  for j in range(3):c[i+j]^=MUL[(a>>(2*i))&3][(b>>(2*j))&3]
 for i in (4,3):c[i-3]^=MUL[c[i]][2]
 return c[0]|c[1]<<2|c[2]<<4
def power(a,n):
 r=1
 while n:
  if n&1:r=mul(r,a)
  a=mul(a,a);n>>=1
 return r
def tr(a):
 r=a^power(a,4)^power(a,16);assert 0<=r<4;return r

def twist(a):
 r=0
 for k,x in enumerate(B):
  if a>>k&1:r^=x
 return r

def mat_eval(coeff,w):
 y=0
 for i in range(3):
  a=0
  for j in range(3):a^=MUL[coeff[3*i+j]][(w>>(2*j))&3]
  y|=a<<(2*i)
 return y

def offset(a,w):
 r=0
 for k,C in enumerate(A):
  if a>>k&1:r^=mat_eval(C,w)
 return r
def G(a,w):
 z=mul(a,w);return tr(z)|(tr(mul(4,z))<<2)
def F(a,x):return mul(twist(a),x)
assert len({twist(a) for a in range(64)})==64
assert any(twist(mul(2,a))!=mul(2,twist(a)) for a in range(64))
assert all(power(a,63)==1 for a in range(1,64))
c=4;assert tr(c)==tr(mul(c,4))==0
collapsed=0
for d in range(1,64):
 w=mul(c,power(d,62));mu=mul(c,power(twist(d),62));s=tr(mul(mu,w));r=tr(mul(mu,offset(d,w)))
 assert G(d,w)==0 and w and mu
 assert tr(mul(mu,twist(d)))==tr(mul(mu,mul(twist(d),4)))==0
 assert r not in {0,s}
 collapsed+=s==0
assert collapsed==9
def pack(u,w,x,v):return u|(w<<4)|(x<<10)|(v<<14)
seen={};overlap=Counter()
def check_space(pts,label,side):
 assert len(pts)==1023 and 0 not in pts
 for p in pts:
  if p in seen:
   assert seen[p]==(label,0) and side==1,(p,seen[p],label,side)
   overlap[label]+=1;seen[p]=(label,1)
  else:seen[p]=(label,side)
for side in (0,1):
 pts={pack(u,0,u if side else 0,v) for u in range(16) for v in range(64)}-{0}
 check_space(pts,64,side)
for a in range(64):
 for side in (0,1):
  pts={pack(G(a,w),w,x,F(a,x)^offset(a,w)^(w if side else 0))
       for w in range(64) for x in range(16)}-{0}
  check_space(pts,a,side)
assert len(overlap)==65 and overlap[64]==63 and all(overlap[a]==15 for a in range(64))
assert sum(overlap.values())==1023 and len(seen)==131967
assert 4**10-1-len(seen)==896*(4**5-1)
print('non-F4-linear twist bijective; 63 difference checks PASS; collapsed=9')
print('130 five-spaces; 131967 distinct nonzero points; 1023 doubled; holes=916608; PASS')
