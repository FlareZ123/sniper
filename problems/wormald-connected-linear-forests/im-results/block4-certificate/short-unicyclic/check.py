"""Exact short-cycle interface closure with incidence-dependent charge types."""
from itertools import product
from functools import lru_cache
from collections import Counter
Z=(0,0,0); W=(1,0,0); B=(-1,0,-1); C=(-1,-1,0); V=(2,1,1)
Q={2:(-1,-1,-1),3:(-2,-1,-1),4:(-3,-1,-2),5:(-4,-2,-2)}
def add(*v):return tuple(map(sum,zip(*v)))
def neg(v):return tuple(-x for x in v)
def sg(c,v):return neg(v) if c else v
def scale(n,v):return tuple(n*x for x in v)
def eff(p,z):return add(z,neg(Q[p+1]))
@lru_cache(None)
def join(*children):
 k=len(children);s=2-k;out=set()
 for choices in product(*children):
  for colors in product(range(2),repeat=k):
   d=Z;n=[1,1];deg=[1,0]
   for (p,z),c in zip(choices,colors):
    d=add(d,sg(c,eff(p,z)));n[c]+=p;deg[c]+=1
   for r in range(s+1):
    if not (1<=deg[0]+r<=2 and 1<=deg[1]+s-r<=2):continue
    a,b=n[0]+2*r,n[1]+2*(s-r)
    if b not in Q or a+1 not in Q:continue
    z=add(d,scale(2*r-s,V),neg(Q[b]),Q[a+1])
    if max(map(abs,z))<=2:out.add((a,z))
 return frozenset(out)
def charges(s):return frozenset(add(eff(p,z),V,Q[p+2]) for p,z in s if p+2 in Q)
def cat(n):return n if n<=2 else 3+(n%2==0)
# Tree template coverage, verified by final monotone closure.
A={i:[] for i in range(1,5)};nodes=[]
def insert(p,s):
 if any(t<=s for t in A[p]):return
 A[p][:]=[t for t in A[p] if not s<=t];A[p].append(s);nodes.append((p,s))
insert(1,join())
for p,s in nodes:
 if s not in A[p]:continue
 insert(cat(1+p),join(s))
 for q in range(1,5):
  for t in A[q][:]:insert(cat(1+p+q),join(s,t))
assert any(t<=join() for t in A[1])
for p,L in A.items():
 for s in L:
  assert any(t<=join(s) for t in A[cat(1+p)])
  for q in A:
   for t in A[q]:assert any(u<=join(s,t) for u in A[cat(1+p+q)])
print('tree sets',list(map(len,A.values())),flush=True)
T=[
(0,frozenset({(2,Z)})),
(2,frozenset({(1,(0,-1,0)),(3,(0,0,0)),(3,(0,1,0))})),
(2,frozenset({(1,(0,-1,-1)),(1,(0,0,-1)),(2,Z),(3,(0,0,-1)),(3,(0,1,-1))})),
(2,frozenset({(1,(0,-1,-1)),(1,(0,0,-1)),(2,(0,-1,1)),(2,Z),(2,(0,0,1)),(4,(0,-1,1)),(4,Z),(4,(0,0,1)),(4,(0,1,1))})),
(1,frozenset({(1,(-1,-1,-1)),(3,(-1,0,-1))})),
(1,frozenset({(1,(1,0,0)),(2,(-1,-1,0)),(2,(-1,0,0)),(4,(-1,-1,0)),(4,(-1,0,0))})),
(1,frozenset({(1,(-1,-1,-1)),(1,(1,-1,0)),(1,(1,0,0)),(2,(-1,-1,-1)),(2,(-1,0,-1)),(2,(1,0,1)),(2,(1,1,1)),(3,(-1,-1,0)),(3,(-1,0,0)),(3,(-1,1,0)),(4,(-1,-1,-1)),(4,(-1,0,-1))})),
]
for p,L in A.items():
 for s in L:assert any(p%2==q%2 and t<=s for q,t in T[1:])
print("templates",len(T),flush=True)
# Direct coloring of a cycle with a pending red edge at vertex 0.
@lru_cache(None)
def core(*sides):
 n=len(sides)+1;out=set();verts=list(range(n))
 for ec in product(range(2),repeat=n):
  if len(set(ec))==1 or (ec[-1]==ec[0]==0):continue
  comps=[];where=[]
  for c in range(2):
   lab=list(range(n))
   for i in verts:
    if ec[i]==c:
     x,y=lab[i],lab[(i+1)%n]
     if x!=y:lab=[x if a==y else a for a in lab]
   parts=sorted(set(lab));idx={a:j+len(comps) for j,a in enumerate(parts)}
   where.append([idx[a] for a in lab]);comps.extend((c,lab.count(a)) for a in parts)
  root=where[0][0]
  options=[]
  for i,s in enumerate(sides,1):
   colors=[1-ec[i]] if ec[i-1]==ec[i] else [0,1]
   options.append([(where[c][i],p,sg(c,eff(p,z))) for c in colors for p,z in s])
  for vals in product(*options):
   weights=[a for _,a in comps];d=Z
   for j,p,e in vals:weights[j]+=p;d=add(d,e)
   a=weights[root]
   if a+1 not in Q:continue
   if any(j!=root and w not in Q for j,w in enumerate(weights)):continue
   for j,(c,_) in enumerate(comps):
    if j!=root:d=add(d,sg(c,Q[weights[j]]))
   z=add(d,Q[a+1])
   if max(map(abs,z))<=2:out.add((a,z))
 return frozenset(out)
def sym(v):return {v,neg(v)}
def typ(s):return ''.join(ch for ch,v in [('0',Z),('W',W),('B',B),('C',C)] if sym(v)<=charges(s)) or '-'
def valid(p,s):return bool(set(typ(s))&({'W','B','C'} if p else {'0'}))
def insert2(A,p,s):
 if any(t<=s for t in A[p]):return False
 A[p][:]=[t for t in A[p] if not s<=t];A[p].append(s);return True
A2=[[],[]];todo=[];initial=[]
for n in [3,4]:
 S=[[],[]];N=0
 for ts in product(T,repeat=n-1):
  p=(n+sum(a for a,_ in ts))%2;s=core(*(s for _,s in ts));N+=1
  if not valid(p,s):print('FAIL core',n,[T.index(x) for x in ts],p,typ(s),sorted(charges(s)));raise SystemExit(1)
  insert2(S,p,s)
 print('cycle',n,'cases',N,'core antichains',[(len(L),dict(Counter(typ(x) for x in L))) for L in S],flush=True)
 for p,L in enumerate(S):
  for s in L:
   initial.append((p,s))
   if insert2(A2,p,s):todo.append((p,s))
def transitions(p,s):
 for e,t in T:yield p^((1+e)%2),join(s) if e==0 else join(s,t)
for i,(p,s) in enumerate(todo):
 if s not in A2[p]:continue
 for q,t in transitions(p,s):
  if not valid(q,t):print('FAIL ancestry',i,p,q,typ(t),sorted(s),sorted(t),sorted(charges(t)));raise SystemExit(1)
  if insert2(A2,q,t):todo.append((q,t))
 if i%100==0:print('processing',i,len(todo),[len(L) for L in A2],flush=True)
for p,s in initial:assert any(t<=s for t in A2[p])
checks=0
for p,L in enumerate(A2):
 for s in L:
  assert valid(p,s)
  for q,t in transitions(p,s):
   assert any(u<=t for u in A2[q]);checks+=1
print('CLOSED',len(todo),[len(L) for L in A2],checks,flush=True)
