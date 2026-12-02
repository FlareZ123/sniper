"""Projection-only determinant screen for the order-600 affine group."""
from itertools import product,combinations_with_replacement
from collections import Counter
p=5
I=(1,0,0,1);i=(0,1,4,0);j=(0,2,2,0);s=(1,1,2,3)
def mm(a,b):return tuple(sum(a[2*r+k]*b[2*k+c] for k in range(2))%p for r,c in product(range(2),repeat=2))
def neg(a):return tuple(-x%p for x in a)
Q={I,i,j,mm(i,j),neg(I),neg(i),neg(j),neg(mm(i,j))};H=[I]+sorted({mm(a,b) for a,b in product(Q,(I,s,mm(s,s)))}-{I});mt=[[H.index(mm(a,b)) for b in H] for a in H]
seen=set();K=[]
for A in combinations_with_replacement(range(24),4):
 A=(0,)+A
 if A in seen:continue
 K.append(A)
 seen.update(tuple(sorted(mt[mt[l][a]][r] for a in A)) for l,r in product(range(24),repeat=2))
assert len(K)==413
def span(A):
 B={0};todo=[0]
 while todo:
  x=todo.pop()
  for y in A:
   t=mt[x][y]
   if t not in B:B.add(t);todo.append(t)
 return sorted(B)
def rank(M,p):
 M=[r[:] for r in M];k=0
 for j in range(len(M[0])):
  r=next((r for r in range(k,len(M)) if M[r][j]%p),None)
  if r is None:continue
  M[r],M[k]=M[k],M[r];iv=pow(M[k][j]%p,-1,p)
  for r in range(k+1,len(M)):
   c=M[r][j]*iv%p
   if c:M[r]=[(a-c*b)%p for a,b in zip(M[r],M[k])]
  k+=1
 return k
stats=Counter();bad=[];good=[]
for z,A in enumerate(K):
 B=span(A);D=[[sum(mt[k][b]==t for b in A) for t in B] for k in B]
 r=rank(D,5);q=rank(D,2**61-1);ok=r==len(B)-1;stats[len(set(A)),len(B),q==len(B),ok]+=1
 (good if ok else bad).append(z)
print('good',len(good),'bad',len(bad))
for k,v in sorted(stats.items()):print(k,v)
assert len(good)==271 and len(bad)==142
assert sum(v for (s,b,u,o),v in stats.items() if s>=3 and u and not o)==107
assert sum(v for (s,b,u,o),v in stats.items() if s>=3 and u and o)==258
assert sum(v for (s,b,u,o),v in stats.items() if s>=3 and not u)==35
