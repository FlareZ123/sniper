#!/usr/bin/env python3
"""Exact central quotient obstruction and repeated endpoint count classification."""
from itertools import product,combinations_with_replacement
from collections import Counter
from fractions import Fraction
I=(1,0,0,1)
def mm(a,b):return tuple((a[2*(i//2)]*b[i%2]+a[2*(i//2)+1]*b[2+i%2])%5 for i in range(4))
def inv(a):return (a[3],-a[1]%5,-a[2]%5,a[0])
Q={I}
while len(Q)<8:Q|={mm(q,g) for q in Q for g in ((0,1,4,0),(0,2,2,0))}
H=[I]+[h for h in product(range(5),repeat=4) if h!=I and (h[0]*h[3]-h[1]*h[2])%5==1 and all(mm(mm(h,q),inv(h)) in Q for q in Q)]
assert len(H)==24
mt=[[H.index(mm(a,b)) for b in H] for a in H]
z=H.index((4,0,0,4));opp=mt[z];R=[g for g in range(24) if g<opp[g]];rep=lambda g:min(g,opp[g]);idx={g:i for i,g in enumerate(R)}
seen=set();reps=[]
for tail in combinations_with_replacement(range(24),4):
 k=(0,)+tail
 if k in seen:continue
 reps.append(k)
 seen.update(tuple(sorted(mt[mt[l][h]][r] for h in k)) for l in range(24) for r in range(24))
assert len(reps)==413

def rank(A):
 A=[[Fraction(x) for x in row] for row in A];n=len(A);r=0
 for j in range(len(A[0])):
  i=next((i for i in range(r,n) if A[i][j]),None)
  if i is None:continue
  A[i],A[r]=A[r],A[i];v=A[r][j];A[r]=[x/v for x in A[r]]
  for i in range(r+1,n):
   if A[i][j]:
    v=A[i][j];A[i]=[x-v*y for x,y in zip(A[i],A[r])]
  r+=1
 return r

def matrix(k,sign):
 A=[[0]*12 for _ in R]
 for i,g in enumerate(R):
  for h in k:
   t=mt[g][h];A[i][idx[rep(t)]]+=1 if t==rep(t) else sign
 return A
sing=[];odd=[];ranks=Counter();repeat=[k for k in reps if len(set(k))<5]
for k in repeat:
 a,b=rank(matrix(k,1)),rank(matrix(k,-1));ranks[a,b]+=1
 if a<12:sing.append(k)
 if b<12:odd.append(k)
print('repeated orbits',len(repeat),'ranks',dict(sorted(ranks.items())))
print('even-singular',sing);print('odd-singular',odd)
assert len(sing)==8 and len(odd)==2 and not set(sing)&set(odd)
# For one invertible endpoint, enumerate nonuniform integer counts on even-singular orbits.
# Odd component is invertible, so n is even. Each of its 12 entries is in [0,5].
def solutions(k):
 A=[row+[5] for row in matrix(k,1)];piv=[];free=[];r=0
 for c in range(12):
  i=next((i for i in range(r,12) if A[i][c]%7),None)
  if i is None:free.append(c);continue
  A[r],A[i]=A[i],A[r];v=pow(A[r][c]%7,-1,7);A[r]=[x*v%7 for x in A[r]]
  for i in range(12):
   if i!=r:
    v=A[i][c];A[i]=[(x-v*y)%7 for x,y in zip(A[i],A[r])]
  piv.append(c);r+=1
 for t in product(range(6),repeat=len(free)):
  n=[0]*12
  for i,v in zip(free,t):n[i]=v
  for i,j in enumerate(piv):n[j]=(A[i][-1]-sum(A[i][c]*n[c] for c in free))%7
  if max(n)>5 or sum(n)!=12 or min(n)==1:continue
  if any(sum(row[j]*n[j] for j in range(12))!=5 for row in matrix(k,1)):continue
  yield [n[idx[rep(g)]] for g in range(24)]
V=list(product(range(5),repeat=2))[1:]
neg=lambda v:tuple(-x%5 for x in v)
sub=lambda a,b:tuple((x-y)%5 for x,y in zip(a,b))
tri={frozenset((u,neg(u),v,neg(v),sub(u,v),neg(sub(u,v)))) for u in V for v in V if (u[0]*v[1]-u[1]*v[0])%5}
act=lambda h,v:((H[h][0]*v[0]+H[h][1]*v[1])%5,(H[h][2]*v[0]+H[h][3]*v[1])%5)
for k in sing:
 nlist=list(solutions(k));assert len(nlist)==14
 for n in nlist:
  Z=[g for g in range(24) if not n[g]];assert any(any(t<=set(act(h,d) for h in Z) for t in tri) for d in V)
 print(k,dict(Counter(n.count(0) for n in nlist)))
print('PASS: eight even-singular orbits, 112 nonuniform count vectors')

# Both endpoints even-singular: odd component remains invertible, so n is even.
stat=Counter();zero=Counter();maxfree=0
for a,e in product(sing,repeat=2):
 A=[[0]*12 for _ in range(12)]
 for j,h in enumerate(R):
  for x,y in product(a,e):
   t=mt[mt[x][h]][y];A[idx[rep(t)]][j]+=1
 assert all(max(A[i][j] for i in range(12))>=4 for j in range(12))
 B=[row+[25] for row in A];piv=[];free=[];r=0
 for j in range(12):
  i=next((i for i in range(r,12) if B[i][j]%7),None)
  if i is None:free.append(j);continue
  B[i],B[r]=B[r],B[i];v=pow(B[r][j]%7,-1,7);B[r]=[x*v%7 for x in B[r]]
  for i in range(12):
   if i!=r:
    v=B[i][j];B[i]=[(x-v*y)%7 for x,y in zip(B[i],B[r])]
  piv.append(j);r+=1
 maxfree=max(maxfree,len(free));cnt=0;z=Counter()
 for t in product(range(7),repeat=len(free)):
  if sum(t)>12:continue
  n=[0]*12
  for j,v in zip(free,t):n[j]=v
  for i,j in enumerate(piv):n[j]=(B[i][-1]-sum(B[i][k]*n[k] for k in free))%7
  if sum(n)!=12 or min(n)>0:continue
  if any(sum(x*y for x,y in zip(row,n))!=25 for row in A):continue
  cnt+=1;z[n.count(0)]+=1
 stat[cnt]+=1;zero.update(z)
assert stat=={140:64} and maxfree==5
assert zero=={4:2432,5:2304,3:2304,6:1024,2:768,1:128}
print('PASS: two-sided counts',stat,'total',sum(k*v for k,v in stat.items()),'zero pairs',zero)
