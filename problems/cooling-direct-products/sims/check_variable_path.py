"""Exact formula for arbitrary nonempty path fibers."""
from itertools import product
import random,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'cooling-lexicographic-spectrum'/'sims'))
from check_spectrum import cooling
# category h, max nonneighbors, edges; K1,K2,I2,I3
H=[(1,0,[]),(2,0,[(0,1)]),(2,1,[]),(3,2,[])]

def formula(cats):
 n=len(cats);h=[H[c][0] for c in cats];D=[H[c][1] for c in cats];sig=[int(d>=1) for d in D]
 if n<=3:
  if n==2 and max(D)==0:return 2,1
  maxnon=max(D[i]+sum(h[j] for j in range(n) if abs(j-i)>1) for i in range(n))
  return 2+int(maxnon>=2),2
 W=max(j-i+sig[i]+sig[j] for i in range(n) for j in range(i+1,n))
 e=(W+2)//2
 if e==2:return 3,2
 for i in range(n):
  for j in range(n):
   if i==j:continue
   s=abs(j-i)
   if s+sig[i]>=2*e-1:return e+1,e
   for a in range(1,2+sig[i]):
    for b in (1,2):
     if b==1 and h[j]<2:continue
     if b==2 and D[j]<2:continue
     if a+b<=e and s>=2*e-a-b:return e+1,e
 return e,e

def graph(cats):
 n=len(cats);off=[0];E=[]
 for i,c in enumerate(cats):
  h,D,es=H[c];E.extend((off[i]+u,off[i]+v) for u,v in es);off.append(off[-1]+h)
  if i:E.extend((u,v) for u in range(off[i-1],off[i]) for v in range(off[i],off[i+1]))
 return off[-1],E

if __name__=='__main__':
 cnt=states=0
 for n in range(2,8):
  for cats in product(range(4),repeat=n):
   if cats>cats[::-1]:continue
   C,M,s=cooling(*graph(cats));states+=s;res=formula(cats)
   assert res==(C,M),(cats,res,C,M)
   cnt+=1
  print(n,cnt,states,flush=True)
 rng=random.Random(24326)
 for _ in range(3000):
  n=rng.randrange(8,15);cats=tuple(rng.randrange(4) for _ in range(n));C,M,s=cooling(*graph(cats));states+=s
  assert formula(cats)==(C,M),(cats,formula(cats),C,M)
  cnt+=1
 print('PASS',cnt,states,flush=True)
 for a in range(1,4):
  for b in range(a,4):
   for n in range(2,30):
    x=0 if a==1 else 2 if a==2 else 3;y=0 if b==1 else 2 if b==2 else 3
    u=formula([x if i%2==0 else y for i in range(n)]);v=formula([y if i%2==0 else x for i in range(n)])
    c=u[1]+v[1]+int(u[0]>u[1] or v[0]>v[1])
    if a==b==1:w=n+1
    elif n==2:w=4+int(b>=3)
    elif n==3:w=5
    elif a==1:w=n+2+int(b>=3)
    elif n%2==0:w=n+3
    else:w=n+3+int(b>=3)
    assert c==w,(a,b,n,c,w,u,v)
 print('all complete-bipartite strip formulas passed')
