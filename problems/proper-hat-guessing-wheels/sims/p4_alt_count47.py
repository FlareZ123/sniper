import itertools as I
from functools import lru_cache
from collections import defaultdict
H=set(range(4));Q=set(range(8))
def pareto(L):
 return sorted(x for x in set(L) if not any(all(a<=b for a,b in zip(y,x)) and y!=x for y in L))
@lru_cache(None)
def costs(b,c):
 U=sorted(H-{b,c});r=len(U);E=list(I.combinations(range(r),2));N=1<<len(E)
 EM=[sum(1<<j for j,(u,v) in enumerate(E)if s>>u&1 and s>>v&1)for s in range(1<<r)]
 covers=[[min(t.bit_count()for t in range(1<<r)if t&s==t and not (g&EM[s^t]))for s in range(1<<r)]for g in range(N)]
 sets=[[set()for _ in range(1<<r)]for _ in range(N)]
 for ep in I.product(*(sorted(Q-{h,b})for h in U)):
  em=sum(1<<j for j,x in enumerate(ep)if x==c)
  A=[sum(1<<j for j,h in enumerate(U)if a!=h and a!=ep[j])for a in sorted(H-{b,c})]
  B=[sum(1<<j for j,h in enumerate(U)if a!=h and a!=ep[j])for a in sorted(Q-H-{b,c})]
  for g in range(N):sets[g][em].add((sum(covers[g][s]for s in A),sum(covers[g][s]for s in B)))
 return [[pareto(x)for x in row]for row in sets],EM
def cell(b,c):
 L,EM=costs(b,c);R,_=costs(c,b);N=len(L);r=len(H-{b,c});E=list(I.combinations(range(r),2));ls=defaultdict(set)
 # status 0=unhit; 1=left endpoint, 2=left middle, 3=right middle, 4=right endpoint.
 for u in range(r):
  for st in I.product(range(1,5),repeat=r-1):
   t=list(st);t.insert(u,0)
   masks=[sum(1<<i for i in range(r)if t[i]==j)for j in range(5)]
   choices=[]
   for i,j in E:
    side=[]
    if t[i] in(1,2)or t[j] in(1,2):side.append(1)
    if t[i] in(3,4)or t[j] in(3,4):side.append(0)
    assert side
    choices.append(side)
   for sides in I.product(*choices):
    g=sum(x<<j for j,x in enumerate(sides));gR=g^(N-1)
    assert not g&EM[((1<<r)-1)^masks[1]^masks[2]]
    assert not gR&EM[((1<<r)-1)^masks[3]^masks[4]]
    fixed=[0]*4
    fixed[int(c not in H)]+=masks[2].bit_count();fixed[int(b not in H)]+=masks[3].bit_count()
    fixed[2+int(b not in H)]+=masks[1].bit_count();fixed[2+int(c not in H)]+=masks[4].bit_count()
    for a,d in I.product(L[g][masks[1]],R[gR][masks[4]]):
     x=[0]*4
     for j in range(2):x[(2 if c not in H else 0)+j]+=a[j];x[(2 if b not in H else 0)+j]+=d[j]
     ls[tuple(fixed)].add(tuple(x))
 return sorted(a+f for f,l in ls.items()for a in pareto(l))
P=[cell(0,1),cell(0,4),cell(4,5)]
assert list(map(len,P)) == [2,38,18]
for j,ps in enumerate(P):
 C=(10,23,46)[j]
 for p in ps:
  x0,x1,x2,x3,dH,dO,eH,eO=p
  slack=3*x0+6*x1+5*x2+8*x3-C-2*dH-8*(eH+eO)
  assert slack>=0 and slack!=1,(j,p,slack)
print('PASS: 58 exact Pareto vectors; all slacks nonnegative and never one')
