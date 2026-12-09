#!/usr/bin/env python3
"""Exact shared-side graph relaxation for arbitrary 5-colour proper C7.
Uses only the Python standard library. No SAT solver or search timeout.
The 4/5-hit mask theorem used to apply this to all small masks is A110's.
"""
from itertools import product, permutations, combinations
from functools import reduce, lru_cache
from operator import or_
from collections import Counter
Q=range(5)
E=tuple(combinations(Q,2))
BIT={e:1<<i for i,e in enumerate(E)}
RECT_REPS=(51,85,204)
FIVE_REPS=(61,62,91,94,107,109,124,279,283,327,345,369,372,433,440,465,468,472,1166,2190)

def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b

def orbit(m):
 return {sum(1<<(4*p[j]+p[i] if tr else 4*p[i]+p[j]) for i,j in product(range(4),repeat=2) if m>>(4*i+j)&1) for p in permutations(range(4)) for tr in (0,1)}

RECT=set().union(*(orbit(m) for m in RECT_REPS))
FIVE=set().union(*(orbit(m) for m in FIVE_REPS))|{m for m in range(65536) if m.bit_count()==5 and any(m&v==v for v in RECT)}
assert len(RECT)==36 and len(FIVE)==1152

def graph(S):return sum(BIT[a,b] for a,b in E if S[a]&S[b])

@lru_cache(None)
def prep():
 T=[]
 for g in range(1024):
  opts=[]
  for c in Q:
   V=31^(1<<c)
   I=[i for i in range(32) if i&~V==0 and all(not(g&BIT[a,b] and i>>a&1 and i>>b&1) for a,b in E)]
   opts.append([V^i for i in I if not any(i!=k and i&~k==0 for k in I)])
  T.append(set(graph(S) for S in product(*opts)))
 assert sum(map(len,T))==67153
 K0=[sum(1<<h for h in range(1024) if not g&h) for g in range(1024)]
 K=[reduce(or_,(K0[h] for h in T[g]),0) for g in range(1024)]
 assert sum(k.bit_count() for k in K)==344906
 F=[list(product(*[[b for b in Q if b!=a and b!=x] for x in Q])) for a in Q]
 assert all(len(f)==324 for f in F)
 G={(a,A):tuple(graph([A&~(1<<c)&~(1<<f[c]) for c in Q]) for f in F[a]) for a in Q for A in range(32) if not A>>a&1}
 D={k:sum(1<<g for g in set(gs) if not any(h&g==h and h!=g for h in set(gs))) for k,gs in G.items()}
 safe=tuple(tuple(sum(1<<x for x in Q if x!=a and L[x]!=a) for a in Q) for L in F[0])
 DS=tuple(tuple(D[a,A] for a,A in enumerate(s)) for s in safe)
 distinct=set(v for d in DS for v in d)
 ok={(da,db):any(K[g]&db for g in bits(da)) for da in distinct for db in distinct}
 miss=[[sum(1<<(4*(a-1)+c-1) for a,c in product(range(1,5),repeat=2) if not ok[DS[i][a],DS[j][c]]) for j in range(324)] for i in range(324)]
 return F,G,D,K,safe,DS,miss

def arc(dom,adj,K):
 d=list(dom)
 while True:
  changed=False
  for i in range(8):
   if not d[i]:return None
   for j in adj[i]:
    z=sum(1<<g for g in bits(d[i]) if K[g]&d[j])
    if not z:return None
    if z!=d[i]:d[i]=z;changed=True
  if not changed:return tuple(d)

@lru_cache(None)
def endpoints(m):
 F,G,D,K,safe,DS,miss=prep()
 adj=[[] for _ in range(8)]
 for a,c in product(range(4),repeat=2):
  if not m>>(4*a+c)&1:adj[a].append(4+c);adj[4+c].append(a)
 out=[];n=0
 for i,j in product(range(324),repeat=2):
  if miss[i][j]&~m:continue
  n+=1;d=arc(DS[i][1:]+DS[j][1:],adj,K)
  if d:out.append((i,j,d))
 return n,tuple(out)

ALL=(1<<324)-1
@lru_cache(None)
def compatible_maps(a,A,db):
 F,G,D,K,safe,DS,miss=prep()
 return sum(1<<j for j,g in enumerate(G[a,A]) if K[g]&db)

@lru_cache(None)
def left_projection(m):
 F,G,D,K,safe,DS,miss=prep();byL={}
 for i,j,dom in endpoints(m)[1]:
  allowed=[]
  for a in range(1,5):
   z=ALL;A=safe[i][a]
   for c in range(1,5):
    if not m>>(4*(a-1)+c-1)&1:z &= compatible_maps(a,A,dom[4+c-1])
   allowed.append(z)
  if not all(allowed):continue
  if i not in byL:byL[i]=[0]*4
  for a,z in enumerate(allowed):byL[i][a]|=z
 return tuple((i,tuple(x)) for i,x in sorted(byL.items()))

def mask25(b,m):
 p=[c for c in Q if c!=b]
 return sum(1<<(5*p[i]+p[j]) for i,j in product(range(4),repeat=2) if m>>(4*i+j)&1)

def unmask(b,m):
 p=[c for c in Q if c!=b]
 return sum(1<<(4*i+j) for i,j in product(range(4),repeat=2) if m>>(5*p[i]+p[j])&1)

def reflect(m):return sum(1<<(4*j+i) for i,j in product(range(4),repeat=2) if m>>(4*i+j)&1)

@lru_cache(None)
def rename_map(b,i,p):
 F=prep()[0];out=[None]*5
 for x in Q:out[p[x]]=p[F[b][i][x]]
 return F[p[b]].index(tuple(out))

@lru_cache(None)
def project(b,m25,side):
 m=unmask(b,m25)
 if side==1:m=reflect(m)
 p=(b,)+tuple(x for x in Q if x!=b);out=[]
 for i,ds in left_projection(m):
  L=rename_map(0,i,p);allowed=[ALL]*5
  for a in range(1,5):allowed[p[a]]=sum(1<<rename_map(a,j,p) for j in bits(ds[a-1]))
  out.append((L,tuple(allowed)))
 return tuple(out)

def side_options(t,side):
 ds=[project(b,m,side) for b,m in enumerate(t)];out=[]
 for (i,A),(j,B) in product(ds[0],ds[1]):
  C=tuple(a&b for a,b in zip(A,B))
  if not all(C):continue
  for k,E in ds[2]:
   if all(c&e for c,e in zip(C,E)):out.append((i,j,k))
 return tuple(out)

@lru_cache(None)
def triples():
 P=[tuple(mask25(b,m) for m in sorted(RECT)) for b in range(3)]
 ts={(m0,m1,m2) for m0,m1,m2 in product(*P) if not(m0&m1 or m0&m2 or m1&m2)}
 assert len(ts)==6600
 perms=[p+q for p in permutations(range(3)) for q in permutations((3,4))]
 def transform(t,p,tr):
  out=[0]*3
  for b,m in enumerate(t):
   out[p[b]]=sum(1<<(5*p[j]+p[i] if tr else 5*p[i]+p[j]) for i,j in product(Q,Q) if m>>(5*i+j)&1)
  return tuple(out)
 left=set(ts);out=[]
 while left:
  t=min(left);o={transform(t,p,tr) for p in perms for tr in (0,1)}
  assert o<=ts;out.append((t,len(o)));left-=o
 assert len(out)==291 and sum(s for _,s in out)==6600
 return tuple(out)

def main():
 F,G,D,K,safe,DS,miss=prep();n=0
 for a,c in product(Q,Q):
  for A,B in product(range(32),repeat=2):
   if A>>a&1 or B>>c&1:continue
   s,t=A.bit_count(),B.bit_count()
   assert any(K[g]&D[c,B] for g in bits(D[a,A]))==(min(s,t)<=2 or s==t==3 and A|B!=31)
   n+=1
 print('pair compatibility',n)
 for m in sorted(RECT|{1075}):
  _,g=endpoints(m);r=m if m!=1075 else 51
  R={a+1 for a,c in product(range(4),repeat=2) if r>>(4*a+c)&1};C={c+1 for a,c in product(range(4),repeat=2) if r>>(4*a+c)&1}
  Ls={i for i,L in enumerate(F[0]) if all(L.count(a)>=2 for a in range(1,5) if a not in R)}
  Rs={i for i,L in enumerate(F[0]) if all(L.count(a)>=2 for a in range(1,5) if a not in C)}
  assert len(Ls)==len(Rs)==26 and {(i,j) for i,j,d in g}==set(product(Ls,Rs))
 print('all 36 rectangles and isolated diagonal 1075: 26 x 26 endpoint projections')
 more=[]
 for m in sorted({min(orbit(m)) for m in FIVE}):
  _,g=endpoints(m);assert g
  R=[sum(m>>(4*a+c)&1 for c in range(4)) for a in range(4)]
  C=[sum(m>>(4*a+c)&1 for a in range(4)) for c in range(4)]
  actual=[(min(F[0][i].count(a+1) for i,j,d in g),min(F[0][j].count(a+1) for i,j,d in g)) for a in range(4)]
  expect=[(max(0,2-R[a]),max(0,2-C[a])) for a in range(4)]
  assert all(a>=b and c>=d for (a,c),(b,d) in zip(actual,expect))
  if actual!=expect:more.append(m)
 assert more==[1075]
 print('33 five-hit orbits: sole stronger coordinate minimum 1075')
 counts=Counter();eliminated=[]
 for i,(t,s) in enumerate(triples()):
  l=side_options(t,-1);r=side_options(t,1);counts[bool(l),bool(r)]+=1
  if not l or not r:eliminated.append((i,t,s,len(l),len(r)))
 assert counts=={(True,True):278,(False,True):11,(True,False):2}
 print('shared-side exclusions:',eliminated)
 print('PASS',counts,'labelled excluded',sum(z[2] for z in eliminated))

if __name__=='__main__':main()
