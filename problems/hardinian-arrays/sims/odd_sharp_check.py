"""Exact replay for odd-defect sharp cutoff; run beside hardinian_agent33.py."""
from itertools import product,combinations
from math import comb
from functools import lru_cache
from collections import defaultdict
from fractions import Fraction

def penalty(words):
 return sum(max([0]+[sum(b[:l])-sum(a[:l]) for l in range(1,len(a)+1)]) for a,b in zip(words,words[1:]))
for m,w in [(1,1),(1,2),(1,3),(1,4),(1,5),(2,1),(2,2),(2,3),(3,1),(3,2)]:
 p=2*m+1; W=list(product((0,1),repeat=w)); n=0
 for words in product(W,repeat=p):
  if penalty(words)==m*w:
   n+=1
   if words[0][0]==1:
    assert words[1:]==tuple((0,)*w if i%2==0 else (1,)*w for i in range(p-1))
 assert n==(m*w+1)*2**w,(m,w,n)
 print('A:',m,w,n,flush=True)

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def det(M):
 A=[list(map(Fraction,r)) for r in M];d=Fraction(1);n=len(M)
 for i in range(n):
  j=next((j for j in range(i,n) if A[j][i]),None)
  if j is None:return 0
  if j!=i:A[i],A[j]=A[j],A[i];d=-d
  p=A[i][i];d*=p
  for j in range(i+1,n):
   q=A[j][i]/p
   for k in range(i+1,n):A[j][k]-=q*A[i][k]
 return int(d)

N=0
for k in range(2,10):
 for l in range(1,k):
  for aa in combinations(range(2,k+1),l):
   for uu in combinations(range(2,k),l-1):
    ds=[det([[C(t-2,a-2)]+[C(u-2,k-a) for u in reversed(uu)] for a in aa]) for t in range(2,k+1)]
    assert all(0<=d<=ds[-1] for d in ds),(k,aa,uu,ds)
    N+=len(ds)
 print('minors k:',k,N,flush=True)

from hardinian_agent33 import H,poly_value
@lru_cache(None)
def U(k,r):
 st=defaultdict(int)
 for h in range(min(r,k-1)+1):
  for a in combinations(range(2,k+1),h):st[(a,(),False)]=1
 for t in range(2,k+1):
  ns=defaultdict(int)
  for (a,hs,ex),v in st.items():
   for bs in product((0,1),repeat=len(a)):
    b=tuple(i+j for i,j in zip(a,bs))
    if len(set(b))<len(b): continue
    if b and b[0]<t:continue
    ht=hs+((t,) if b and b[0]==t else ())
    if len(ht)>2:continue
    et=ex or (t==k and bool(b) and b[-1]==k+1)
    ns[(tuple(i for i in b if t<i<=k),ht,et)]+=v
  st=ns
 return {(h,ex):v for (a,h,ex),v in st.items()}
for k in range(2,8):
 w=k-1
 for r in [3,5,7,9]:
  m=r//2;T=k+m*w;A=(m*w+1)*2**w
  us=U(k,r);u0=us.get(((),False),0);uk=us.get(((k,),False),0)
  q=sum(2**(t-2)*us.get(((t,),False),0) for t in range(2,k))
  E=-A*u0-2**(w-1)*uk+q
  assert E<0
  actual=poly_value([H(n,k,r) for n in range(T,T+r+1)],-1)-H(T-1,k,r)
  assert E==actual,(k,r,E,actual)
  print('odd exact discrepancy:',k,r,E,flush=True)
