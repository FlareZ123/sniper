#!/usr/bin/env python3
"""Exact lower-bound certificate and explicit finite Cayley subgraph for chi_c=7/2."""
from itertools import product, pairwise
from collections import Counter

F=(1,0,-1,-1,-1,0,1)
WORDS=(
 '+-+-+-+000',
 '0+00+-+-+-',
 '0+-+0+0+-+',
 '00+-00+-0+',
 '000+-0+000',
 '+-+0+0+-+0',
 '+00+-+-+-0',
 '00+0+00+00',
 '0+000+00+0',
 '0+0++--0-0',
 '+0++--0-00',
 '00+0++--0-',
 '+0+-00-+0+',
)
LAM=[tuple({'+':1,'-':-1,'0':0}[t] for t in s) for s in WORDS]

def convolution(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def verify_signs():
 norms=[sum(map(abs,convolution(l,F))) for l in LAM]
 assert norms==[7]*9+[14]*4
 left={(1,)+w for w in product((-1,1),repeat=9)};counts=[]
 for l,B in zip(LAM,norms):
  covered={s for s in left if 7*abs(sum(x*y for x,y in zip(l,s)))>=3*B}
  counts.append(len(covered));left-=covered
 assert not left and sum(counts)==512
 u=(5,5,3,4,2,2,4,3)
 assert all(2<=x<=5 for x in u)
 assert all(sum(F[j]*u[(i+j)%8] for j in range(7))%7==0 for i in range(8))
 return norms,counts

ZERO=(0,)*6
P=[tuple(int(i==j) for i in range(6)) for j in range(6)]
for i in range(6,16):
 P.append(tuple(-P[i-6][j]+P[i-4][j]+P[i-3][j]+P[i-2][j] for j in range(6)))

def path_points(word):
 x=ZERO;out=[x]
 for k,sgn in word:
  x=tuple(a+sgn*b for a,b in zip(x,P[k]));out.append(x)
 return out

def relation(i):
 return [(i+j,s) for j,s in enumerate(F) if s]

def reversed_word(word):return [(k,-s) for k,s in reversed(word)]

def witness():
 V=set();E=set();swaps=0;cancellations=0
 def add(word):
  pts=path_points(word);assert pts[-1]==ZERO
  V.update(pts)
  for a,b in pairwise(pts):
   assert a!=b
   E.add(tuple(sorted((a,b))))
 for i in range(10):add(relation(i))
 for l in LAM:
  word=[]
  for i,s in enumerate(l):
   if s>0:word+=relation(i)
   elif s<0:word+=reversed_word(relation(i))
  add(word)
  for i in range(1,len(word)):
   j=i
   while j and word[j-1][0]>word[j][0]:
    word[j-1],word[j]=word[j],word[j-1];j-=1;swaps+=1;add(word)
  i=0
  while i+1<len(word):
   if word[i][0]==word[i+1][0] and word[i][1]!=word[i+1][1]:
    del word[i:i+2];cancellations+=1;add(word);i=max(0,i-1)
   else:i+=1
  count=Counter()
  for k,s in word:count[k]+=s
  target=convolution(l,F)
  assert all(count[k]==x for k,x in enumerate(target))
  assert len(word)==sum(map(abs,target))
 assert all(any(tuple(bi-ai for ai,bi in zip(a,b))==tuple(s*p for p in v) for s in (-1,1) for v in P) for a,b in E)
 return V,E,swaps,cancellations

if __name__=='__main__':
 norms,counts=verify_signs();print('norms:',norms,'newly covered:',counts)
 V,E,S,C=witness();print(f'Finite witness: {len(V)} vertices, {len(E)} edges, {S} square swaps, {C} inverse cancellations.')
