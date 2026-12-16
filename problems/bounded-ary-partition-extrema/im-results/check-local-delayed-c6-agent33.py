from collections import Counter
from itertools import product
from functools import lru_cache

def clean(c): return {k:v for k,v in c.items() if v}
def mul(a,b):
 c=Counter()
 for i,v in a.items():
  for j,w in b.items(): c[i+j]+=v*w
 return clean(c)
def shapes(L):
 for band in [(-1,0,0,1),(-2,-1,0,1),(-1,0,1,2)]:
  for rs in product(range(1,L),repeat=4):
   if band[1]==band[2] and rs[1]>rs[2]: continue
   T=Counter(j*L+r for j,r in zip(band,rs)); cover=Counter(y for x in T.elements() for y in range(x,x+L)); cover.subtract(range(2*L))
   if all(v in (0,1) for v in cover.values()): yield dict(T)
def pair(L,T):
 lo=min(T); hi=max(T)-L
 return lo<0<hi and -lo+hi<=2*L and lo%L!=0 and hi%L!=0 and T==dict(Counter([lo,lo+L,hi,hi+L]))
def mask(L,e,E,T):
 u=Counter({0:1,L:1,e:-1,e+L:-1,e+E:1,e+E+L:1})
 for i,v in T.items():u[e+i]+=v
 return clean(u)
def sec0(u,r,L):return {j//L:v for j,v in mul(u,r).items() if j%L==0}
def coeff(u,L):
 @lru_cache(None)
 def b(n):
  if n<0:return 0
  if n==0:return 1
  return sum(v*b((n-j)//L) for j,v in u.items() if j<=n and (n-j)%L==0)
 return b
def test():
 total=pos=neg=0
 for L in range(7,13):
  valid=list(shapes(L)); n=0
  for T in valid:
   w=mul(mul(T,{0:1,1:1}),{0:1,L:-1,2*L:1}); ok=all(v>=0 for v in w.values()); assert ok==pair(L,T),(L,T,w)
   n+=ok
   for h in ([2,3,4] if total%17==0 else [2]):
    e=L**h;u=mask(L,e,e,T);R={0:1}
    for _ in range(h-1):R=sec0(u,R,L)
    b=coeff(u,L)
    for t,v in w.items():
     n0=e+t;assert sum(c*b(n0-j) for j,c in R.items())==v,(L,h,T,n0,v)
     if v<0: assert b(L**(h-1)*n0)==v;neg+=1
    pos+=ok
   total+=1
  assert n==(L-1)*(2*L-1),(L,n)
  print('L',L,'geometries',len(valid),'admitted',n,flush=True)
  T={-1:1,L-1:1,1:1,L+1:1}
  for e,E,n0 in [(L*L+L,L*L+L,L*L+2*L),(L*L+L**3,L*L+L**3,2*L*L+L**3),(L*L,2*L*L,2*L*L)]:
   assert coeff(mask(L,e,E,T),L)(n0)==-1
 print('total geometries',total,'admitted delay checks',pos,'negative coefficient checks',neg)
if __name__=='__main__':test()
