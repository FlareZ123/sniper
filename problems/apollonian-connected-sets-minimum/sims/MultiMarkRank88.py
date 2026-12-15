from itertools import combinations
from random import Random
from collections import Counter
from functools import lru_cache

def sources(p,s):
    seen=1<<s[0];ans=0
    for h,v in enumerate(s[1:]):
        if not p[v]&seen:ans|=1<<h
        seen|=1<<v
    return ans

def rank(vs):
    b={}
    for v in vs:
        while v:
            h=v.bit_length()-1
            if h in b:v^=b[h]
            else:b[h]=v;break
    return len(b)

rng=Random(882027);tested=0
for n in range(5,12):
 for k in range(1,min(4,n-1)):
  for j in range(3,min(n,7)+1):
   @lru_cache(None)
   def path_dist(t):
    p=[((1<<min(v,k))-1)<<(v-min(v,k)) for v in range(t)]
    return Counter(sources(p,s) for s in combinations(range(t),j))
   for _ in range(80):
    p=[sum(1<<x for x in rng.sample(range(v),min(v,k))) for v in range(n)]
    t=rng.randint(3,5);b=rng.randint(1,min(j,t+1));m=rng.randint(1,min(j-1,j+1-b));hs=rng.sample(range(j-1),m)
    L=[[] for _ in range(j-1)]
    for h in hs:L[h]=[rng.randint(1,15) for _ in range(rng.randint(1,3))]
    f=[rank(v for h in hs if I>>h&1 for v in L[h]) for I in range(1<<(j-1))]
    patterns=rng.sample(range(1,1<<t),b);A=[0]*t
    for v in range(n):
     M=rng.choice([0]+patterns)
     for i in range(t):
      if M>>i&1:A[i]|=1<<v
    actual=0
    for S in combinations(range(n),j):
     sm=sum(1<<v for v in S)
     if all(sm&a for a in A):actual+=f[sources(p,S)]
    rhs=0
    for J in range(1<<t):
     U=0
     for i,a in enumerate(A):
      if J>>i&1:U|=a
     rhs+=(-1)**J.bit_count()*sum(f[I]*c for I,c in path_dist(n-U.bit_count()).items())
    assert actual<=rhs,(n,k,j,A,m,b,actual,rhs)
    tested+=1
print('PASS',tested,'multiple-mark GF(2) rank comparisons')
