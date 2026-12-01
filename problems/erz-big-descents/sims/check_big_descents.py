"""Exact replay of ERZ 4.2 and 4.7 (length-three scope)."""
from itertools import permutations, combinations
from collections import Counter
from math import comb
from functools import lru_cache
P = tuple(''.join(map(str,p)) for p in permutations((1,2,3)))
ALL = frozenset(P)
def S(s): return frozenset(s.split())
def C(n,k): return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def allowed(n,S0):
 if n<=2: return list(permutations(range(1,n+1)))
 return [w[:i]+(n,)+w[i:] for w in allowed(n-1,S0) for i in range(n)
         if patterns(w[:i]+(n,)+w[i:])<=S0]
def patterns(w):
 return frozenset(''.join(str(1+sum(a>b for b in t)) for a in t) for t in combinations(w,3))
def D(w):return frozenset(i+1 for i in range(len(w)-1) if w[i]>w[i+1]+1)
def hist(wds):return Counter(len(D(w)) for w in wds)
G0=[S(x) for x in ('123 132','123 213','123 321','132 321','213 321')]
G1=[S(x) for x in ('123 231','123 312','231 321','312 321')]
G2=[S(x) for x in ('123 132 231','123 213 231','123 132 312','123 213 312','123 231 321','123 312 321','132 231 321','132 312 321','213 231 321','213 312 321')]
G3=[S(x) for x in ('123 132 321','123 213 321','132 213 321')]
G4=[S(x) for x in ('132 213 231','132 213 312','132 231 312','213 231 312')]
def formula(n,s):
 if n<=2:return Counter({0:1 if n<2 else 2})
 if n==3:return +Counter({0:len(s-S('231 312')),1:len(s&S('231 312'))})
 if s in [S('123'),S('321')]:return Counter({0:1})
 if s in G0:return Counter({0:2})
 if s in G1:return Counter({0:1,1:1})
 if s in G2:return Counter({0:2,1:n-2})
 if s in G3:return Counter({0:n})
 if s==S('123 231 312'):return Counter({0:1,1:n-1})
 if s==S('123 132 213'):
  return Counter({0:sum(C(n-k,k) for k in range(n//2+1))})
 if s==S('231 312 321'):
  ans=Counter()
  for k in range(n//2+1):
   l=n-2*k
   if l==0:ans[k-1]+=1
   else:
    for r in range(1,min(l,k+1)+1):ans[k-1+r]+=C(k+1,r)*C(l-1,r-1)
  return +ans
 if n==4:
  if s==S('132 213'):return Counter({0:1})
  if s==S('231 312'):return Counter({1:1})
  if s in G4:return Counter({int('231' in s and '312' in s):1})
 return Counter()
def mon(wds,alpha):
 cuts={sum(alpha[:i]) for i in range(1,len(alpha))}
 return sum(D(w)<=cuts for w in wds)
TABLE=[('132',(1,3),7,(3,1),6),('123 132',(1,1,2),6,(1,2,1),5),('213',(1,3),6,(3,1),7),('123 213',(1,1,2),6,(1,2,1),5),('132 213',(1,1,2),6,(1,2,1),5),('123 132 213',(1,1,2),4,(1,2,1),2),('321',(1,1,2),11,(1,2,1),10),('123 321',(1,1,2),3,(1,2,1),2),('132 321',(1,3),4,(3,1),3),('123 132 321',(1,1,2),1,(1,2,1),0),('213 321',(1,3),3,(3,1),4),('123 213 321',(1,1,2),1,(1,2,1),0),('123 132 213 321',(1,1,2),1,(1,2,1),0)]
@lru_cache(None)
def partitions(n,cap):
 if n==0:return ((),)
 return tuple((k,)+p for k in range(1,min(n,cap)+1) for p in partitions(n-k,k))
@lru_cache(None)
def rowwords(p):
 if not p:return ((),)
 ans=[]
 for i,k in enumerate(p):
  if i+1<len(p) and p[i+1]==k:continue
  q=p[:i]+((k-1,) if k>1 else ())+p[i+1:]
  ans.extend(w+(i,) for w in rowwords(q))
 return tuple(ans)
def schur_coef(p):
 if not p:return 1
 d=sum(k>=i+1 for i,k in enumerate(p))
 if d==1:
  a=p[0]-1;b=len(p)-1
  return 1+a if b==0 else a if b==1 else 0
 if d==2:
  a1=p[0]-1;a2=p[1]-2
  b1=len(p)-1;b2=sum(k>=2 for k in p)-2
  return (a1-a2)*(2 if b1-b2==1 else 1 if b1-b2==2 else 0)
 return 0
if __name__=='__main__':
 checks=0
 for k in range(4):
  for ss in combinations(P,k):
   s=frozenset(ss)
   for n in range(10):
    assert hist(allowed(n,s))==formula(n,s),(n,s,hist(allowed(n,s)),formula(n,s));checks+=1
 print('4.2 exact checks:',checks)
 for x,a,u,b,v in TABLE:
  w=allowed(4,ALL-S(x));assert (mon(w,a),mon(w,b))==(u,v),(x,mon(w,a),mon(w,b));assert u!=v
 print('4.7 degree-four exclusions:',len(TABLE))
 for n in range(9):
  actual=Counter(D(w) for w in allowed(n,ALL-S('123')))
  want=Counter()
  for p in partitions(n,n):
   c=schur_coef(p)
   if c:
    for w in rowwords(p):want[frozenset(i+1 for i in range(n-1) if w[i]<w[i+1])]+=c
  assert actual==want,(n,actual,want)
 print('123 Schur expansion exact descent-set comparisons n=0..8: passed')
