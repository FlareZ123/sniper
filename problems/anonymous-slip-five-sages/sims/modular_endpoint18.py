#!/usr/bin/env python3
"""Exact CRT histogram encoding of the five-sage ordered-neighbor model.
No fixed histogram support or class counts. Two modular representations,
short trade parity, integral mod-three saturation, and guarded star capacities.
"""
from anchor_cnf18 import CNF,P,PI,V,VI,SV,VS,T,trades
from quotient_exact18 import binary16,binary18,parity,R,mod_rank
from itertools import product,permutations,combinations
from collections import Counter
import argparse
TR=list(permutations(range(5),3)); TI={t:i for i,t in enumerate(TR)}
E=[]; acts=[]; C=[p for p in P if p[0]==0];CI={p:i for i,p in enumerate(C)}
def cyc(p):
 i=p.index(0);return p[i:]+p[:i]
for t in TR:E.append(tuple(sorted({CI[cyc(P[s])] for s in VS[VI[t]]})))
assert len(set(E))==60 and all(len(e)==2 for e in E)
for g in P:
 for rev in (0,1):
  a=[VI[tuple(g[i] if i>=0 else -1 for i in (v[::-1] if rev else v))] for v in V]
  acts.append(a)
def reps(k):
 masks=sorted(sum(1<<j for j in c) for c in combinations(range(60),k) if len({v for j in c for v in E[j]})==2*k)
 seen=set();out=[]
 for m in masks:
  if m in seen:continue
  out.append(m);J=[j for j in range(60) if m>>j&1]
  seen.update(sum(1<<TI[V[a[VI[TR[j]]]]] for j in J) for a in acts)
 assert len(seen)==len(masks)
 if k==2:assert(len(masks),len(out))==(1530,13)
 return out
F=sorted({(s,t) for ss in VS for s,t in combinations(ss,2)})
assert len(F)==1260
RES=sorted({tuple(x%3 for x in h) for h in T});PAR=sorted({tuple(x%2 for x in h) for h in T});assert len(RES)==9 and len(PAR)==4
OK={(RES.index(tuple(x%3 for x in h)),PAR.index(tuple(x%2 for x in h))) for h in T};assert len(OK)==21
HPA={h:tuple(i for i in range(len(PAR)) if (j,i) in OK) for j,h in enumerate(RES)}
def lex(f,X,order,a,g):
 prev=None
 for v in order:
  w=a[v];x,y=X[v],X[w];z=f.var();G=[] if prev is None else [-prev]
  for c,d in product(range(3),repeat=2):
   if c>g[d]:f.add(*G,-x[c],-y[d])
   elif c==g[d]:f.add(*G,-x[c],-y[d],z)
   if c!=g[d]:f.add(-x[c],-y[d],-z)
  if prev is not None:f.add(-z,prev)
  prev=z

def gen(k,rep,mode,path,cube=None,fixed=None,fixed_list=None):
 mask=reps(k)[rep];J=[j for j in range(60) if mask>>j&1];marked={VI[TR[j]] for j in J}
 stab=[a for a in acts if {a[v] for v in marked}==marked]
 f=CNF();X=[[f.var() for _ in range(3)] for v in V]
 for x in X:f.one(x)
 # CRT channels are exact: a count in [0,5] is determined by its residues
 # modulo 2 and 3. Combined residues have exactly 21 feasible states.
 A=[[f.var() for _ in RES] for s in P];B=[[f.var() for _ in PAR] for s in P]
 for s in range(120):
  f.one(A[s]);f.one(B[s])
  for i,j in product(range(9),range(4)):
   if (i,j) not in OK:f.add(-A[s][i],-B[s][j])
  for c in range(3):
   x=[X[v][c] for v in SV[s]]
   for w in product((0,1),repeat=5):
    z=[-a if b else a for a,b in zip(x,w)];n=sum(w)
    f.add(*z,*(A[s][i] for i,r in enumerate(RES) if r[c]==n%3))
    f.add(*z,*(B[s][j] for j,p in enumerate(PAR) if p[c]==n%2))
 for s,t in F:
  for i,r in enumerate(RES):
   if sum(r)==5:f.add(-A[s][i],-A[t][i])
   else:
    for j in HPA[r]:f.add(-A[s][i],-A[t][i],-B[s][j],-B[t][j])
 # The clique capacity of each residue and parity class is exact given the
 # shared view's color. Distinct seats have distinct compatible histograms.
 if mode>=1:
  for v,ss in enumerate(VS):
   for i,r in enumerate(RES):
    for c in range(3):
     n=sum(1 for h in T if h[c] and tuple(x%3 for x in h)==r)
     if n>=6:continue
     for sub in combinations(ss,n+1):f.add(-X[v][c],*(-A[s][i] for s in sub))
   for j,b in enumerate(PAR):
    for c in range(3):
     n=sum(1 for h in T if h[c] and tuple(x%2 for x in h)==b)
     if n>=6:continue
     for sub in combinations(ss,n+1):f.add(-X[v][c],*(-B[s][j] for s in sub))
 # Pair multiset histogram; exact six types, only 9 assignments.
 cache={};H2=[(a,b) for a in range(3) for b in range(a,3)];HI={h:i for i,h in enumerate(H2)}
 def pair(a,b):
  u=tuple(sorted((a,b)))
  if u in cache:return cache[u]
  z=[f.var() for h in H2];f.one(z);cache[u]=z
  for c,d in product(range(3),repeat=2):f.add(-X[a][c],-X[b][d],z[HI[tuple(sorted((c,d)))]] )
  return z
 EP=[pair(SV[s][0],SV[s][4]) for s in range(120)]
 rv=set();local=[]
 for j,t in enumerate(TR):
  v=VI[t];ss=VS[v]
  if j not in J:
   for i in range(6):f.add(*(-EP[s][i] for s in ss))
   continue
  for s in ss[1:]:
   for i in range(6):f.add(-EP[s][i],EP[ss[0]][i]);f.add(EP[s][i],-EP[ss[0]][i])
  ps=[tuple(sorted(set(SV[s][1:4])-{v})) for s in ss];vv=sorted({u for p in ps for u in p});rv.update(vv);assert len(vv)==8
  rp=[pair(*p) for p in ps]
  for i in range(6):f.one([z[i] for z in rp])
  pp=[(vv.index(a),vv.index(b)) for a,b in ps]
  rows=[w for w in product(range(3),repeat=8) if len({tuple(sorted((w[a],w[b]))) for a,b in pp})==6];assert len(rows)==24
  z=[f.var() for _ in rows];f.one(z)
  for u,w in zip(z,rows):
   for a,c in zip(vv,w):f.add(-u,X[a][c])
  for i,a in enumerate(vv):
   for c in range(3):f.add(-X[a][c],*(u for u,w in zip(z,rows) if w[i]==c))
  local.append((vv,rows))
 # Normalize full coloring under mask stabilizer x global color permutations,
 # comparing the residual interior coordinates first. Or use a canonical cube.
 rv=sorted(rv);order=rv+[v for v in range(100) if v not in rv]
 if fixed_list is not None:
  assert fixed is None and cube is None and fixed_list
  z=[f.var() for w in fixed_list];f.add(*z)
  for u,w in zip(z,fixed_list):
   assert len(w)==100 and set(w)<=set("-012")
   for v,c in enumerate(w):
    if c!="-":f.add(-u,X[v][int(c)])
 elif fixed is not None:
  assert cube is None and len(fixed)==100 and set(fixed)<=set("-012")
  for v,c in enumerate(fixed):
   if c!="-":f.add(X[v][int(c)])
 elif cube is not None:
  table=set()
  for comb in product(*(rows for vv,rows in local)):
   d={};ok=True
   for (vv,_),w in zip(local,comb):
    for v,c in zip(vv,w):
     if v in d and d[v]!=c:ok=False
     d[v]=c
   if ok:table.add(tuple(d[v] for v in rv))
  ri={v:i for i,v in enumerate(rv)};ret=[]
  for w in sorted(table):
   if all(w<=tuple(g[w[ri[a[v]]]] for v in rv) for a in stab for g in permutations(range(3))):ret.append(w)
  print('canonical cubes',len(ret),flush=True);w=ret[cube]
  for v,c in zip(rv,w):f.add(X[v][c])
  for a in stab:
   for g in permutations(range(3)):
    if w==tuple(g[w[ri[a[v]]]] for v in rv) and not (a==list(range(100)) and g==(0,1,2)):lex(f,X,order,a,g)
 else:
  for a in stab:
   for g in permutations(range(3)):
    if not (a==list(range(100)) and g==(0,1,2)):lex(f,X,order,a,g)
 # Optional direct cancellation of double-overlap collisions.
 if mode>=1:
  d={}
  for w in product(range(3),repeat=3):d.setdefault(tuple(w.count(c) for c in range(3)),[]).append(w)
  for s,t in F:
   u=sorted(set(SV[s])-set(SV[t]));v=sorted(set(SV[t])-set(SV[s]));assert len(u)==len(v)
   if len(u)==3:
    for L in d.values():
     for a,b in product(L,repeat=2):f.add(*(-X[i][c] for i,c in zip(u,a)),*(-X[i][c] for i,c in zip(v,b)))
 # New complete parity span with short checks; every row is a binary trade.
 if mode>=2:
  rows=[tuple(a+b) for a,b in trades()[:40]]+binary16()+binary18()
  assert all(all(sum(s in ss for s in row)%2==0 for ss in VS) for row in rows)
  Y=[[f.var() for _ in range(2)] for s in P]
  for s in range(120):
   for j,p in enumerate(PAR):
    for c in range(2):f.add(-B[s][j],Y[s][c] if p[c] else -Y[s][c])
  for row in rows:
   for c in range(2):f.parity([Y[s][c] for s in row])
 # Mod-three trade closure with repaired short lattice and long orbits.
 # One-hot modular addition; actual residue assignment extends all gates.
 if mode>=3:
  Z=[[[f.var() for _ in range(3)] for c in range(2)] for s in P]
  for s in range(120):
   for c in range(2):
    f.one(Z[s][c])
    for j,r in enumerate(RES):f.add(-A[s][j],Z[s][c][r[c]])
  U=[[parity(p)*int(p[0]==a) for p in P] for a in range(5)]
  rows=R+U
  assert mod_rank(rows,3)==45
  def plus(a,b):
   z=[f.var() for _ in range(3)];f.one(z)
   for i,j in product(range(3),repeat=2):f.add(-a[i],-b[j],z[(i+j)%3])
   return z
  for row in rows:
   for c in range(2):
    z=None
    for s,k in enumerate(row):
     if not k:continue
     a=[Z[s][c][(i*k)%3] for i in range(3)]
     z=a if z is None else plus(z,a)
    f.add(z[0])
 f.write(path);print('rep',rep,'mask',mask,'stab',len(stab),'mode',mode,'cube',cube,'vars',f.n,'clauses',len(f.cl),flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('rep',type=int);p.add_argument('out');p.add_argument('--k',type=int,default=2);p.add_argument('--mode',type=int,default=3);p.add_argument('--cube',type=int);p.add_argument('--fix');p.add_argument('--fix-list');a=p.parse_args();gen(a.k,a.rep,a.mode,a.out,a.cube,a.fix,[w.strip().split('fixed=')[-1] for w in open(a.fix_list) if w.strip()] if a.fix_list else None)
