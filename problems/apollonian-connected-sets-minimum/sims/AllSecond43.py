from BoundarySecond43 import path, poly, graphs
from itertools import combinations, permutations, product
from functools import lru_cache
from random import Random

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 return tuple(c)
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b): c[i+j]+=x*y
 return tuple(c)
@lru_cache(None)
def a(k,m,j):
 if m==0 or j==0:return (1,)
 return add(a(k,m-1,j-1),(0,)+a(k,m-1,k))
@lru_cache(None)
def pp(k,n):
 if n==0:return (0,)
 return add(pp(k,n-1),(0,)+a(k,n-1,k))
def pad(x,n):return x+(0,)*(n-len(x))
def ge(a,b):
 n=max(len(a),len(b));return all(x>=y for x,y in zip(pad(a,n),pad(b,n)))
def star(k,arms):
 result=(0,)
 for m,p in arms:result=add(result,pp(k,m))
 for s in range(1,1<<(k+1)):
  x=(0,)*s.bit_count()+(1,)
  for m,p in arms:x=mul(x,a(k,m,max(p[i] for i in range(k+1) if s>>i&1)))
  result=add(result,x)
 return result
def merge(k,A,B):
 m,p=A;n,q=B
 if m>=k:r=p
 else:
  r=list(p)
  high=sorted((i for i in range(k+1) if p[i]>=m),key=lambda i:q[i])
  for z,i in enumerate(high,m):r[i]=z
  r=tuple(r)
 assert all(min(p[i],m)==min(r[i],m) and r[i]<=m+q[i] for i in range(k+1) if p[i])
 return (m+n,r)
def nonpath(k,A,B):
 m,p=A;n,q=B
 p=tuple(min(m,x) for x in p);q=tuple(min(n,x) for x in q)
 return any(p[i]>p[j] and q[i]>q[j] for i in range(k+1) for j in range(k+1))
def verify(k,arms):
 n=k+1+sum(m for m,_ in arms);p=pp(k,n);q=star(k,arms)
 assert q!=p
 if n>=2*k+2:gap=(0,0,0)+a(k,n-2*k-2,k)
 else:gap=(0,0,0,1)
 assert ge(q,add(p,gap)),(k,arms,q,add(p,gap))
 pairs=[(i,j) for i,j in combinations(range(3),2) if nonpath(k,arms[i],arms[j])]
 if not pairs:
  assert n<=2*k+2,(k,arms)
 else:
  i,j=pairs[0];l=3-i-j
  M=merge(k,arms[i],arms[l]);R=arms[j]
  t=star(k,[M,R]);assert ge(q,t) and t!=p
  assert nonpath(k,M,R)
  assert ge(t,add(p,gap))
 return not pairs
def run():
 for k,n in [(1,8),(2,8),(3,8),(4,9)]:
  p=tuple(poly(path(n,k)));assert p==pad(pp(k,n),n+1)
  gap=(0,0,0)+a(k,n-2*k-2,k) if n>=2*k+2 else (0,0,0,1)
  count=nonp=0
  for g,_ in graphs(n,k):
   q=tuple(poly(g));count+=1
   if q!=p:
    assert ge(q,add(p,gap)),(n,k,g,q,add(p,gap));nonp+=1
  print('all k-trees',k,n,count,nonp,flush=True)
 count=small=0;k=2;ps=list(permutations(range(k+1)))
 for ms in product(range(1,5),repeat=3):
  for ranks in product(ps,repeat=3):
   small+=verify(k,list(zip(ms,ranks)));count+=1
 print('exhaustive three-arm',k,count,'all pairs path',small,flush=True)
 rng=Random(43);count=small=0
 for k in range(1,9):
  for _ in range(100):
   arms=[]
   for _ in range(3):
    p=list(range(k+1));rng.shuffle(p);arms.append((rng.randint(1,2*k+4),tuple(p)))
   small+=verify(k,arms);count+=1
 print('seeded wider three-arm',count,'all pairs path',small,flush=True)
if __name__=='__main__':run()
