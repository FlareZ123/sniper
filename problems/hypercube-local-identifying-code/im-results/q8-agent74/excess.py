#!/usr/bin/env python3
"""One-parity tight-budget CNFs with component-excess and connector cuts.
For residual slack <=1 all nonisolated projected components are trees,
except possibly one triangle with tree attachments. Branch on its deficit.
"""
import itertools as I, sys
ns={};exec(open(__file__.replace('excess.py','tight.py')).read().split('# S fixed on even parity.')[0],ns)
CNF,P,Q,N=ns['CNF'],ns['P'],ns['Q'],ns['N'];X={x:x+1 for x in range(256)}
CASES={
 'pair17i3':({0,3},19,20,3,11),
 'tri17i1':({0,3,5},20,19,1,11),
 'path17i1':({0,3,12},20,19,1,11),
 'tri17':({0,3,5},20,19,0,11),
 'path17':({0,3,12},20,19,0,11),
 'pair18':({0,3},20,19,0,9),
 'pair18i1':({0,3},20,19,1,9),
 'single18':({0},19,20,0,10),
}
case,mode,path=sys.argv[1:4];S,a,b,iopp,t=CASES[case];d=int(mode);p=a-len(S);l=39-len(S)-iopp-3*t
j={x:len(S&N[x]) for x in Q};J2={x for x in Q if j[x]>=2};J1={x for x in Q if j[x]==1};J0=set(Q)-J1-J2
slack=6*p+2*t+iopp+len(J2)-128
assert slack in (0,1) and 0<=d<=slack
hits=slack-d
# If exactly one J2 point is hit, branch optional specific point for symmetry.
# For a pair of isolates, the stabilizer swaps its two common neighbors;
# for triple cases no extra normalization of the hit is used.
forcedhit=None
if hits==1 and S=={0,3}:forcedhit=min(J2)
allowedJ2=J2 if hits else set()
if forcedhit is not None:allowedJ2={forcedhit}
B=[x for x in P if x not in S and not N[x]&(J2-allowedJ2)];BS=set(B);f=CNF(256)
f.exactly([X[x] for x in B],p)
for q in sorted(J1):f.add(*(X[x] for x in sorted(N[q]&BS)))
holes=[]
for q in sorted(J0):
 z=f.fresh();holes.append(z);ns=sorted(N[q]&BS);f.add(z,*(X[x] for x in ns))
 for x in ns:f.add(-z,-X[x])
f.exactly(holes,iopp)
hf=[]
for q in sorted(allowedJ2):
 z=f.fresh();hf.append(z);ns=sorted(N[q]&BS);f.add(-z,*(X[x] for x in ns))
 for x in ns:f.add(-X[x],z)
f.exactly(hf,hits)
# Exactly d triple-covered opposite vertices (one triangle when d=1).
tri=[]
for q in Q:
 ns=sorted(N[q]&BS)
 if d==0:
  for us in I.combinations(ns,3):f.add(*(-X[x] for x in us))
 else:
  for us in I.combinations(ns,3):
   z=f.fresh();tri.append(z);f.add(*(-X[x] for x in us),z)
   for x in us:f.add(-z,X[x])
f.exactly(tri,d)
# Every projected singleton needs >=2 nonisolated opposite codewords.
# Each other tree component needs q-1, and the one triangle saves at most 1.
maxsingle=(b-iopp-(p-t)+d)//2
H={x:{y for y in B if (x^y).bit_count()==2} for x in B};singles=[];high=[]
# A nontriangle tree with q>=2 costs >=2(q-2) excess over three; high-degree
# count <=q-2. Triangle component of q>=3 costs >=2q-5 and has <=q high-
# degree vertices. Thus total high-degree <= floor(l/2) for d=0, and
# <=floor((l+5)/2) for d=1 (triangle component contributes at most q).
maxhigh=(l+5*d)//2
maxsize=(l+4+d)//2  # maximum q>=2; q-1 upper degree, all components
for x in B:
 ns=sorted(H[x]);vx=X[x]
 z=f.fresh();singles.append(z);f.add(-vx,*(X[y] for y in ns),z)
 if maxhigh==0:
  for u,v in I.combinations(ns,2):f.add(-vx,-X[u],-X[v])
 else:
  z=f.fresh();high.append(z)
  for u,v in I.combinations(ns,2):f.add(-vx,-X[u],-X[v],z)
  if maxsize<=4+d:
   for us in I.combinations(ns,maxsize):f.add(-vx,*(-X[y] for y in us))
# If maxsize >=5, direct large-degree constraints can be huge; actual cube
# triangle-free degree <=4 and one triangle degree <=5, so skip redundant.
f.atmost(singles,maxsingle);f.atmost(high,maxhigh)
# When d=1 and l<=2, triangle component has exactly 3 vertices and all
# other components are K1/K2, so every pair of selected neighbors must
# themselves be adjacent. For d=0 and l<=3, at most one degree-two vertex.
if d==1 and l<=2:
 for x in B:
  for u,v in I.combinations(sorted(H[x]),2):
   if v not in H[u]:f.add(-X[x],-X[u],-X[v])
# Zero-slack pair geometry permits a selected free pair at 12.
if S=={0,3} and not hits:f.add(X[12])
if S=={0}:f.add(X[3])
# Lex-leader permutations preserving all fixed isolate data and normalization.
def lexperm(i,j):
 perm=lambda v:v if ((v>>i)^(v>>j))&1==0 else v^(1<<i)^(1<<j)
 e=None
 for u in B:
  v=perm(u)
  if u>=v:continue
  assert v in BS
  a,b=X[u],X[v]
  if e is None:f.add(-a,b)
  else:f.add(-e,-a,b)
  z=f.fresh()
  if e is not None:f.add(-z,e)
  f.add(-z,-a,b);f.add(-z,a,-b)
  p=[] if e is None else [-e]
  f.add(*p,-a,-b,z);f.add(*p,a,b,z);e=z
G={}
for i in range(8):
 sig=tuple((s>>i)&1 for s in sorted(S))
 if S=={0,3} and not hits:sig+=((12>>i)&1,)
 if S=={0}:sig+=((3>>i)&1,)
 if forcedhit is not None:sig+=((forcedhit>>i)&1,)
 G.setdefault(sig,[]).append(i)
for g in G.values():
 for i,jj in zip(g,g[1:]):lexperm(i,jj)
f.output(path);print(case,d,'slack',slack,'centers',len(B),'maxsingle/high/size',maxsingle,maxhigh,maxsize,'vars',f.nv,'clauses',len(f.cls))
