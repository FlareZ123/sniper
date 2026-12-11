#!/usr/bin/env python3
"""Exact grade-seven exclusion with three repeated and one thin odd primary.
No numerical-prime or exponent cutoff; only relative order ranks.
"""
from itertools import product,combinations,combinations_with_replacement,permutations
from functools import lru_cache,reduce
from collections import Counter
import sys
L=6;D=7
ROBUST=[(0,(1,1,2,2,4,4)),(0,(1,1,2,2,12,12)),(0,(1,1,10,10,12,12)),(0,(9,9,10,10,12,12)),(1,(2,2,4,4,9,9)),(8,(1,1,2,2,12,12)),(8,(1,1,10,10,12,12)),(8,(9,9,10,10,12,12)),(9,(1,2,2,4,4,8))]
EXCEPTIONAL=[(8,(2,2,4,4,8,8)),(8,(0,0,4,4,8,8)),(8,(0,2,2,4,4,8))]
def sym(x,p):return (x&8)|sum(((x>>i)&1)<<p[i] for i in range(3))
def fm(w):return sum(1<<(m-1) for m in set(w))
def robust(w,t):
 c=[sum(x>>i&1 for x in w) for i in range(4)]
 return all(c[i]>=1 if t>>i&1 else c[i]>=2 if i<3 else c[i]!=1 for i in range(4))
def family_table():
 n=1<<14;ps=list(permutations(range(3)))
 fam=[f for f in range(n) if reduce(int.__or__,[m for m in range(1,15) if f>>(m-1)&1],0)==15]
 assert len(fam)==15913
 A=[[bytearray(n) for _ in range(16)] for k in range(2)]
 for k in range(1,7):
  for w in combinations_with_replacement(range(1,15),k):
   f=fm(w)
   for t in range(16):
    if robust(w,t):
     A[1][t][f]=1
     if k<=5:A[0][t][f]=1
 for a in A:
  for f in a:
   for i in range(14):
    b=1<<i
    for j in range(n):
     if j&b:f[j]|=f[j^b]
 for t in range(16):
  if t!=min(sym(t,p) for p in ps):continue
  F=[f for f in fam if not A[0][t][f]];F6=[f for f in F if A[1][t][f]];F7=[f for f in F if not A[1][t][f]]
  assert F7==([fm((1,2,4,8))] if t==8 else [])
  pats=[fm(tuple(sym(x,p) for x in w)) for u,w in ROBUST if u==t for p in ps if sym(t,p)==t]
  for u,w in ROBUST:
   if u==t:assert robust(w,t) and len(w)==6
  assert all(any(f&q==q for q in pats) for f in F6)
  if F:print('target',t,'families no<=5',len(F),'no<=6',len(F7),flush=True)

N=1<<L
pairs=[(a,b) for a,b in combinations(range(1,N),2) if a.bit_count()!=b.bit_count()]
E=list(combinations(range(L),2));ED={e:1<<i for i,e in enumerate(E)}
pairbits=[ED[tuple(sorted((a.bit_count()-1,b.bit_count()-1)))] for a,b in pairs]
@lru_cache(None)
def union(x):
 r=0
 while x:
  b=x&-x;r|=pairbits[b.bit_length()-1];x^=b
 return r
def parts(n):
 def rec(p):
  if len(p)==n:yield tuple(p);return
  for x in range(max(p)+2):yield from rec(p+[x])
 yield from rec([0])
P=[p for p in parts(D) if max(p)>0]
PE=[sum(ED[a,b] for a,b in E if sorted(p[a:a+2])==sorted(p[b:b+2])) for p in P]
PM=[sum(1<<j for j,(a,b) in enumerate(combinations(range(D),2)) if p[a]==p[b]) for p in P]
COARSE=[[PM[j]&~PM[i]==0 for j in range(len(P))] for i in range(len(P))]
@lru_cache(None)
def domain(e):return tuple(i for i in range(len(P)) if e&~PE[i]==0)
@lru_cache(None)
def trace_ok(edges):
 par=list(range(L))
 def root(x):
  while par[x]!=x:x=par[x]
  return x
 for j,(a,b) in enumerate(E):
  if edges>>j&1:par[root(a)]=root(b)
 for a,b in combinations(range(D),2):
  if (b-a)%2:continue
  q=[0]*L
  for t in range(a,b):q[root(t)]+=(-1)**(t-a)
  if not any(q):return False
 return True
@lru_cache(None)
def partition_exists(eq,tr):
 ds=[domain(e) for e in eq];order=sorted(range(4),key=lambda i:len(ds[i]));v=[-1]*4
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

def specs(w,t,i):
 ty=sorted(set(w));unit=[bool(h>>i&1) for h in ty]+[bool(t>>i&1)]
 if i==3:yield 1,tuple(int(x) for x in unit);return
 low=[j for j,x in enumerate(unit) if not x]
 for a in range(1,len(low)+2):
  for vs in product(range(a),repeat=len(low)):
   if not set(range(1,a)).issubset(vs):continue
   s=[a]*len(unit)
   for j,x in zip(low,vs):s[j]=x
   yield a,tuple(s)
@lru_cache(None)
def sums(rs):
 if not rs:return 1
 h=max(rs);return (1<<(h+1))-1 if rs.count(h)>1 else 1<<h
def rankdata(w,t,i):
 ty=sorted(set(w));alts=[a for k in range(1,L) for a in combinations_with_replacement(range(len(ty)),k)];out=[]
 for a,rs in specs(w,t,i):
  r=[rs[ty.index(x)] for x in w];z=rs[-1];sm=[sums(tuple(r[j] for j in range(L) if m>>j&1)) for m in range(N)]
  if not sm[-1]>>z&1:continue
  ss=[]
  for m in range(N):
   x=0
   for j in range(a+1):
    if not sm[m]>>j&1:continue
    for k in range(a+1):
     if sm[(N-1)^m]>>k&1 and (z==max(j,k) if j!=k else z<=j):x|=1<<j;break
   ss.append(x)
  ov=sum(1<<k for k,(m,n) in enumerate(pairs) if ss[m]&ss[n])
  uv=sum(1<<k for k,(m,n) in enumerate(pairs) if ss[m]&ss[n]&(1<<a))
  zero=sum(1<<k for k in range(1,N) if ss[k]&1)
  alt=sum(1<<k for k,v in enumerate(alts) if sums(tuple(rs[j] for j in v))>>z&1)
  out.append((a,rs,tuple(ss),ov,uv,zero,alt))
 return out

def run(t,w):
 data=[rankdata(w,t,i) for i in range(4)];c=Counter()
 # For mask-zero factors, entirely nonunit subwords have unknown gap.
 # Use their exact projection grade for conflicts, but omit their
 # residue-pair/trace constraints unless a unit factor is also present.
 unit=sum(1<<j for j,x in enumerate(w) if x);valid=sum(1<<k for k,(a,b) in enumerate(pairs) if a&unit and b&unit)
 print('start',t,w,[len(x) for x in data],flush=True)
 d=data[3][0]
 for a in data[0]:
  for b in data[1]:
   abalt=a[6]&b[6]&d[6];abzero=a[5]&b[5]&d[5];abov=a[3]&b[3]&d[3]
   for e in data[2]:
    c['spec']+=1
    if abalt&e[6]:c['short']+=1;continue
    if abzero&e[5] or abov&e[3]:c['conflict']+=1;continue
    case=(a,b,e,d);ovs=[a[3],b[3],e[3],d[3]];uvs=[a[4],b[4],e[4],d[4]]
    eq=[];tr=[0]*16
    for j in range(4):
     v=reduce(int.__and__,[ovs[i] for i in range(4) if i!=j],(1<<len(pairs))-1);eq.append(union(v&valid))
     for i in range(4):
      if i!=j:tr[4*i+j]=union(v&uvs[i]&valid)
    if not partition_exists(tuple(eq),tuple(tr)):c['prefix']+=1;continue
    raise AssertionError(('surviving rank specification',t,w,tuple((a[0],a[1]) for a in case)))
 print('case',t,w,dict(c),flush=True)
 return c
if __name__=='__main__':
 family_table()
 for title,words in [('robust',ROBUST),('exceptional',EXCEPTIONAL)]:
  tot=Counter()
  for t,w in words:tot.update(run(t,w))
  print('TOTAL',title,dict(tot),flush=True)
 print('PASS: all grade-seven terminal cases excluded')
