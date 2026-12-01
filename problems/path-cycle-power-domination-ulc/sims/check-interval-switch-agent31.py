from itertools import product, accumulate
from random import Random

def cum(a):return [0]+list(accumulate(a))
def valid(a,cs):
 c=cum(a)
 return all(c[j]>=c[i]+d for i,j,d in cs)
def switch(a,b,t,cs):
 n=len(a)
 f=[x+t for x in cum(a)];g=cum(b)
 lo=[min(x,y) for x,y in zip(f,g)];hi=[max(x,y) for x,y in zip(f,g)]
 graph=[[] for _ in range(n+1)]
 for i,j,d in cs+[(i,i+1,0) for i in range(n)]+[(i+1,i,-1) for i in range(n)]:
  if lo[i]<hi[i] and lo[j]<hi[j] and lo[j]<hi[i]+d:
   assert (f[i]>g[i])==(f[j]>g[j])
   graph[i].append(j);graph[j].append(i)
 seen={n};stack=[n]
 while stack:
  for v in graph[stack.pop()]:
   if v not in seen:seen.add(v);stack.append(v)
 assert 0 not in seen
 for i in seen:f[i],g[i]=g[i],f[i]
 a2=tuple(f[i+1]-f[i] for i in range(n));b2=tuple(g[i+1]-g[i] for i in range(n))
 assert all(x in [0,1] for x in a2+b2)
 assert valid(a2,cs) and valid(b2,cs)
 assert tuple(x+y for x,y in zip(a,b))==tuple(x+y for x,y in zip(a2,b2))
 return a2,b2
def run(n,cs):
 layers=[[] for _ in range(n+1)]
 for a in product(range(2),repeat=n):
  if valid(a,cs):layers[sum(a)].append(a)
 count=0
 for k in range(n+1):
  for l in range(k+2,n+1):
   for t in range(1,l-k):
    seen=set()
    for a in layers[k]:
     for b in layers[l]:
      p=switch(a,b,t,cs)
      assert sum(p[0])==l-t and sum(p[1])==k+t
      assert p not in seen
      seen.add(p);count+=1
 return count
if __name__=='__main__':
 rng=Random(3112026);count=0
 for n in range(1,8):
  for m in range(40):
   cs=[]
   for _ in range(rng.randrange(0,7)):
    i,j=sorted(rng.sample(range(n+1),2));d=rng.randrange(0,j-i+1)
    cs.append((i,j,d) if rng.randrange(2) else (j,i,-d))
   count+=run(n,cs)
 print('verified',count,'explicit input pair and shift cases')
