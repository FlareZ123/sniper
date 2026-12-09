#!/usr/bin/env python3
"""C7 balanced-edge classification and 4+4+5 budget certificates."""
from c7_shared_sides_agent97 import Q,RECT,FIVE,mask25,unmask,project,prep,bits,graph,E
from c7_triple_budget_agent97 import rows_only,lits,fix_mask,add_pair,add_factor,hitrow,add_edges
from itertools import product,permutations,combinations
from functools import lru_cache
from pathlib import Path
from collections import Counter
import argparse,subprocess,re,hashlib

def good(m):
 k=m.bit_count();return k>=6 or k==5 and m in FIVE or k==4 and m in RECT

def neg(x):return not x if isinstance(x,bool) else -x

def at_least(f,x,k,tag):
 if k<=0:return True
 if k>len(x):return False
 D={(0,0):True}
 for j,l in enumerate(x,1):
  D[j,0]=True
  for r in range(1,min(k,j)+1):
   a=D.get((j-1,r),False);b=D.get((j-1,r-1),False);t=f.v('atleast',tag,j,r);D[j,r]=t
   f.add(neg(a),t);f.add(neg(l),neg(b),t);f.add(-t,a,l);f.add(-t,a,b)
 return D[len(x),k]

@lru_cache(None)
def bdd(kind,order=tuple(range(16))):
 def ok(m):
  if kind=='good':return good(m)
  if kind=='four':return m in RECT
  if kind=='five':return m in FIVE
  if kind=='fourfive':return m in RECT or m in FIVE
  if kind=='fiveplus':return m.bit_count()>=6 or m in FIVE
  if kind=='six':return m.bit_count()==6
  if kind=='five-six':return m in FIVE or m.bit_count()==6
  if kind=='up7':return good(m) and m.bit_count()<=7
  if kind=='up6':return good(m) and m.bit_count()<=6
  raise ValueError(kind)
 layer=[int(ok(sum(1<<p for j,p in enumerate(order) if m>>j&1))) for m in range(65536)]
 nodes={};desc={};k=2
 for j in reversed(range(16)):
  half=1<<j;nxt=[]
  for lo,hi in zip(layer[:half],layer[half:]):
   if lo==hi:nxt.append(lo);continue
   tag=(order[j],lo,hi)
   if tag not in nodes:nodes[tag]=k;desc[k]=tag;k+=1
   nxt.append(nodes[tag])
  layer=nxt
 return layer[0],desc

def add_bdd(f,i,b,kind,order=tuple(range(16))):
 root,D=bdd(kind,order);x=lits(f,i,b)
 def v(k):return bool(k) if k<2 else f.v('bdd',i,b,kind,k)
 for k,(j,lo,hi) in D.items():
  t=v(k);a=v(lo);c=v(hi);h=x[j]
  f.add(-t,h,a);f.add(t,h,neg(a));f.add(-t,-h,c);f.add(t,-h,neg(c))
 f.add(v(root))

def add_rect(f,n,centers):
 num=0
 for i,b in centers:
  p=[c for c in Q if c!=b];x=lits(f,i,b)
  for m in sorted(RECT):
   v=f.v('rect',i,b,m)
   outside=[x[j] for j in range(16) if not m>>j&1]
   f.add(v,*outside)
   for l in outside:f.add(-v,-l)
   rows={p[j//4] for j in range(16) if m>>j&1};cols={p[j%4] for j in range(16) if m>>j&1}
   for side,om in [(-1,set(p)-rows),(1,set(p)-cols)]:
    for a in om:
     vs=[f.v('hit',(i+side)%n,u,b,a) if side==-1 else f.v('hit',(i+side)%n,b,u,a) for u in Q if u!=a]
     for k in range(4):f.add(-v,*(l for j,l in enumerate(vs) if j!=k));num+=1
 return num

@lru_cache(None)
def patterns(A):
 D=tuple(x for x in Q if A>>x&1);C=tuple(x for x in Q if not A>>x&1);out=[]
 for b in D:
  for c,e in permutations(C):
   for d,f in permutations(x for x in D if x!=b):
    p=[0]*5;p[c]=1<<e;p[e]=(1<<b)|(1<<f);p[b]=(1<<c)|(1<<d)
    opts=[]
    for X,Y in product(((1<<e)|(1<<b)|(1<<f),(1<<c)|(1<<b),(1<<c)|(1<<e)),((1<<c)|(1<<b)|(1<<d),(1<<e)|(1<<b),(1<<c)|(1<<e))):
     q=p[:];q[d]=X;q[f]=Y;opts.append(tuple(q))
    out.append(((c,e,b,d,f),tuple(opts)))
 assert len(out)==12
 return tuple(out)

def demand(P,S):
 D={}
 for z in Q:
  for u,v in product(Q,Q):
   if P[z]>>u&1 and S[z]>>v&1:
    if (u,v) in D and D[u,v]!=z:return None
    D[u,v]=z
 return D

@lru_cache(None)
def compatible(A,B):
 out=[]
 for i,(p,L) in enumerate(patterns(A)):
  for j,(q,R) in enumerate(patterns(B)):
   ds=[]
   for k,P in enumerate(L):
    for l,S in enumerate(R):
     D=demand(P,S)
     assert (D is not None)==(not graph(P)&graph(S))
     if D is not None:ds.append((k,l,D))
   if ds:out.append((i,j,tuple(ds)))
 return tuple(out)

CELLS=list(product(Q,Q))
idx={b:{(a,c):4*i+j for i,a in enumerate(x for x in Q if x!=b) for j,c in enumerate(x for x in Q if x!=b)} for b in Q}
M={(5*a+c,b):1<<idx[b][a,c] for a,c in CELLS for b in Q if b not in (a,c)}

def completions(D):
 g=[-1]*25;ms=[0]*5
 for (a,c),b in D.items():
  g[5*a+c]=b;ms[b]|=M[5*a+c,b]
 if any(m.bit_count()>7 for m in ms):return
 free=[i for i in range(25) if g[i]<0]
 opts=[[b for b in Q if b not in (i//5,i%5)] for i in free]
 for V in product(*opts):
  mm=ms[:]
  for i,b in zip(free,V):mm[b]|=M[i,b]
  if not all(good(m) for m in mm):continue
  ct=tuple(sorted(m.bit_count() for m in mm))
  if ct.count(4)>2:continue
  gg=g[:]
  for i,b in zip(free,V):gg[i]=b
  yield tuple(gg),ct

def add_no_balanced(f):
 for i,a,b in product(range(7),Q,Q):
  if a==b:continue
  L=[f.v('hit',i,x,b,a) for x in Q if x!=a];R=[f.v('hit',(i+1)%7,a,y,b) for y in Q if y!=b]
  for x,y in product(range(4),repeat=2):f.add(*(v for j,v in enumerate(L) if j!=x),*(v for j,v in enumerate(R) if j!=y))

def add_budget(f,budget):
 for i in range(7):
  vs=[]
  for b in Q:
   x=lits(f,i,b);v=at_least(f,x,5,('min5',i,b));vs.append(v)
   f.add(neg(at_least(f,x,7 if budget>=14 else 8,('max',i,b))))
  for U in combinations(vs,2 if budget>=14 else 3):f.add(*U)

def add_balanced(f,case,budget=13,filter_masks=True):
 x,y=[(1,2),(2,2),(2,3)][case];a,b=0,1
 def h(i,p,q,c):return f.v('hit',i%7,p,q,c)
 for u in Q:
  if u!=a:f.add(h(0,u,b,a) if u==x else -h(0,u,b,a))
 for v in Q:
  if v!=b:f.add(h(1,a,v,b) if v==y else -h(1,a,v,b))
 A=31^((1<<a)|(1<<x));B=31^((1<<b)|(1<<y));S=[];n=0
 for i,j,ds in compatible(A,B):
  for k,l,D in ds:
   if filter_masks:
    if not any((ct.count(4)<=1 if budget>=14 else True) for g,ct in completions(D)):continue
   v=f.v('template',i,j,k,l);S.append(v);n+=1
   for (u,w),z in sorted(D.items()):f.add(-v,h(4,w,u,z))
   for side,old,p,rel in [(-1,A,patterns(A)[i][0],patterns(A)[i][1][k]),(1,B,patterns(B)[j][0],patterns(B)[j][1][l])]:
    c,e,d,_,_=p
    for t in (c,e,d):
     for z in Q:
      if z==t or rel[t]>>z&1:continue
      for u in Q:
       if not old>>u&1 or u==z:continue
       if side==-1:f.add(-v,h(6,z,a,u),h(5,t,u,z))
       else:f.add(-v,h(2,b,z,u),h(3,u,t,z))
 f.add(*S);print('balanced case',case,'templates',n,flush=True)

def full_base(budget=13):
 f=rows_only();centers=list(product(range(7),Q))
 for w in product(Q,repeat=7):
  if all(w[i]!=w[(i+1)%7] for i in range(7)):f.add(*(f.v('hit',i,w[i-1],w[(i+1)%7],w[i]) for i in range(7)))
 for i,b in centers:add_bdd(f,i,b,'up6' if budget>=14 else 'up7')
 add_budget(f,budget);add_edges(f);add_pair(f,7,centers);add_rect(f,7,centers)
 return f

def balanced(case):
 f=full_base(13);add_balanced(f,case,13);return f

@lru_cache(None)
def badpairs():
 K=prep()[3];out=[]
 for g in range(1024):
  for h in range(1024):
   if K[g]>>h&1:continue
   if any(not(K[g^(1<<e)]>>h&1) for e in bits(g)):continue
   if any(not(K[g]>>(h^(1<<e))&1) for e in bits(h)):continue
   out.append((g,h))
 assert len(out)==840
 return tuple(out)

def add_graph(f,centers,fixed_masks=None):
 bad=badpairs()
 for i,b in centers:
  for side,a in product((-1,1),Q):
   if a==b:continue
   for e,(z,t) in enumerate(E):
    g=f.v('overlap',i,b,side,a,e)
    for u in Q:
     if u in (a,z,t):continue
     if side==-1:
      hs=[f.v('hit',(i-1)%7,u,b,a),f.v('hit',(i-2)%7,z,a,u),f.v('hit',(i-2)%7,t,a,u)]
     else:
      hs=[f.v('hit',(i+1)%7,b,u,a),f.v('hit',(i+2)%7,a,z,u),f.v('hit',(i+2)%7,a,t,u)]
     f.add(*hs,g)
  for a,c in product(Q,Q):
   if b in (a,c):continue
   hs=[f.v('hit',i,a,c,b)]
   if fixed_masks is not None and (i,b) in fixed_masks:
    if fixed_masks[i,b]>>(5*a+c)&1:continue
    hs=[]
   for g,h in bad:
    f.add(*hs,*(-f.v('overlap',i,b,-1,a,e) for e in bits(g)),*(-f.v('overlap',i,b,1,c,e) for e in bits(h)))

@lru_cache(None)
def pairs():
 P=[tuple(mask25(b,m) for m in RECT) for b in range(2)]
 ts={t for t in product(*P) if not t[0]&t[1]};assert len(ts)==720
 perms=[p+(2,)+q for p in permutations(range(2)) for q in permutations((3,4))]
 def transform(t,p,tr):
  out=[0]*2
  for b,m in enumerate(t):out[p[b]]=sum(1<<(5*p[j]+p[i] if tr else 5*p[i]+p[j]) for i,j in product(Q,Q) if m>>(5*i+j)&1)
  return tuple(out)
 left=set(ts);O=[]
 while left:
  t=min(left);o={transform(t,p,tr) for p in perms for tr in (0,1)};assert o<=ts;O.append((t,len(o)));left-=o
 assert len(O)==100 and sum(s for t,s in O)==720
 return tuple(O)

def add_side_pair(f,t,side):
 F=prep()[0];i=side%7;j=(2*side)%7
 ds=[project(b,m,side) for b,m in enumerate(t)]
 opts=[(k,l) for (k,A),(l,B) in product(*ds) if all(a&b for a,b in zip(A,B))]
 if not opts:f.add();return
 selectors=[]
 for b in range(2):
  allow={v[b] for v in opts};sel={k:f.v('side',side,b,k) for k,d in ds[b] if k in allow};selectors.append(sel);f.add(*sel.values())
  for k,d in ds[b]:
   if k not in sel:continue
   v=sel[k]
   for x in hitrow(f,i,b,side,F[b][k]):f.add(-v,x)
   for a in range(5):
    if a==b:continue
    for p,row in enumerate(F[a]):
     if not(d[a]>>p&1):f.add(-v,*(-x for x in hitrow(f,j,a,side,row)))
 good=set(opts)
 for x,y in product(*selectors):
  if (x,y) not in good:f.add(-selectors[0][x],-selectors[1][y])

def formula5(t):
 f=rows_only()
 for b in range(3):add_factor(f,0,b)
 for b,m in enumerate(t):fix_mask(f,0,b,unmask(b,m))
 add_bdd(f,0,2,'five')
 add_pair(f,7,[(0,b) for b in range(3)])
 add_side_pair(f,t,-1);add_side_pair(f,t,1)
 add_edges(f,subgame={0,1,2})
 add_graph(f,[(0,b) for b in range(3)],{(0,b):m for b,m in enumerate(t)})
 return f

def main():
 ap=argparse.ArgumentParser();ap.add_argument('mode',choices=['balanced','pairfive']);ap.add_argument('--out',type=Path,default=Path('c7_critical97'));ap.add_argument('--certify',action='store_true');ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=100);ap.add_argument('--cadical',default='cadical');ap.add_argument('--lean',default='lean');ap.add_argument('--checker',default='Check97.lean');a=ap.parse_args();a.out.mkdir(parents=True,exist_ok=True)
 cases=range(3) if a.mode=='balanced' else range(100)
 for i in cases:
  if not a.start<=i<a.stop:continue
  f=balanced(i) if a.mode=='balanced' else formula5(pairs()[i][0])
  p=a.out/('%s%03d.cnf'%(a.mode,i));f.save(p);sha=hashlib.sha256(p.read_bytes()).hexdigest()
  if a.certify:
   q=p.with_suffix('.lrat');r=subprocess.run([a.cadical,'-q','--lrat','--no-binary',str(p),str(q)],capture_output=True,text=True);assert r.returncode==20,r.stdout+r.stderr
   r=subprocess.run([a.lean,'--run',a.checker,str(p),str(q)],capture_output=True,text=True,check=True)
   m=re.search(r'LRAT accepted: (\d+) clauses; (\d+) proof actions',r.stdout);assert m,r.stdout+r.stderr
   print(i,sha,*m.groups(),flush=True);q.unlink()
  else:print(i,sha,len(f.cs),flush=True)

if __name__=='__main__':main()
