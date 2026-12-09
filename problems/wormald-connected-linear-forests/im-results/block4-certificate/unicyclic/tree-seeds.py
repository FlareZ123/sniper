"""Exact rooted-tree template coverage and pure-cycle ancestry seeds."""
import sys
from itertools import product
from collections import defaultdict
from functools import lru_cache
Z=(0,0,0);W=(1,0,0);B=(-1,0,-1);C=(-1,-1,0);V=(2,1,1)
Q={2:(-1,-1,-1),3:(-2,-1,-1),4:(-3,-1,-2),5:(-4,-2,-2)}
def add(*v):return tuple(map(sum,zip(*v)))
def neg(v):return tuple(-x for x in v)
def sg(c,v):return neg(v) if c else v
def scale(n,v):return tuple(n*x for x in v)
def z_to_e(p,z):return add(z,neg(Q[p+1]))
# Effective normalized profile (p,z), z=e+Q(p+1).
def family(s):return frozenset((p,tuple(z)) for p,*z in s)
F=[
 (0,family([(2,0,0,0)])), # virtual long fragment, not a tree
 (0,family([(1,0,-1,0),(3,0,0,0),(3,0,1,0)])),
 (0,family([(1,0,-1,-1),(1,0,0,-1),(2,0,0,0),(3,0,0,-1),(3,0,1,-1)])),
 (0,family([(1,0,-1,-1),(1,0,0,-1),(2,0,-1,1),(2,0,0,0),(2,0,0,1),(4,0,-1,1),(4,0,0,0),(4,0,0,1),(4,0,1,1)])),
 (1,family([(1,-1,-1,-1),(3,-1,0,-1)])),
 (1,family([(1,1,0,0),(2,-1,-1,0),(2,-1,0,0),(4,-1,-1,0),(4,-1,0,0)])),
 (1,family([(1,-1,-1,-1),(1,1,-1,0),(1,1,0,0),(2,-1,-1,-1),(2,-1,0,-1),(2,1,0,1),(2,1,1,1),(3,-1,-1,0),(3,-1,0,0),(3,-1,1,0),(4,-1,-1,-1),(4,-1,0,-1)])),
]

def join(children,root=False,M=3):
 k=len(children);s=(3 if root else 2)-k;out=set()
 for choices in product(*children):
  for colors in product(range(2),repeat=k):
   d=Z;n=[1,1];deg=[int(not root),0]
   for (p,z),c in zip(choices,colors):
    d=add(d,sg(c,z_to_e(p,z)));n[c]+=p;deg[c]+=1
   for r in range(int(root),s+1):
    if not (1<=deg[0]+r<=2 and 1<=deg[1]+s-r<=2):continue
    a,b=n[0]+2*r,n[1]+2*(s-r)
    if b not in Q:continue
    e=add(d,scale(2*r-s,V),neg(Q[b]))
    if root:
     if a in Q:out.add(add(e,Q[a]))
    elif a+1 in Q:
     z=add(e,Q[a+1])
     if max(map(abs,z))<=M:out.add((a,z))
 return frozenset(out)

def root_charge(s):
 return frozenset(add(z_to_e(p,z),V,Q[p+2]) for p,z in s if p+2 in Q)
def want(p):return {W,neg(W)} if p else {Z}
M=2
@lru_cache(None)
def j(*a):return join(a,M=M)
def cat(n):return n if n<=2 else 3+(n%2==0)
A={i:[] for i in range(1,5)};nodes=[]
def insert(p,s):
 if any(t<=s for t in A[p]):return
 A[p][:]=[t for t in A[p] if not s<=t];A[p].append(s);nodes.append((p,s))
insert(1,j());done=0
for p,s in nodes:
 if s not in A[p]:continue
 done+=1
 insert(cat(1+p),j(s))
 for q in (1,2,3,4):
  for t in A[q][:]:insert(cat(1+p+q),j(s,t))
print('TREE CLOSED',done,len(nodes),list(map(len,A.values())),file=sys.stderr)
assert any(t<=j() for t in A[1])
for p,L in A.items():
 for s in L:
  assert any(t<=j(s) for t in A[cat(1+p)])
  for q in A:
   for t in A[q]:assert any(u<=j(s,t) for u in A[cat(1+p+q)])
S=[]
for p,L in A.items():
 reduced=[]
 for s in sorted(set(frozenset((a,z) for a,z in s if max(map(abs,z))<=1) for s in L),key=lambda x:(len(x),sorted(x))):
  if not any(t<=s for t in reduced):reduced.append(s)
 for s in reduced:
  assert any(q==p%2 and T<=s for q,T in F[1:])
  S.append((p,s))
print('Size-aware reduced templates',len(S),file=sys.stderr)
pure=[]
for line in sys.stdin:
 k,*a=line.split();k=int(k)
 if k%2:print(line.strip());continue
 pure.append((k//2%2,family([tuple(map(int,x.split(','))) for x in a])))
# State (parity, #offcycle vertices capped at 3, available profiles), starting pure core.
# For >=3, no need track exact count and can use coarse ancestry closure.
N=0
for p,s in pure:
 todo=[(p,0,s)]
 for b,c,T in todo:
  if c>=3:
   assert want(b)<=root_charge(T);print(17+2*b,' '.join(','.join(map(str,(w,*z))) for w,z in sorted(T)));N+=1;continue
  for e,U in [(0,None)]+S:
   y=1^b^(e%2);d=min(3,c+1+e);J=join([T]+([] if U is None else [U]),M=2)
   target={B,neg(B)} if d==2 and y else want(y)
   assert target<=root_charge(J),(b,c,e,y,d,target,root_charge(J))
   todo.append((y,d,J))
print('pure seeds',N,file=sys.stderr)
