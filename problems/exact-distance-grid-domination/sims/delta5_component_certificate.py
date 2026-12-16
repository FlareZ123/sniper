"""Exact local singleton, donation, and polyomino checks for delta_5 >= 3/55."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from functools import lru_cache

O=(0,0)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def d(a,b=O):return abs(a[0]-b[0])+abs(a[1]-b[1])
def ball(r):return {(x,y) for x in range(-r,r+1) for y in range(-r,r+1) if abs(x)+abs(y)<=r}
T={O}|{p for p in ball(5) if d(p)==5};adj=ball(1)-{O};t=F(8,3)
def U(C):return {add(c,p) for c in C for p in T}
def e(C):return len(C)*len(T)-len(U(C))
def canon(C):
 return min(tuple(sorted((z[0]-min(x for x,y in S),z[1]-min(y for x,y in S)) for z in S)) for sw in (0,1) for sx,sy in product((-1,1),repeat=2) for S in [tuple((sx*v[sw],sy*v[1-sw]) for v in C)])
T1=tuple(sorted(T))
@lru_cache(None)
def overlap(v):return tuple(i for i,p in enumerate(T1) if sub(p,v) in T)
@lru_cache(None)
def credit_scaled(rel):
 a=[0]*21
 for z in rel:
  for i in overlap(z):a[i]+=1
 return sum(F(b,b+1) for b in a if b)
def weight(C,r):return credit_scaled(tuple(sorted(sub(z,r) for z in C if z!=r)))

def polyominoes():
 D={((0,0),)};expected=[1,1,2,5,12,35,108,369]
 for n in range(1,9):
  if n>1:D={canon(set(C)|{add(z,p)}) for C in D for z in C for p in adj if add(z,p) not in C}
  assert len(D)==expected[n-1]
  if n==7:assert min(len(U({p})&U(C)) for C in D for p in {add(z,a) for z in C for a in adj}-set(C))>=4
  if n==8:assert min(map(e,D))==30
 for h in adj:
  for p in T-{O}:
   v=add(h,p)
   if d(v)>1:assert len(T&U({v}))>=2
 print('polyominoes and dimer individual lower bound: PASS',flush=True)

def singleton_patterns():
 opts={h:{add(h,p) for p in T-{O} if d(add(h,p))>1} for h in adj}
 seen=set();minimal=set()
 def dfs(P):
  P=frozenset(P)
  if P in seen:return
  seen.add(P)
  C=P|{O}
  if weight(C,O)>=t:return
  H=adj-U(C)
  if not H:
   if all(not adj<=U(C-{v}) for v in P):minimal.add(P)
   return
  h=min(H,key=lambda v:len(opts[v]))
  for z in opts[h]:dfs(P|{z})
 dfs(set())
 assert len(minimal)==130
 return minimal

def tags():
 configs=[];counts=Counter()
 for P in singleton_patterns():
  C=P|{O};w=weight(C,O);counts[w]+=1
  assert len(P)==2
  if w==F(5,3):typ='A';donors=P;assert all(weight(C,v)>=F(17,3) for v in donors)
  else:
   assert w==2
   typ='B';H={p for p in ball(4) if d(p)%2}-U(C)
   donors={p for p in H if all(weight(C|{z},O)>=t or d(z)<=1 for z in {add(p,q) for q in T if d(q)==5})}
   C|=donors
   assert len(donors)>=6 and all(weight(C,v)>=F(13,2) for v in donors)
  for v in donors:
   configs.append((typ,sub(O,v),frozenset(sub(w,v) for w in C)))
 assert counts=={F(5,3):16,F(2):114}
 return sorted(set(configs),key=lambda q:(q[0],q[1],tuple(sorted(q[2]))))

def compat(A,B):
 typ,r,C=A;ty,s,D=B
 if r==s:return False
 if any(d(r,z)==1 for z in D) or any(d(s,z)==1 for z in C):return False
 E=C|D
 return weight(E,r)<t and weight(E,s)<t

def donation_bounds():
 P=tags();A=[x for x in P if x[0]=='A'];B=[x for x in P if x[0]=='B'];assert (len(A),len(B))==(32,768)
 Adj=[sum(1<<j for j,y in enumerate(A) if compat(x,y)) for x in A];best=F(0);maxn=0;nodes=0
 def dfs(R,can,C):
  nonlocal best,maxn,nodes
  nodes+=1;maxn=max(maxn,len(R));val=sum((t-weight(C,A[i][1]))/2 for i in R);best=max(best,val)
  while can:
   b=can&-can;can^=b;i=b.bit_length()-1
   D=C|A[i][2];R1=R+[i]
   if any(weight(D,A[j][1])>=t for j in R1):continue
   dfs(R1,can&Adj[i],D)
 dfs([], (1<<len(A))-1, set());assert maxn==2 and best==F(1,2)
 assert all(not compat(x,y) for x in A for y in B)
 assert max(len({y[1] for y in B if compat(x,y)}) for x in B)<=1
 print('130 minimal singleton covers, 32 A and 768 B donor tags; A max two roots, charge <=1/2; no A-B mixture; B max two roots, charge <=2/9; exact checks PASS; A nodes',nodes,flush=True)
if __name__=='__main__':polyominoes();donation_bounds()
