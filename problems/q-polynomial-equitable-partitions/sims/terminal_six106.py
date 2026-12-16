#!/usr/bin/env python3
"""Exact d=6 terminal-mask reduction for n=p^a q^b r s, odd primes.
Python stdlib only. All rank indices are retained relative ranks, not exponents.
No solver or graph-order cutoff. See terminal-six-two-repeated-agent106.md.
"""
from itertools import product, combinations, combinations_with_replacement
from functools import lru_cache
from collections import Counter, defaultdict

D=6; R=3; TH=12; ALL=15
CASES=[(4,(1,1,2,2,4)),(4,(1,1,10,10,12)),(4,(1,1,4,10,10)),
       (4,(4,9,9,10,10)),(4,(9,9,10,10,12)),(5,(1,2,2,12,12)),
       (5,(2,2,4,9,9)),(12,(1,1,2,2,12)),(12,(1,1,6,6,8)),
       (12,(1,1,6,6,12)),(12,(5,5,6,6,8)),(12,(5,5,6,6,12)),
       (13,(1,2,2,4,8))]

def fmask(w): return sum(1<<(h-1) for h in set(w))
def robust(w,t):
 c=[sum(h>>i&1 for h in w) for i in range(4)]
 return all(c[i]>=1 if t>>i&1 else c[i]>=2 if i<2 else c[i]!=1 for i in range(4))
def flip(h,p,q):
 return (h&~((1<<p)|(1<<q)))|((h>>p&1)<<q)|((h>>q&1)<<p)
def sym(h,a,b):return flip(flip(h,0,1) if a else h,2,3) if b else flip(h,0,1) if a else h

def family_table():
 N=1<<14; cover=[]
 for t,w in CASES: assert robust(w,t)
 for f in range(N):
  u=0
  for h in range(1,15):
   if f>>(h-1)&1:u|=h
  if u==15:cover.append(f)
 req=[[bytearray(N) for _ in range(16)] for _ in range(2)]
 for k in range(1,6):
  for w in combinations_with_replacement(range(1,15),k):
   f=fmask(w)
   for t in range(16):
    if robust(w,t):
     req[1][t][f]=1
     if k<=4:req[0][t][f]=1
 for row in req:
  for a in row:
   for b in range(14):
    h=1<<b
    for f in range(N):
     if f&h:a[f]|=a[f^h]
 slow4=[[f for f in cover if not req[0][t][f]] for t in range(16)]
 slow5=[[f for f in cover if not req[1][t][f]] for t in range(16)]
 for t in range(16):
  patterns=[fmask(tuple(sym(h,a,b) for h in w)) for u,w in CASES
            for a,b in product(range(2),repeat=2) if sym(u,a,b)==t]
  for f in slow4[t]:
   if req[1][t][f]:assert any(f&p==p for p in patterns),(t,f)
  expected={4:[(1,2,12),(1,2,8,12)],8:[(1,2,12),(1,2,4,12)],12:[(1,2,4,8)]}.get(t,[])
  assert set(slow5[t])=={fmask(w) for w in expected},(t,slow5[t])
  if slow4[t]: print('mask',t,'no <=4',len(slow4[t]),'no <=5',len(slow5[t]))
 assert len(cover)==15913
 return slow4,slow5

def parts(n):
 def rec(p):
  if len(p)==n:yield tuple(p);return
  for x in range(max(p)+2):yield from rec(p+[x])
 yield from rec([0])
P=[p for p in parts(D) if max(p)>0]
E=list(combinations(range(5),2)); ED={(a,b):1<<i for i,(a,b) in enumerate(E)}
PE=[sum(ED[a,b] for a,b in E if sorted(p[a:a+2])==sorted(p[b:b+2])) for p in P]
PM=[sum(1<<j for j,(a,b) in enumerate(combinations(range(D),2)) if p[a]==p[b]) for p in P]
COARSE=[[PM[j]&~PM[i]==0 for j in range(len(P))] for i in range(len(P))]
@lru_cache(None)
def domain(e):return tuple(i for i in range(len(P)) if e&~PE[i]==0)
@lru_cache(None)
def trace_ok(edges):
 # T_i=lambda_i+lambda_(i+1). Trace equality partitions must not
 # force equality of two distinct same-parity eigenvalue labels.
 par=list(range(5))
 def root(x):
  while par[x]!=x:x=par[x]
  return x
 for j,(a,b) in enumerate(E):
  if edges>>j&1:par[root(a)]=root(b)
 for a,b in combinations(range(D),2):
  if (b-a)%2:continue
  q=[0]*5
  for t in range(a,b):q[root(t)]+=(-1)**(t-a)
  if not any(q):return False
 return True

def partition_exists(ds,tr):
 order=sorted(range(4),key=lambda i:len(ds[i]));v=[-1]*4
 def rec(k,te):
  if k==4:return not any(all(i==j or COARSE[v[i]][v[j]] for j in range(4)) for i in range(4))
  i=order[k]
  for p in ds[i]:
   t=te
   for j in order[:k]:
    if COARSE[p][v[j]]:t|=tr[4*i+j]
    if COARSE[v[j]][p]:t|=tr[4*j+i]
   if not trace_ok(t):continue
   v[i]=p
   if rec(k+1,t):return True
  return False
 return rec(0,0)

def sums(rs):
 if not rs:return (0,)
 h=max(rs)
 return (h,) if rs.count(h)==1 else tuple(range(h+1))
def add(a,b,z):return z==max(a,b) if a!=b else z<=a

def rank_spec(word,t,i):
 ty=sorted(set(word));unit=[bool(h>>i&1) for h in ty]+[bool(t>>i&1)]
 if i>=2:yield 1,tuple(int(x) for x in unit);return
 low=[j for j,x in enumerate(unit) if not x]
 for a in range(1,len(low)+2):
  for vs in product(range(a),repeat=len(low)):
   if not set(range(1,a)).issubset(vs):continue
   s=[a]*len(unit)
   for j,x in zip(low,vs):s[j]=x
   yield a,tuple(s)
@lru_cache(None)
def subset_data(word,rs):
 ty=sorted(set(word));r=[rs[ty.index(x)] for x in word];z=rs[-1];N=1<<len(word)
 sm=[sums([r[i] for i in range(len(word)) if m>>i&1]) for m in range(N)]
 return tuple(tuple(a for a in sm[m] if any(add(a,b,z) for b in sm[(N-1)^m])) for m in range(N))

# (earliest eigenvalue, terminal eigenvalue, f0,f1,u0,u1,shape)
S=[]
for a in range(1,7):
 S.append((a,a,a,a,a,a,'S'))
 for b in range(a+1,7):
  S.extend(((a,b,a,b,a,b,'L'),(a,b,b,a,b,a,'R')))
  if b<=a+2:S.append((a,b,a,a,b,b,'M'))

def grids(word,t,case,st,slow4,slow5):
 top=tuple(a for a,r in case);ty=sorted(set(word));w=[tuple(rs[j] for a,rs in case) for j in range(len(ty))]
 g=tuple(rs[-1] for a,rs in case);cells=list(product(*(range(a+1) for a in top)))
 idx={v:i for i,v in enumerate(cells)};n=len(cells);adj=[set() for v in cells]
 for i,v in enumerate(cells):
  for a in w:
   for h in product(*(sums([v[j],a[j]]) for j in range(4))):adj[i].add(idx[h])
 def dist(k):
  d=[99]*n;d[k]=0;q=[k]
  for a in q:
   for b in adj[a]:
    if d[b]==99:d[b]=d[a]+1;q.append(b)
  return d
 d=dist(0);e=dist(idx[g]);allowed=0;f=fmask(word)
 for q in slow4[t]:
  if q&f==f:allowed|=q
 if d[idx[g]]!=5:return None
 dom=[None]*n
 for i,v in enumerate(cells[1:],1):
  u=sum(1<<j for j in range(4) if v[j]==top[j]);axis=sum(x!=0 for x in v)==1
  a_=[]
  for s in S:
   a,b,x,y,p,q,sh=s
   if v in st and (a,b,sh)!=(st[v]+1,st[v]+2,'M'):continue
   if min(x,y)<max(1,5-e[i]) or min(p,q)<max(1,6-e[i]):continue
   if max(x,y)>d[i] or max(p,q)>d[i]+1:continue
   if sh=='M' and u and b!=a+1:continue
   if axis and (max(x,y)>2 or b>3):continue
   if axis and u&TH and a==b:continue
   if a==1 and u and not (allowed>>(u-1)&1):continue
   if b==6 and not slow4[u]:continue
   if (x==6 or y==6) and not slow5[u]:continue
   if u==15 and a==1:continue
   a_.append(s)
  if not a_:return None
  dom[i]=a_
 return cells,idx,dom,top

def prime_ok(grid,j,p):
 cells,idx,dom,top=grid;p=P[p]
 for v in cells:
  if v[j]:continue
  common=None
  for k in range(top[j]+1):
   i=idx[v[:j]+(k,)+v[j+1:]]
   if not i:continue
   sig=set()
   for a,b,x,y,u,w,sh in dom[i]:
    if sh=='M':sig.update(((p[a-1],p[b-1]),(p[b-1],p[a-1])))
    elif any(v) or p[x-1]==p[y-1]:sig.add((p[x-1],p[y-1]))
   common=sig if common is None else common&sig
   if not common:return False
 return True

def test(word,t,slow4,slow5):
 counts=Counter();L=len(word)
 for case in product(*(rank_spec(word,t,i) for i in range(4))):
  counts['spec']+=1;top=tuple(a for a,r in case);sd=[subset_data(word,r) for a,r in case];st={};bad=False
  for m in range(1,1<<L):
   h=m.bit_count()-1
   for c in product(*(a[m] for a in sd)):
    if not any(c) or c in st and st[c]!=h:bad=True;break
    st[c]=h
   if bad:break
  if bad:counts['short']+=1;continue
  eq=[0]*4;tr=[0]*16
  for j in range(4):
   fib=defaultdict(list)
   for c,h in st.items():fib[c[:j]+c[j+1:]].append((c,h))
   for cells in fib.values():
    for (a,x),(b,y) in combinations(cells,2):
     if x==y:continue
     e=ED[min(x,y),max(x,y)];eq[j]|=e
     for i in range(4):
      if i!=j and a[i]==top[i]:tr[4*i+j]|=e
  ds=[domain(e) for e in eq]
  if not partition_exists(ds,tr):counts['prefix']+=1;continue
  grid=grids(word,t,case,st,slow4,slow5)
  if grid is None:counts['initial']+=1;continue
  ds=[tuple(p for p in ds[j] if prime_ok(grid,j,p)) for j in range(4)]
  if not partition_exists(ds,tr):counts['fiber']+=1;continue
  raise AssertionError(('unexcluded',t,word,case,ds))
 print('case',t,word,dict(counts),flush=True)
 return counts

if __name__=='__main__':
 a,b=family_table();tot=Counter()
 for t,w in CASES:tot.update(test(w,t,a,b))
 print('TOTAL',dict(tot));print('PASS: all robust-cost-five mixed grade-six terminals excluded')
