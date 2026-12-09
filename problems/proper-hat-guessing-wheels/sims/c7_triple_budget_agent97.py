#!/usr/bin/env python3
"""Exact certificate generator: three four-hit colours cannot coexist on C7.
Run from sims directory; imports c7_shared_sides_agent97.py. With --certify,
CaDiCaL generates LRAT and Lean Check97.lean checks against the emitted CNF.
The two formula types are sound necessary relaxations of the literal game.
"""
from c7_shared_sides_agent97 import Q,RECT,FIVE,triples,unmask,project,side_options,prep,bits
from itertools import product,combinations
from pathlib import Path
import argparse,subprocess,re,hashlib

class CNF:
 def __init__(self):self.ids={};self.cs=[]
 def v(self,*k):
  if k not in self.ids:self.ids[k]=len(self.ids)+1
  return self.ids[k]
 def add(self,*l):
  if any(x is True for x in l):return
  self.cs.append(tuple(x for x in l if x is not False))
 def save(self,path):
  with open(path,'w') as f:
   print('p cnf',len(self.ids),len(self.cs),file=f)
   for c in self.cs:print(*c,0,file=f)

def rows_only(n=7):
 f=CNF()
 for i,a,c in product(range(n),Q,Q):
  vs=[f.v('hit',i,a,c,b) for b in Q if b not in (a,c)]
  f.add(*vs)
  for x,y in combinations(vs,2):f.add(-x,-y)
 return f

def base():
 f=rows_only();count=0
 for w in product(Q,repeat=7):
  if w[0]>=3 or any(w[i]==w[(i+1)%7] for i in range(7)):continue
  count+=1;f.add(*(f.v('hit',i,w[i-1],w[(i+1)%7],w[i]) for i in range(7)))
 assert count==9828
 return f

def lits(f,i,b):return [f.v('hit',i,a,c,b) for a,c in product(Q,Q) if a!=b and c!=b]

def fix_mask(f,i,b,m):
 for j,v in enumerate(lits(f,i,b)):f.add(v if m>>j&1 else -v)

def add_pair(f,n,centers):
 for i,b in centers:
  for a,c in product(Q,Q):
   if b in (a,c):continue
   h=f.v('hit',i,a,c,b)
   L={u:f.v('hit',(i-1)%n,u,b,a) for u in Q if u!=a}
   R={v:f.v('hit',(i+1)%n,b,v,c) for v in Q if v!=c}
   for v in R:f.add(h,*L.values(),*(x for j,x in R.items() if j!=v))
   for u in L:f.add(h,*R.values(),*(x for j,x in L.items() if j!=u))
   for u,v in product(L,R):
    if len({a,u,c,v})==4:f.add(h,*(x for j,x in L.items() if j!=u),*(x for j,x in R.items() if j!=v))

def direct(t):
 f=base()
 for b,m in enumerate(t):
  s=unmask(b,m);fix_mask(f,0,b,s)
  p=[c for c in Q if c!=b];rows={p[j//4] for j in range(16) if s>>j&1};cols={p[j%4] for j in range(16) if s>>j&1}
  for side,om in [(-1,set(p)-rows),(1,set(p)-cols)]:
   for a in om:
    vs=[f.v('hit',6,u,b,a) if side==-1 else f.v('hit',1,b,u,a) for u in Q if u!=a]
    for k in range(4):f.add(*(l for j,l in enumerate(vs) if j!=k))
 add_pair(f,7,[(0,b) for b in range(3)])
 return f

def add_factor(f,i,b):
 for side in (-1,1):
  for a,z,t in product(Q,Q,Q):
   if a==b or z==t:continue
   L=f.v('fail',i,b,side,a,z,t)
   for u in Q:
    if u in (a,z):continue
    if side==-1:
     hits=[f.v('hit',(i-1)%7,u,b,a),f.v('hit',(i-2)%7,z,a,u),f.v('hit',(i-3)%7,t,u,z)]
    else:
     hits=[f.v('hit',(i+1)%7,b,u,a),f.v('hit',(i+2)%7,a,z,u),f.v('hit',(i+3)%7,u,t,z)]
    f.add(*hits,L)
 for a,c,z,t in product(Q,Q,Q,Q):
  if b in (a,c) or z==t:continue
  f.add(f.v('hit',i,a,c,b),-f.v('fail',i,b,-1,a,z,t),-f.v('fail',i,b,1,c,t,z))

def hitrow(f,i,obs,side,row):
 return [f.v('hit',i,x,obs,b) if side==-1 else f.v('hit',i,obs,x,b) for x,b in enumerate(row)]

def add_side(f,t,side):
 F=prep()[0];i=side%7;j=(2*side)%7
 ds=[project(b,m,side) for b,m in enumerate(t)];opts=side_options(t,side)
 if not opts:f.add();return
 selectors=[]
 for b in range(3):
  allowed={v[b] for v in opts};sel={k:f.v('side',side,b,k) for k,d in ds[b] if k in allowed};selectors.append(sel);f.add(*sel.values())
  for k,d in ds[b]:
   if k not in sel:continue
   v=sel[k]
   for x in hitrow(f,i,b,side,F[b][k]):f.add(-v,x)
   for a in range(5):
    if a==b:continue
    for p,row in enumerate(F[a]):
     if not(d[a]>>p&1):f.add(-v,*(-x for x in hitrow(f,j,a,side,row)))
 for a,b in combinations(range(3),2):
  good={(v[a],v[b]) for v in opts}
  for x,y in product(selectors[a],selectors[b]):
   if (x,y) not in good:f.add(-selectors[a][x],-selectors[b][y])

def add_edges(f,n=7,subgame=None):
 def h(i,a,c,b):return f.v('hit',i%n,a,c,b)
 for i,a,b in product(range(n),Q,Q):
  if a==b:continue
  if subgame is not None and not (i==0 and a in subgame or (i+1)%n==0 and b in subgame):continue
  L={x:h(i,x,b,a) for x in Q if x!=a};R={y:h(i+1,a,y,b) for y in Q if y!=b}
  allv=tuple(L.values())+tuple(R.values())
  for v in allv:f.add(*(u for u in allv if u!=v))
  for x,y in product(L,R):
   z=[u for k,u in L.items() if k!=x]+[v for k,v in R.items() if k!=y]
   if {a,x}=={b,y}:f.add(*z);continue
   for k,j,A,side in [(i-1,a,set(Q)-{a,x},-1),(i+2,b,set(Q)-{b,y},1)]:
    def lit(t,v):return h(k,t,j,v) if side==-1 else h(k,j,t,v)
    for t in Q:f.add(*z,*(lit(t,v) for v in A if v!=t))
    for U in [sorted(A),sorted(set(Q)-A)]:
     for t,u in combinations(U,2):
      for v in A-{t,u}:f.add(*z,-lit(t,v),-lit(u,v))
  for side,U,V,k,j in [(1,L,R,i+2,b),(-1,R,L,i-1,a)]:
   for X in combinations(V,2):
    z=list(U.values())+[v for y,v in V.items() if y not in X]
    for t in set(V)-set(X):
     vs=[h(k,j,u,t) if side==1 else h(k,u,j,t) for u in Q if u!=t]
     for m in range(4):f.add(*z,*(v for l,v in enumerate(vs) if l!=m))

def factor(t):
 f=rows_only()
 for b in range(3):add_factor(f,0,b)
 for b,m in enumerate(t):fix_mask(f,0,b,unmask(b,m))
 add_pair(f,7,[(0,b) for b in range(3)])
 add_side(f,t,-1);add_side(f,t,1)
 add_edges(f,subgame={0,1,2})
 return f

# These 85 cases use the stronger factor/side/edge encoding. All others use direct worlds.
FACTOR_CASES=tuple(map(int,'13,20,33,34,35,36,37,38,39,41,47,68,80,96,97,101,102,103,107,112,113,114,121,122,123,124,128,138,145,154,159,162,163,164,168,170,171,172,173,177,179,193,194,217,218,219,220,221,223,233,234,236,237,238,240,241,242,245,246,250,252,254,255,259,264,265,266,267,268,269,271,272,273,274,277,278,279,280,282,283,285,286,287,288,290'.split(',')))
assert len(FACTOR_CASES)==85
GRAPH_CASES=(35,39,41) # exact shared-side contradiction; no LRAT required

def formula(i,t):return factor(t) if i in FACTOR_CASES else direct(t)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,default=Path('c7_triple_budget97'));ap.add_argument('--certify',action='store_true');ap.add_argument('--checker',default='Check97.lean');ap.add_argument('--cadical',default='cadical');ap.add_argument('--lean',default='lean');ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=291);args=ap.parse_args();args.out.mkdir(parents=True,exist_ok=True)
 for i,(t,s) in enumerate(triples()):
  if not args.start<=i<args.stop:continue
  p=args.out/f't{i:03d}.cnf';f=formula(i,t);f.save(p);sha=hashlib.sha256(p.read_bytes()).hexdigest()
  if i in GRAPH_CASES:
   assert not side_options(t,-1) or not side_options(t,1)
   assert () in f.cs
   print(i,s,'graph',sha,len(f.cs),0,flush=True)
  elif args.certify:
   q=p.with_suffix('.lrat');r=subprocess.run([args.cadical,'-q','--lrat','--no-binary',str(p),str(q)],capture_output=True,text=True);assert r.returncode==20,r.stdout+r.stderr
   r=subprocess.run([args.lean,'--run',args.checker,str(p),str(q)],capture_output=True,text=True,check=True);m=re.search(r'LRAT accepted: (\d+) clauses; (\d+) proof actions',r.stdout);assert m,r.stdout+r.stderr
   print(i,s,'factor' if i in FACTOR_CASES else 'direct',sha,*m.groups(),flush=True);q.unlink()
  else:print(i,s,'factor' if i in FACTOR_CASES else 'direct',sha,len(f.cs),flush=True)

if __name__=='__main__':main()
