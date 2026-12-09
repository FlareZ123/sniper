#!/usr/bin/env python3
"""Generate and audit the finite ternary/quaternary prefix certificate.

A state is (previous palette, current palette, row-major reachability masks).
Bits 0..3: mid types A,B,C,D. Bits 4,5: selected low prefixes of own 0,1.
This code is deterministic. The generated Lean file independently checks the
column-dominance, transition-closure, and terminal-graph certificate by decide.
"""
import itertools as it
from collections import Counter
from pathlib import Path
import sys
P={n:tuple(it.permutations(range(n))) for n in (3,4)}
T=((1,2),(0,2),(0,1),(1,0))  # (own special, minor)

def canonical(a,b,mat):
 return min(tuple(cs[j][i] for i in range(a) for j in range(b))
  for p in P[a] for cs in [sorted(tuple(mat[i*b+j] for i in p) for j in range(b))])

def start(L):
 m=[0]*9
 for i,(c,e) in enumerate(T[:L]):
  m[3*c+c]|=1<<i
  for d in range(3):
   if d!=c:m[3*e+d]|=1<<i
 m[0]|=16;m[4]|=32
 return (3,3,tuple(m)) # explicit normalized initial state, no permutation needed

def output(a,b,m,g):
 out=[0]*b
 for p,y in enumerate(g):
  for x in range(b):
   if y!=x:out[x]|=m[p*b+x]
 return tuple(out)

def dominates(lo,hi):return all(x&~y==0 for x,y in zip(lo,hi))

def options(a,b,m):
 allv=set(output(a,b,m,g) for g in it.product(range(b),repeat=a))
 out=[]
 for x in sorted(allv,key=lambda x:(sum(y.bit_count() for y in x),x)):
  if not any(dominates(y,x) for y in out):out.append(x)
 return tuple(out)

def valid(cs,b,L):
 return (all(sum(bool(x&(1<<i)) for v in cs for x in v)<=1 for i in (4,5))
  and all(sum(bool(v[j]&(1<<i)) for v in cs)<=2 for j in range(b) for i in range(L)))

def steps(st,L):
 a,b,m=st;ops=options(a,b,m)
 for c in (3,4):
  for ix in it.combinations_with_replacement(range(len(ops)),c):
   cs=[ops[i] for i in ix]
   if valid(cs,b,L):
    out=tuple(cs[k][j] for j in range(b) for k in range(c))
    yield c,ix,out,(b,c,canonical(b,c,out))

def build(L):
 root=start(L);front={root};seen={root}
 while front:
  nxt={s for st in front for _,_,_,s in steps(st,L)}
  front=nxt-seen;seen|=front
 states=[root]+sorted(seen-{root})
 records=[]
 for st in states:
  a,b,m=st;ops=options(a,b,m);w=[]
  for c,ix,out,target in steps(st,L):
   ti=states.index(target);assert ti>0
   tm=target[2]
   r,s=next((r,s) for r in P[b] for s in P[c] if all(tm[i*c+j]==out[r[i]*c+s[j]] for i in range(b) for j in range(c)))
   w.append((ix,ti,r,s))
  records.append((st,ops,tuple(w)))
 return records

def term_graph(st,L,R,perm,s):
 a,b,m=st;assert a==b==3
 at=lambda x,y:m[3*x+perm[y]]
 es=tuple((i,j) for i in range(L) for j,(y,f) in enumerate(T[:R]) if not(at(s[y],y)&(1<<i)) and not any(at(x,f)&(1<<i) for x in range(a) if x!=s[y]))
 if len({i for i,j in es})<L or len({j for i,j in es})<R:return None
 for k in (16,32):
  for x in range(a):
   for w in range(b):
    if at(x,w)&k and sum((f if x==s[y] else y)!=w for y,f in T[:R])>1:return None
 return es

def permitted(L,R,e):
 if L!=R or L==2:return False
 if L==3:return e==((0,0),(1,1),(2,2))
 return e in tuple(tuple(enumerate(p)) for p in ((0,1,2,3),(1,0,3,2),(2,3,1,0),(3,2,0,1)))

def audit(L,records):
 counts=Counter()
 for idx,(st,ops,w) in enumerate(records):
  a,b,m=st
  for g in it.product(range(b),repeat=a):assert any(dominates(o,output(a,b,m,g)) for o in ops)
  for c in (3,4):
   for ix in it.combinations_with_replacement(range(len(ops)),c):
    cs=[ops[i] for i in ix]
    if not valid(cs,b,L):continue
    witnesses=[x for x in w if x[0]==ix]
    assert len(witnesses)==1
    _,ti,r,s=witnesses[0];assert ti>0 and sorted(r)==list(range(b)) and sorted(s)==list(range(c))
    target=records[ti][0];assert target[:2]==(b,c)
    assert all(target[2][i*c+j]==cs[s[j]][r[i]] for i in range(b) for j in range(c))
  if idx and a==b==3:
   for R in (2,3,4):
    ss=it.product(range(3),repeat=2) if R==2 else it.permutations(range(3),2)
    for s in ss:
     for perm in P[3]:
      e=term_graph(st,L,R,perm,s)
      if e is not None:
       assert permitted(L,R,e),(L,R,idx,e)
       counts[R,e]+=1
 return counts

def leanlist(xs):return '['+', '.join(map(str,xs))+']'
def leanrecord(r):
 (a,b,m),ops,w=r
 ws='['+', '.join(f'\u27e8{leanlist(ix)}, {ti}, {leanlist(rp)}, {leanlist(cp)}\u27e9' for ix,ti,rp,cp in w)+']'
 return f'\u27e8{a}, {b}, {leanlist(m)}, [{", ".join(leanlist(x) for x in ops)}], {ws}\u27e9'

if __name__=='__main__':
 out=[]
 for L in (3,4):
  rs=build(L);print('types',L,'states',len(rs),'steps',sum(len(r[2]) for r in rs),'terminal graphs',audit(L,rs))
  out.append(f'def cert{L} : List State := [\n  '+',\n  '.join(map(leanrecord,rs))+'\n]\n')
 if len(sys.argv)>1:Path(sys.argv[1]).write_text('\n'.join(out))
