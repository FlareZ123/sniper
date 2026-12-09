"""Exact all-length certificates for five ERZ Q4.7 classes.
No external dependencies. A template is (rank word, min lengths, max lengths),
where max=0 denotes infinity; each block is an increasing consecutive interval.
"""
from itertools import permutations, product, combinations
from collections import Counter

A0=5708363; A1=5708367; A2=6266447; A3=7806539; A4=7806543
MASKS=(A0,A1,A2,A3,A4)
PERMS4=list(permutations(range(1,5)))
PAT4={p:1<<i for i,p in enumerate(PERMS4)}
def std(p):
 return tuple(1+sum(y<x for y in p) for x in p)
def inflate(p, lens):
 lo={};s=1
 for rank,L in sorted(zip(p,lens)):
  lo[rank]=s;s+=L
 return tuple(x for rank,L in zip(p,lens) for x in range(lo[rank],lo[rank]+L))
def canonical(p):
 if not p:return (),()
 runs=[[p[0]]]
 for x in p[1:]:
  if x==runs[-1][-1]+1:runs[-1].append(x)
  else:runs.append([x])
 return std(tuple(r[0] for r in runs)),tuple(len(r) for r in runs)
def tpl(p,lo=None,hi=None):
 p=tuple(p);n=len(p)
 return p,tuple(lo or [1]*n),tuple(hi or [0]*n)
def rot_templates(t):
 p,l,u=t;m=len(p)
 out=set()
 for i in range(m):out.add((p[i:]+p[:i],l[i:]+l[:i],u[i:]+u[:i]))
 for i in range(m):
  if u[i]==1:continue
  assert u[i]==0 and l[i]<=2
  r=p[i];q=tuple(x+(x>r) for x in p)
  out.add(((r+1,)+q[i+1:]+q[:i]+(r,), (1,)+l[i+1:]+l[:i]+(1,), (0,)+u[i+1:]+u[:i]+(0,)))
 return out
BASE=rot_templates(tpl([1]))|rot_templates(tpl([1,3,2],hi=[0,0,1]))
SWAP=tpl([1,3,2,4],hi=[0,1,1,0])
CROSS=tpl([2,4,1,3],hi=[1,0,0,1])
TRIPLE=tpl([3,2,1],lo=[1,2,1])
FAMILIES=[BASE,BASE|{SWAP},BASE|rot_templates(SWAP),BASE|{CROSS,TRIPLE},BASE|{SWAP,CROSS,TRIPLE}]

def fits(p, fam):
 q,le=canonical(p)
 return any(q==r and all(a<=b and (c==0 or b<=c) for a,b,c in zip(lo,le,hi)) for r,lo,hi in fam)
def avoids(p,A):
 return all(PAT4[std(x)]&A for x in combinations(p,4))
def truncations(t):
 p,lo,hi=t
 return product(*(range(a,(b or 4)+1) for a,b in zip(lo,hi)))
def insertions(t):
 p,lo,hi=t;m=len(p)
 for i in range(m+1):
  yield p[:i]+(m+1,)+p[i:],lo[:i]+(1,)+lo[i:],hi[:i]+(1,)+hi[i:]
 for i in range(m):
  if hi[i]==1:continue
  assert hi[i]==0 and lo[i]<=2
  r=p[i];q=tuple(x+(x>r) for x in p)
  yield q[:i]+(r,m+2,r+1)+q[i+1:],lo[:i]+(1,1,1)+lo[i+1:],hi[:i]+(0,1,0)+hi[i+1:]
def bdes(p):return tuple(i+1 for i in range(len(p)-1) if p[i]>p[i+1]+1)
def formula(n,j):
 out=Counter({():3})
 for i in range(1,n):out[(i,)]=3+(n-4 if i in (1,n-1) else 0)
 for i in range(1,n-1):out[(i,i+1)]=n-4
 if j in (1,4):out[()]+=n-3
 if j==2:
  out[()]+=n-3
  for i in range(1,n):out[(i,)]+=n-3
 if j in (3,4):
  for i in range(2,n-1):out[(i,)]+=1
  for i in range(1,n):
   for k in range(i+2,n):out[(i,k)]+=1
 return +out

for j,(A,fam) in enumerate(zip(MASKS,FAMILIES)):
 for p,lo,hi in fam:
  assert all(y!=x+1 for x,y in zip(p,p[1:]))
  assert sorted(p)==list(range(1,len(p)+1))
  assert all(a in (1,2) and b in (0,1) for a,b in zip(lo,hi))
 for n in range(1,4):
  assert all(fits(p,fam) for p in permutations(range(1,n+1)))
 incl=0
 for t in fam:
  for lens in truncations(t):
   assert avoids(inflate(t[0],lens),A),(A,t,lens)
   incl+=1
 ext=set(tt for t in fam for tt in insertions(t));check=0;ok=0
 for t in ext:
  for lens in truncations(t):
   p=inflate(t[0],lens);check+=1
   if avoids(p,A):
    ok+=1
    assert fits(p,fam),(A,t,lens,p,canonical(p))
 prev=[(1,)];num=0
 for n in range(2,9):
  prev=[p[:i]+(n,)+p[i:] for p in prev for i in range(n) if avoids(p[:i]+(n,)+p[i:],A)]
  if n>=4:
   assert Counter(map(bdes,prev))==formula(n,j),(A,n)
   num+=len(prev)
 print('A',A,'templates',len(fam),'inclusion boxes',incl,'insertion templates',len(ext),'insertion boxes',check,'accepted',ok,'supplementary permutations',num)

A5word=[(1,2,4,5,3),(2,4,5,3,1),(2,5,3,1,4),(3,1,2,4,5),(5,3,1,2,4)]
assert Counter(map(bdes,A5word))==Counter({(4,):1,(3,4):1,(2,3):1,(1,):1,(1,2):1})
assert not any(all(std(p[:i]+p[i+1:]) in A5word for i in range(6)) for p in permutations(range(1,7)))
print('finite length-five separation verified')
