"""Finite base replay and independent pivot cross-condition tests."""
from itertools import combinations
from math import comb
from collections import Counter

def mask(S): return sum(1<<x for x in S)
def members(m):
 while m:
  b=m&-m;m^=b;yield b.bit_length()-1

def connected(g,S):
 S=set(S)
 if not S:return True
 x=next(iter(S));seen={x};todo=[x]
 while todo:
  for y in g[todo.pop()]&S-seen:seen.add(y);todo.append(y)
 return seen==S

def pathgraph(n):
 g=[set() for _ in range(2*n)]
 def edge(x,y):g[x].add(y);g[y].add(x)
 for i in range(n):edge(2*i,2*i+1)
 for i in range(n-1):
  for s in (0,1):edge(2*i+s,2*(i+1)+s)
 return g

def gcase(L,R):
 g=pathgraph(3)+[set(),set()]
 for s in (0,1):
  if L>>s&1:g[s].add(6);g[6].add(s)
  if R>>s&1:g[4+s].add(7);g[7].add(4+s)
 return g

def perm(L,R,mate):
 p=[0,1,3,4,5] if R or L==2 and not mate else [0,1,5,3,4] if L==1 and mate else [0,1,3,5,4]
 return [x for x in p if mate or x!=3]

def basecheck(L,R,mate,d,ex=64):
 g=gcase(L,R);T={2}|({6} if L else set())|({7} if R else set());p=perm(L,R,mate)
 F={mask(S) for S in combinations(p,d) if mask(S)!=ex and not connected(g,T|set(S))}
 O=[mask(p[j] for j in range(len(p)) if i>>j&1) for i in range(1<<len(p))];O=[x for x in O if x in F]
 assert set(O)==F and len(O)==len(F)
 seen=set();pairs=0
 for B in O:
  good=mask(x for x in p if not B>>x&1 and any((B^(1<<y))|1<<x in seen for y in members(B)))
  assert all(A&good for A in seen),(L,R,mate,d,ex,B,seen)
  pairs+=len(seen);seen.add(B)
 return len(F),pairs

def cross(W,d,P,x,omit):
 # P is the exact forbidden family in rank d. Verify split using forbidden masks only.
 b=1<<x;V=W-{x};p1={p^b for p in P if p&b};p0=P-{p for p in P if p&b}
 if not omit:
  cnt=Counter(p|1<<v for p in p1 for v in V if not(p>>v&1))
  assert all(c!=d or p in p0 for p,c in cnt.items()),(W,d,P,x,omit)
 else:
  cy={}
  for p in p0:
   for v in members(p):
    q=p^(1<<v);cy[q]=cy.get(q,0)|1<<v
  for q,y in cy.items():
   if q in p1:continue
   U=q|y;num=comb(U.bit_count(),d)
   assert num==sum(p&U==p for p in p0),(W,d,P,x,omit,q,y)
 return p1,p0

def check_path(n,j,k,mate,exceptions=False):
 g=pathgraph(n);u=2*j;T={u};W=set(range(2*n))-{u}-({u+1} if not mate else set());d=k-1
 E=set()
 if exceptions:
  assert not mate and k%2==0 and k>=6
  h=k//2
  for sign in (-1,1):
   if 0<=j+sign*(h-1)<n and 0<=j-sign<n:
    S={u,2*(j-sign)+1}|{2*(j+sign*i)+s for i in range(1,h) for s in (0,1)}
    E.add(mask(S-{u}))
 P={mask(S) for S in combinations(W,d) if mask(S) in E or connected(g,T|set(S))};calls=0
 def rec(T,W,d,P):
  nonlocal calls
  if d<=1 or not P or d>len(W) or len(P)==comb(len(W),d):return
  if not W:return
  if max(W)//2>=j+2:x=max(W);q=x+2
  elif min(W)//2<=j-2:x=min(W);q=x-2
  else:
   # base is certified separately; validate contraction, including live excluded masks.
   L=R=0
   for s in (0,1):
    if 2*(j-2)+s in T and j>=2:L|=1<<s
    if 2*(j+2)+s in T and j+2<n:R|=1<<s
   if len(W)<=5 and 1<=j<n-1:
    baseT={2}|({6} if L else set())|({7} if R else set());baseg=gcase(L,R)
    shift=2*(j-1)
    F=[mask(S) for S in combinations(W,d) if mask(S) not in P]
    # T suffix contraction applies if each occupied suffix connected and meets window.
    for side in (-1,1):
     suffix={v for v in T if (v//2-j)*side>=2}
     if suffix and (not connected(g,suffix) or not any(abs(v//2-j)==2 for v in suffix)):
      # Entire allowed family is uniform (exception cannot survive in such a branch).
      assert not P
      return
    ex=[]
    for e in E:
     full=e|1<<u
     if all(full>>t&1 for t in T) and ((full&mask(W)).bit_count()==d) and full &~(mask(T)|mask(W))==0:
      ex.append((full&mask(W))>>shift)
    assert len(ex)<=1
    p=perm(L,R,mate);exm=ex[0] if ex else 64
    expected={mask(S) for S in combinations(p,d) if mask(S)!=exm and not connected(baseg,baseT|set(S))}
    assert set(f>>shift for f in F)==expected,(n,j,k,mate,exceptions,L,R,T,W,P,ex,F,expected)
   return
  qp=q^1;r=x^1
  omit=(q in T and (qp not in T or r not in W|T))
  p1,p0=cross(W,d,P,x,omit);calls+=1
  rec(T|{x},W-{x},d-1,p1);rec(T,W-{x},d,p0)
 rec(T,W,d,P);return calls

if __name__=='__main__':
 import sys
 mx=int(sys.argv[1]) if len(sys.argv)>1 else 8
 counts=[basecheck(L,R,m,d) for L in range(4) for R in range(4) for m in (False,True) for d in range(1,6 if m else 5)]
 counts += [basecheck(0,3,False,3,50),basecheck(3,0,False,3,35)]
 print('base',len(counts),'states',sum(x for x,y in counts),'facets',sum(y for x,y in counts),'ordered pairs')
 calls=0;ncases=0
 for n in range(3,mx+1):
  for j in range(1,n-1):
   for mate in (False,True):
    for k in range(2,2*n+int(mate)):
     calls+=check_path(n,j,k,mate);ncases+=1
     if not mate and k%2==0 and k>=6:
      calls+=check_path(n,j,k,mate,True);ncases+=1
  print(n,ncases,calls,flush=True)
 print('PASS')
