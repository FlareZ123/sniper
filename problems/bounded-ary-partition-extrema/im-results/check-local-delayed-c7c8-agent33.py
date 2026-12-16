from collections import Counter
from itertools import product
from functools import lru_cache

def clean(c): return {k:v for k,v in c.items() if v}
def mul(a,b):
 c=Counter()
 for i,v in a.items():
  for j,w in b.items(): c[i+j]+=v*w
 return clean(c)
def binary(starts,L):
 d=Counter({0:-1,2*L:1})
 for x in starts:d[x]+=1;d[x+L]-=1
 t=0
 for k in sorted(d):
  t+=d[k]
  if t not in (0,1):return False
 return True
def mask(L,e,T):
 u=Counter({0:1,L:1,e:-1,e+L:-1,2*e:1,2*e+L:1})
 for i,v in T.items():u[e+i]+=v
 return clean(u)
def coeff(u,L):
 @lru_cache(None)
 def b(n):
  if n<0:return 0
  if n==0:return 1
  return sum(v*b((n-j)//L) for j,v in u.items() if j<=n and (n-j)%L==0)
 return b
def sec0(u,R,L):return {j//L:v for j,v in mul(u,R).items() if j%L==0}
def check():
 geom=neg=ex=section_checks=0
 for L in range(8,12):
  for c in ([7,8] if L>=9 else [7]):
   count=weak=0
   bands=[(-2,-1,0,1,2),(-2,-1,0,0,1),(-1,0,0,1,2)] if c==7 else [(-2,-1,0,0,1,2)]
   for band in bands:
    for rs in product(range(1,L),repeat=len(band)):
     if any(band[i]==band[i+1] and rs[i]>rs[i+1] for i in range(len(band)-1)):continue
     starts=[j*L+r for j,r in zip(band,rs)]
     if not binary(starts,L):continue
     T=Counter(starts);geom+=1
     fT=mul(T,{0:1,L:-1,2*L:1});G=mul(fT,{0:1,1:1})
     ok=min(G.values())>=0;strong=min(fT.values())>=0
     count+=strong;weak+=ok
     exceptional=(c==7 and band==bands[0] and rs==(rs[3]+2,rs[3]+2,rs[3]+1,rs[3],rs[3]))
     assert ok==(strong or exceptional)
     if exceptional:
      ex+=1
      for h in range(2,7):
       e=L**h;u=mask(L,e,T);r=rs[3]
       if r==L-3:u={2*e+L-j:v for j,v in u.items()};r=1
       assert coeff(u,L)(L**h*(e+L+r+1))==-1
       neg+=1
     if geom%97==0 or ok:
      for h in [2,3,4]:
       e=L**h;u=mask(L,e,T);R={0:1}
       for _ in range(h-1):R=sec0(u,R,L)
       b=coeff(u,L)
       for t,v in G.items():
        n=e+t
        assert sum(a*b(n-j) for j,a in R.items())==v,(L,c,rs,h,n,v)
        section_checks+=1
   assert count==(3 if c==7 else 1)*(L-1)**2,(L,c,count)
   assert weak==count+(L-3 if c==7 else 0)
   print(L,c,count,weak,flush=True)
 print('geometries',geom,'exceptional',ex,'negative witnesses',neg,'section identities',section_checks)
if __name__=='__main__':check()
