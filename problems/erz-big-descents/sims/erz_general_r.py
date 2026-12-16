"""Exact all-threshold distributions for length-three avoidance classes."""
from collections import Counter,defaultdict
from itertools import permutations,combinations
from functools import lru_cache
from math import comb,factorial
from fractions import Fraction
P=tuple(''.join(map(str,p)) for p in permutations((1,2,3)))
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def cat(n):return C(2*n,n)//(n+1)
def add(a,b,m=1,d=0):
 for k,v in b.items():a[k+d]+=m*v
 return a
def mul(a,b,d=0):
 c=Counter()
 for k,v in a.items():add(c,b,v,k+d)
 return c
def pair(n,r,s):
 if n<=1:return Counter({0:1})
 if s in ('213 231','132 312'):
  if n<=r:return Counter({0:2**(n-1)})
  return +Counter({k:2**(r-1)*C(n-r+1,2*k+1) for k in range(n)})
 if s in ('213 312','132 231','231 321','312 321'):
  a=Counter();q=r+1
  for k in range(n):
   if s in ('213 312','132 231'):
    b=C(n-1-r*k,k) if k else 1
    ex=n-1-(r+1)*k
   else:
    b=C(n-q*k,k)+C(n-1-q*k,k-1) if k else 1
    ex=n-1-(q+1)*k
   if not b:continue
   c=b*Fraction(2)**ex
   for j in range(k+1):a[j]+=c*C(k,j)*(-1)**(k-j)
  return +a
 if s in ('123 132','123 213','132 213'):
  M=[defaultdict(Counter) for _ in range(n+1)]
  for i in range(1,n+1):M[i][min(i,r+1)][0]+=1
  for i in range(1,n):
   for a,poly in M[i].items():
    for b in range(1,n-i+1):
     g=min(b,r+1)+(a-1 if s=='132 213' else int(a>=2))
     add(M[i+b][min(b,r+1)],poly,d=int(g>r))
  a=Counter()
  for v in M[n].values():a.update(v)
  return +a
 if s in ('123 231','123 312'):
  b=C(n-r,2);return +Counter({0:1+C(n,2)-b,1:b})
 if s in ('132 321','213 321'):
  b=C(n,2)-C(min(n,r+1),2);return +Counter({0:1+C(n,2)-b,1:b})
 if s=='231 312':return Counter({0:2**(n-1)})
 if s=='123 321':
  if n==2:return Counter({0:2})
  if n==3:return Counter({0:2,1:2}) if r==1 else Counter({0:4})
  if n==4:return Counter({0:1,1:2,2:1}) if r==1 else Counter({0:2,1:2}) if r==2 else Counter({0:4})
  return Counter()
 raise ValueError(s)
@lru_cache(None)
def tree_poly(n,r,s):
 if n==0:return {-1:Counter({0:1})}
 A=defaultdict(Counter)
 for l in range(n):
  m=n-1-l
  for i,p in tree_poly(l,r,s).items():
   for j,q in tree_poly(m,r,s).items():
    d=0 if l==0 else i+1+(m if s=='231' else 0)
    big=m>0 and j+(l if s=='132' else 0)>=r
    A[d].update(mul(p,q,int(big)))
 return dict(A)
@lru_cache(None)
def tree_total(n,r,s):
 a=Counter()
 for p in tree_poly(n,r,s).values():a.update(p)
 return a
@lru_cache(None)
def quad231(n,r):
 if n==0:return Counter()
 if n==1:return Counter({0:1})
 a=Counter();add(a,quad231(n-1,r),2)
 for j in range(1,min(r-1,n-2)+1):add(a,quad231(n-1-j,r),cat(j));add(a,quad231(n-1-j,r),-cat(j),1)
 for i in range(1,n-1):a.update(mul(quad231(i,r),quad231(n-1-i,r),1))
 assert min(a.values())>=0
 return +a
def keep(mask,k):
 ans=0
 for _ in range(k):
  if not mask:break
  bit=mask&-mask;ans|=bit;mask-=bit
 return ans
def insertion321(n,r):
 D={(0,0,False):Counter({0:1})};cap=(1<<r)-1
 for i in range(n):
  E=defaultdict(Counter)
  for (s,m,e),p in D.items():
   add(E[(s+1,((m<<1)|1)&cap,e)],p)
   for j in range(1,s+1):
    big=j>m.bit_count();new=(keep(m,j)<<1)&cap
    add(E[(j,new,big)],p,d=int(big)-int(j==s and e))
  D=E
 a=Counter()
 for p in D.values():a.update(p)
 return +a
def insertion123(n,r):
 D={(0,0,(),r+1):Counter({0:1})};cap=(1<<r)-1
 for i in range(n):
  E=defaultdict(Counter)
  for (s,m,g,a),p in D.items():
   big=bool(i and not m)
   add(E[(s+1,((m<<1)|1)&cap,((int(big),)+g if i else ()),min(r,a+1) if a<=r else r+1)],p,d=int(big))
   for j in range(1,s+1):
    old=int(g[j-1]) if j<s else 0
    big=(j+1>m.bit_count()) if j<s else a==r
    add(E[(j,(keep(m,j)<<1)&cap,g[:j-1],0)],p,d=int(big)-old)
  D=E
 a=Counter()
 for p in D.values():a.update(p)
 return +a
@lru_cache(None)
def stirling(n,k):
 if n==0:return int(k==0)
 if k<=0 or k>n:return 0
 return stirling(n-1,k-1)+k*stirling(n-1,k)
def unrestricted(n,r):
 a=Counter();m=max(1,n-r)
 for k in range(m):
  b=factorial(n-k)*stirling(m,m-k)
  for j in range(k+1):a[j]+=b*C(k,j)*(-1)**(k-j)
 return +a
def check():
 sets=[tuple(c) for k in (0,1,2) for c in combinations(P,k)]
 count=0
 for n in range(9):
  H={(r,s):Counter() for r in range(1,max(n,2)) for s in sets}
  for p in permutations(range(1,n+1)):
   support={''.join(str(1+sum(a>b for b in t)) for a in t) for t in combinations(p,3)}
   for s in sets:
    if support.isdisjoint(s):
     for r in range(1,max(n,2)):
      H[r,s][sum(a-b>r for a,b in zip(p,p[1:]))]+=1
  for (r,s),a in H.items():
   if len(s)==0:b=unrestricted(n,r)
   elif len(s)==2:b=pair(n,r,' '.join(s))
   elif s[0] in ('132','213'):b=tree_total(n,r,'132')
   elif s[0] in ('231','312'):
    b=tree_total(n,r,'231')
    if n:assert b==quad231(n,r),(n,r,b,quad231(n,r))
   elif s[0]=='321':b=insertion321(n,r)
   else:b=insertion123(n,r)
   assert a==b,(n,r,s,a,b)
   count+=1
  print('passed n',n,flush=True)
 assert count==660
 print(count,'exact histogram comparisons')
 p=quad231(20,4)
 assert [p[i] for i in range(9)]==[242701438,1757692590,2820603750,1446473610,275113968,20884254,643426,7370,14]
 try:import sympy as sp
 except ImportError:return
 x=sp.Symbol('x');P=sp.Poly(sum(v*x**k for k,v in p.items()),x)
 assert P.discriminant()<0 and P.count_roots(-sp.oo,sp.oo)==6
 print('r=4, n=20: exact non-real-rootedness certified')
if __name__=='__main__':check()
