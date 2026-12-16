#!/usr/bin/env python3
"""Finite morphism certificate and independent component regression."""
from itertools import product
M=('00110110','01001110','01110010')
L=len(M[0]); assert L==8 and all(len(w)==L for w in M)
def sf(w,even=False):
 return all(w[i:i+d]!=w[i+d:i+2*d] for d in range(2 if even else 1,len(w)//2+1,2 if even else 1) for i in range(len(w)-2*d+1))
S=[w for n in range(1,6) for w in product(range(3),repeat=n) if sf(w)]
assert len(S)==69
assert all(sf(''.join(M[i] for i in w),True) for w in S)
seams=0
for u,v in product(M,repeat=2):
 if u==v:continue
 assert u[:4]!=v[:4] and u[-4:]!=v[-4:]
 for j in range(1,L):
  for w in M:
   assert (u+v)[j:j+L]!=w;seams+=1
assert seams==126

def heights(k):
 if k==1:return [0]
 a=heights(k-1)[:k*(k-1)//2]
 if a[-1]!=k-2:a=[k-2-x for x in a]
 assert a[-1]==k-2
 return a+[k-1]+a[::-1]

def check(g,colors):
 groups={}
 for i,c in enumerate(colors):groups.setdefault(c,[]).append(i)
 todo={(x,y) for A in groups.values() for x in A for y in A if x!=y}
 total=0
 while todo:
  z=todo.pop();C=[z];A=set();B=set()
  for x,y in C:
   A.add(x);B.add(y)
   for u in g[x]:
    for v in g[y]:
     if (u,v) in todo:todo.remove((u,v));C.append((u,v))
  assert not A&B and not any(v in B for u in A for v in g[u])
  total+=1
 return total
for k in range(1,7):
 f=heights(k);assert len(f)==k*(k-1)+1 and max(f)==k-1
 assert all(abs(a-b)==1 for a,b in zip(f,f[1:]))
 check([[j for j in (i-1,i+1) if 0<=j<len(f)] for i in range(len(f))],f)

def strip(w,k=4):
 f=heights(k); m=len(f); b=''.join(M[i] for i in w); n=2*len(b)
 a=[(i%2)+(k//2)*int(x) for i,x in enumerate(b)]
 colors=[(c%2,(f[r]+((k//2)*(c//2%2) if c%2==0 else a[c//2]))%k) for c in range(n) for r in range(m)]
 g=[[(c+dc)*m+r+dr for dc,dr in ((1,0),(-1,0),(0,1),(0,-1)) if 0<=c+dc<n and 0<=r+dr<m] for c in range(n) for r in range(m)]
 return check(g,colors)
# Component traversal is diagnostic, not the proof of all lengths.
N=0
for w in S:
 if len(w)<=3:N+=strip(w)
print('PASS',len(S),seams,'height levels 1..6; strip jobs',len([w for w in S if len(w)<=3]),'components',N)
