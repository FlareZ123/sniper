#!/usr/bin/env python3
"""Exact replay of the D3-not-D4 degree-boundary classification.
Uses only the Python standard library. The rational dual certificates were
originally proposed by SciPy/HiGHS and are replayed from boundary_duals.b64.
Fraction checks every identity, sign and bound; no numeric solver is trusted.
The 12-position graph coverage is generated independently of graph atlases.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
from base64 import b64decode
from zlib import decompress

DUAL_BYTES=decompress(b64decode(Path(__file__).with_name("boundary_duals.b64").read_bytes()))
assert sha256(DUAL_BYTES).hexdigest()=="2d44e34d48a1d8986d8cc8bd027615ab1fc0bf80c9ccd661ea55fc6f881e373b"
DUAL_LINES=DUAL_BYTES.decode("ascii").splitlines()

REPS = [
 (30,2145,2145,2433,2433,1542,1542,1560,1560,480,480,30),
 (30,2145,2209,2369,2433,1542,1546,1556,1560,480,480,30),
 (30,417,833,833,3329,3138,172,3138,30,3084,688,688),
 (30,801,1345,2369,897,3138,172,3152,30,3090,676,680),
 (30,225,3105,3137,3201,774,778,786,2272,1248,540,284),
 (30,1121,2209,3137,3201,774,778,788,2272,1248,538,284),
 (30,225,3105,3137,3329,774,778,2818,240,1248,540,156),
 (30,2145,1185,3137,3329,774,778,2820,240,1248,540,154),
 (30,1121,2241,3329,3585,2818,774,1796,232,240,154,60),
 (30,673,1313,2337,3201,78,3232,338,652,3330,596,600),
 (30,353,2209,1313,2625,526,1170,836,2186,1200,2632,1300),
 (30,673,1345,2625,3201,3138,172,338,2692,1290,564,312)]
CORE=(20510,41313,10401,34081,10817,16910,5266,17220,6282,38064,27208,34068,9025,5142,33953,18954)
ALL=(1<<12)-1
SIX=[sum(1<<p for p in s) for s in combinations(range(12),6)]

def valid(A,deg=None,saturated=False):
 n=len(A)
 for i in range(n):
  assert A[i]>>n==0 and not(A[i]>>i&1)
  if deg is not None:assert A[i].bit_count()==deg
 for i,j in combinations(range(n),2):
  e=A[i]>>j&1
  assert e==(A[j]>>i&1)
  if e:assert not(A[i]&A[j])
  elif saturated:assert A[i]&A[j]

def iso(A,B):
 if len(A)!=len(B):return False
 n=len(A)
 # Isomorphism invariant signatures and common-neighbor counts only prune;
 # every returned bijection preserves every adjacency.
 def data(X):
  D=[[(X[i]&X[j]).bit_count() for j in range(n)] for i in range(n)]
  sig=[(X[i].bit_count(),tuple(sorted((X[i]>>j&1,D[i][j]) for j in range(n) if i!=j))) for i in range(n)]
  return D,sig
 DA,SA=data(A); DB,SB=data(B)
 if Counter(SA)!=Counter(SB):return False
 opts=[[j for j in range(n) if SA[i]==SB[j]] for i in range(n)]
 mp={};used=set()
 def rec():
  if len(mp)==n:return True
  def ok(i,j):return j not in used and all((A[i]>>p&1)==(B[j]>>q&1) and DA[i][p]==DB[j][q] for p,q in mp.items())
  remain=[(i,[j for j in opts[i] if ok(i,j)]) for i in range(n) if i not in mp]
  i,c=min(remain,key=lambda z:len(z[1]))
  for j in c:
   mp[i]=j;used.add(j)
   if rec():return True
   used.remove(j);del mp[i]
  return False
 return rec()

def generate_coverage():
 for A in REPS:valid(A,4)
 assert all(not iso(A,B) for A,B in combinations(REPS,2))
 pairs=list(combinations(range(7),2));idx={e:i for i,e in enumerate(pairs)}
 pmaps=[tuple(1<<idx[tuple(sorted((p[i],p[j])))] for i,j in pairs) for p in permutations(range(7))]
 seen=set();rooted=Counter();n7=0
 for es in combinations(range(21),8):
  m=sum(1<<i for i in es)
  if m in seen:continue
  F=[0]*7
  for e in es:
   i,j=pairs[e];F[i]|=1<<j;F[j]|=1<<i
  if any(t.bit_count()>4 for t in F):continue
  if any(F[i]>>j&1 and F[i]&F[j] for i,j in pairs):continue
  n7+=1
  # Mark all labelings of this seven-vertex graph. All are valid.
  for p in pmaps:seen.add(sum(p[e] for e in es))
  goal=tuple(4-t.bit_count() for t in F)
  rows=[tuple(c) for c in combinations(range(7),3) if all(not(F[i]>>j&1) for i,j in combinations(c,2))]
  for rs in combinations_with_replacement(rows,4):
   if tuple(sum(i in r for r in rs) for i in range(7))!=goal:continue
   H=[0]*12
   def edge(i,j):H[i]|=1<<j;H[j]|=1<<i
   for i in range(1,5):edge(0,i)
   for i,j in pairs:
    if F[i]>>j&1:edge(i+5,j+5)
   for i,row in enumerate(rs):
    for j in row:edge(i+1,j+5)
   valid(H,4)
   matches=[i for i,A in enumerate(REPS) if iso(H,A)]
   assert len(matches)==1,(H,matches)
   rooted[matches[0]]+=1
 assert set(rooted)==set(range(12))
 print('COVERAGE: 7-vertex representatives',n7,'labeled valid',len(seen),'rooted constructions',sum(rooted.values()),'classes',sorted(rooted.items()))

def trace_data(A):
 I={sum(1<<p for p in s) for s in combinations(range(12),4) if all(not(A[i]>>j&1) for i,j in combinations(s,2))}
 forced={T:{ALL^T^N for p,N in enumerate(A) if not(T>>p&1) and not(T&N)} for T in I}
 V=set(I)
 while True:
  W={T for T in V if forced[T]<=V}
  if W==V:break
  V=W
 M=set(A)
 while M<=V:
  W=M|set().union(*(forced[T] for T in M))
  if W==M:break
  M=W
 return I,forced,V,M

def half(F):return next((B for B in SIX if all((B&T).bit_count()==2 for T in F)),None)

def families(V,M,forced):
 # A present type forces all its successors. Mutual reachability components
 # are all-in or all-out. Enumerating all components is exhaustive.
 opts=V-M
 def reach(t):
  R={t}
  while True:
   S=R|set().union(*(forced[x]&opts for x in R))
   if S==R:return R
   R=S
 reachs={t:reach(t) for t in opts};left=set(opts);parts=[]
 while left:
  t=min(left);part={u for u in reachs[t] if t in reachs[u]};parts.append(part);left-=part
 for m in range(1<<len(parts)):
  F=M|set().union(*(s for i,s in enumerate(parts) if m>>i&1))
  if all(forced[T]<=F for T in F):yield sorted(F)

def constraints(A,F):
 S=set(F);n=len(F)
 C=[[int(T>>p&1) for T in F] for p in range(12)]
 D=[[int(not T&U) for U in F] for T in F]
 E=[]
 for T,U in combinations(F,2):
  if T&U:continue
  R=ALL^T^U
  # These three sufficient conditions force existence of an edge.
  if R not in S or R in A or any((N==T and U>>p&1) or (N==U and T>>p&1) for p,N in enumerate(A)):
   E.append((T,U))
 K=[[int(bool(T&W) and bool(U&W)) for W in F] for T,U in E]
 P=[[-x for x in row] for row in D]+K
 b=[-1]*n+[1]*len(K)
 return C,D,P,b

cert_hash=sha256();cert_count=0;max_denom=1

def certified_lower(c,P,b,C,d,lower):
 """For x>=0,Px<=b,Cx=d, verify c.x>=lower via exact LP dual.
 The supplied sparse rational dual is checked without a solver.
 """
 global cert_count,max_denom
 yz=[Q(0)]*(len(P)+len(C))
 for token in DUAL_LINES[cert_count].split():
  i,v=token.split(":");i=int(i)
  assert 0<=i<len(yz) and yz[i]==0
  yz[i]=Q(v)
 y,z=yz[:len(P)],yz[len(P):]
 assert all(t<=0 for t in y)
 for j in range(len(c)):
  assert sum(y[i]*P[i][j] for i in range(len(P)))+sum(z[i]*C[i][j] for i in range(len(C)))<=c[j]
 value=sum(t*q for t,q in zip(y,b))+sum(t*q for t,q in zip(z,d))
 assert value>=lower,(value,lower)
 cert_count+=1;max_denom=max(max_denom,*(t.denominator for t in y+z));cert_hash.update(repr((y,z)).encode())

def impossible_positive(C,P,b):
 n=len(C[0]);P2=[row+[0] for row in P]+[[-int(i==j) for j in range(n)]+[1] for i in range(n)]
 certified_lower([0]*n+[-1],P2,b+[0]*n,[row+[0] for row in C],[1]*12,0)

def forced_complete_witness(A,F,C,D,P,b):
 # In representative 3, the two types have maximum potential degree 1.
 for T in (60,142):
  certified_lower([-x for x in D[F.index(T)]],P,b,C,[1]*12,-1)
 assert all(sum(T>>p&1 for p in (1,4,5,7))+int(not T&60)+int(not T&142)==2 for T in F)


def classify():
 valid(CORE,saturated=True)
 stats=Counter();summary=[]
 for j,A in enumerate(REPS):
  I,forced,V,M=trace_data(A)
  if not M<=V:
   stats['closure impossible']+=1;summary.append((j,'closure impossible'));continue
  if half(V) is not None:
   stats['universal half']+=1;summary.append((j,'universal half'));continue
  local=Counter()
  for F in families(V,M,forced):
   if half(F) is not None:local['support half']+=1;continue
   C,D,P,b=constraints(A,F)
   if j==3:
    assert set(F)==V
    forced_complete_witness(A,F,C,D,P,b);local['mixed half']+=1;continue
   if j==10:
    # No triangle in disjointness graph: all its edges are forced complete.
    G=tuple(sum(1<<k for k,U in enumerate(F) if not T&U) for T in F)
    valid(G)
    if any(all(sum(row>>k&1 for k in s)==2 for row in G) for s in combinations(range(len(F)),6)):
     local['type half']+=1;continue
    if iso(G,CORE):local['core']+=1;continue
   assert j in (2,10),(j,F)
   impossible_positive(C,P,b);local['dual impossible']+=1
  summary.append((j,dict(local)));stats.update(local)
 print('TRACE CASES',summary)
 assert stats==Counter({'closure impossible':5,'universal half':4,'support half':115,'mixed half':1,'type half':50,'core':2,'dual impossible':348}),stats
 assert cert_count==len(DUAL_LINES)
 print('EXACT DUAL CERTIFICATES',cert_count,'max denominator',max_denom,'sha256',cert_hash.hexdigest())
 print('PASS: all D2-holding D4 failures at the degree boundary have the core')

if __name__=='__main__':
 generate_coverage();classify()
