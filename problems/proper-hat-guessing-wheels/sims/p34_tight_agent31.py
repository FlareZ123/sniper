#!/usr/bin/env python3
"""Exact small-block separation and joint P3+P4 coverage encodings at q=8.
Uses alternating equality, P4 K4 weighted redundancy budget, and optional safe
palette/path lex-leaders. Solver-independent literal table verifier included.
"""
import argparse,itertools as I,json,pathlib,subprocess,sys
Q=range(8)
RAMSEY=[[(0,3),(0,5),(1,4),(1,6),(2,5),(2,6),(2,7),(3,6),(3,7),(4,7)],[(0,3),(0,5),(0,7),(1,4),(1,5),(1,6),(2,5),(2,6),(2,7),(3,6),(4,7)],[(i,j) for i in Q for j in Q if i<j and j-i in (1,4,7)]]
ALL=list(I.combinations(Q,2));K44=[(a,b) for a in range(4) for b in range(4,8)];K4=list(I.combinations(range(4),2))
class CNF:
 def __init__(self):self.n=0;self.cl=[];self.keys={}
 def var(self,k=None):
  if k is None:self.n+=1;return self.n
  if k not in self.keys:self.n+=1;self.keys[k]=self.n
  return self.keys[k]
 def add(self,*l):
  l=tuple(dict.fromkeys(l))
  if any(-v in l for v in l):return
  assert all(v and abs(v)<=self.n for v in l)
  self.cl.append(l)
 def one(self,v):self.add(*v);self.amo(v)
 def amo(self,v):
  for x,y in I.combinations(v,2):self.add(-x,-y)
 def exact(self,v,k):
  if not 0<=k<=len(v):self.add();return
  for s in I.combinations(v,k+1):self.add(*(-x for x in s))
  for s in I.combinations(v,len(v)-k+1):self.add(*s)
 def weighted_atmost(self,items,bound):
  # Forward-only capped totalizer: every true leaf of weight w certifies thresholds 1..w.
  cap=bound+1
  def rec(items):
   if len(items)==1:
    v,w=items[0];return [v]*min(cap,w)
   m=len(items)//2;a=rec(items[:m]);b=rec(items[m:]);o=[self.var() for _ in range(min(cap,len(a)+len(b)))]
   for i,x in enumerate(a,1):self.add(-x,o[i-1])
   for j,x in enumerate(b,1):self.add(-x,o[j-1])
   for i,x in enumerate(a,1):
    for j,y in enumerate(b,1):self.add(-x,-y,o[min(cap,i+j)-1])
   return o
  if items and sum(w for _,w in items)>bound:self.add(-rec(items)[bound])
 def write(self,p):
  # Preserve first occurrence, canonicalize clause order for deduplication.
  C=list(dict.fromkeys(tuple(sorted(c)) for c in self.cl));self.cl=C
  pathlib.Path(p).write_text(f'p cnf {self.n} {len(C)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in C));print('vars',self.n,'clauses',len(C),'lits',sum(map(len,C)),flush=True)
class Block:
 def __init__(self,C,n,H,seed=None):
  self.C=C;self.n=n;self.H=tuple(H);self.G={};self.views=[];self.legal={};self.seed=seed or {}
  for i,h in I.product(range(n),self.H):
   obs=[(b,) for b in Q if b!=h] if i in (0,n-1) else [(a,b) for a,b in I.product(Q,Q) if h not in (a,b)]
   for t in obs:
    v=(i,h,*t);self.views.append(v);opts=[x for x in Q if x!=h and x not in t];self.legal[v]=opts
    for x in opts:
     z=C.var(('g',n,*v,x));self.G[(*v,x)]=-z if self.seed.get(v)==x else z
    C.one([self.G[(*v,x)] for x in opts])
 def g(self,i,h,t,x):return self.G[(i,h,*t,x)]
 def hits(self,h,w):return [self.g(i,h,(w[1],) if i==0 else (w[-2],) if i==self.n-1 else (w[i-1],w[i+1]),w[i]) for i in range(self.n)]
 def separate(self,e,cond=None):
  h,k=e;D=[x for x in Q if x not in e];prefix=[] if cond is None else [-cond]
  if self.n==3:
   for a,b,c in I.product(D,repeat=3):
    if b in (a,c):continue
    self.C.add(*prefix,*self.hits(h,(a,b,c)),*self.hits(k,(a,b,c)))
  else:
   for b,c in I.permutations(D,2):
    z=self.C.var(('side',self.n,h,k,b,c))
    for a in D:
     if a!=b:self.C.add(*prefix,-z,*[v for u in e for v in (self.g(0,u,(b,),a),self.g(1,u,(a,c),b))])
     if a!=c:self.C.add(*prefix,z,*[v for u in e for v in (self.g(3,u,(c,),a),self.g(2,u,(b,a),c))])
 def alternating(self,alpha,chosen=None):
  for a,b in I.permutations(Q,2):
   w=tuple(a if i%2==0 else b for i in range(self.n));ms={}
   for h in self.H:
    if h in (a,b):continue
    hs=self.hits(h,w);self.C.amo(hs);m=self.C.var(('miss',self.n,h,a,b));ms[h]=m;self.C.add(m,*hs)
    for z in hs:self.C.add(-m,-z)
   self.C.exact(list(ms.values()),alpha)
   if chosen is not None:
    for h,k in I.combinations(ms,2):self.C.add(-ms[h],-ms[k],chosen[h,k])
 def redundancy(self):
  assert self.n==4 and set(self.H)==set(range(4));items=[];weighted=[]
  for i,h,a,c in I.product((1,2),self.H,Q,Q):
   if h in (a,c) or a==c:continue
   r=self.C.var(('redundant',i,h,a,c));outer,other=(a,c) if i==1 else (c,a);site=0 if i==1 else 3
   for b in Q:
    if b in (h,a,c):continue
    self.C.add(-self.g(i,h,(a,c),b),-self.g(site,h,(b,),outer),r)
   weight={(True,True):3,(False,True):6,(True,False):5,(False,False):8}[(outer<4,other<4)]
   items.append((r,1));weighted.append((r,weight))
  self.C.weighted_atmost(items,20);self.C.weighted_atmost(weighted,64)
 def symmetry(self,E,prefix_len):
  if prefix_len<=0:return
  E=set(E);H=set(self.H);aut=[]
  for p in I.permutations(Q):
   if {p[h] for h in H}!=H:continue
   if {tuple(sorted((p[h],p[k]))) for h,k in E}==E:aut.append(p)
  # Endpoint rows first, then diagonal and other interior views.
  views=sorted(self.views,key=lambda v:(0 if len(v)==3 else 1 if v[2]==v[3] else 2,v))[:prefix_len]
  seen=set();count=0
  for p in aut:
   inv=tuple(p.index(x) for x in Q)
   for rev in (False,True):
    pairs=[]
    for v in views:
     i,h,*obs=v;t=tuple(inv[x] for x in obs);u=(self.n-1-i if rev else i,inv[h],*(t[::-1] if rev else t));pairs.append((u,tuple(p[x] for x in self.legal[u])))
    sig=tuple(pairs)
    if sig in seen:continue
    seen.add(sig);prev=None;count+=1
    for v,(u,outs) in zip(views,pairs):
     if v==u and all(p[x]==x for x in self.legal[u]):continue
     for x,y in I.product(self.legal[v],self.legal[u]):
      if x>p[y]:self.C.add(*([] if prev is None else [-prev]),-self.G[(*v,x)],-self.G[(*u,y)])
     nxt=self.C.var()
     for y in self.legal[u]:
      x=p[y];assert x in self.legal[v]
      self.C.add(*([] if prev is None else [-prev]),-self.G[(*v,x)],-self.G[(*u,y)],nxt)
     prev=nxt
  print('automorphisms',len(aut),'lex prefixes',count,'length',len(views),flush=True)
 def table(self,pos):
  T={}
  for v in self.views:
   z=[x for x in self.legal[v] if self.G[(*v,x)] in pos];assert len(z)==1;T[v]=z[0]
  return T
 def verify(self,T,E):
  count=0
  for h,k in E:
   D=[x for x in Q if x not in (h,k)]
   for w in I.product(D,repeat=self.n):
    if any(w[i]==w[i+1] for i in range(self.n-1)):continue
    ok=False
    for u in (h,k):
     for i in range(self.n):
      t=(w[1],) if i==0 else (w[-2],) if i==self.n-1 else (w[i-1],w[i+1]);ok|=T[i,u,*t]==w[i]
    assert ok,(h,k,w);count+=1
  print('literal PASS',self.n,'sites',len(E),'edges',count,'words')
def alpha(E,H):
 E=set(E);return max(len(S) for r in range(len(H)+1) for S in I.combinations(H,r) if not any(e in E for e in I.combinations(S,2)))
def graph(mode):
 if mode.startswith('ramsey'):return 3,list(Q),RAMSEY[int(mode[-1])]
 if mode.startswith('complement'):return 4,list(Q),[e for e in ALL if e not in RAMSEY[int(mode[-1])]]
 if mode=='K44':return 3,list(Q),K44
 if mode=='K4':return 4,list(range(4)),K4
 if mode=='K4bridge':return 4,list(Q),K4+list(I.combinations(range(4,8),2))+[(0,4)]
 raise ValueError(mode)
def build(mode,lex,cuts):
 C=CNF();blocks=[];chosen=None
 if mode=='joint':
  P=Block(C,3,Q);R=Block(C,4,Q);blocks=[(P,None),(R,None)];chosen={e:C.var(('choose',*e)) for e in ALL}
  for a,b,c in I.combinations(Q,3):C.add(-chosen[a,b],-chosen[a,c],-chosen[b,c])
  for e,z in chosen.items():P.separate(e,z);R.separate(e,-z)
  R.alternating(2,chosen);C.add(chosen[0,1]) # P3 graph must be nonempty; palette relabeling.
 else:
  n,H,E=graph(mode);P=Block(C,n,H);blocks=[(P,E)];a=alpha(E,H);print('graph',mode,'edges',len(E),'alpha',a,flush=True)
  for e in E:P.separate(e)
  if len(H)*(8-2-n)==8*a:P.alternating(a)
  if mode=='K4' and cuts:P.redundancy()
  if mode=='K4bridge' and cuts:
   # Both four-hub cliques are individually on the alternating equality boundary.
   # The global equality already holds (alpha=2); force each clique to have one miss.
   for a,b in I.permutations(Q,2):
    for H0 in (range(4),range(4,8)):
     C.exact([C.keys['miss',4,h,a,b] for h in H0 if h not in (a,b)],1)
  P.symmetry(E,lex)
 return C,blocks,chosen
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('mode');p.add_argument('prefix');p.add_argument('--lex',type=int,default=0);p.add_argument('--cuts',type=int,default=1);p.add_argument('--model');a=p.parse_args();C,blocks,chosen=build(a.mode,a.lex,a.cuts)
 if not a.model:C.write(a.prefix+'.cnf')
 else:
  pos={int(x) for l in pathlib.Path(a.model).read_text().splitlines() if l.startswith('v ') for x in l.split()[1:]};assert all(any(v in pos for v in c) for c in C.cl)
  out=[]
  for P,E in blocks:
   if E is None:E=[e for e,z in chosen.items() if ((z in pos)==(P.n==3))]
   T=P.table(pos);P.verify(T,E);out.append({'n':P.n,'edges':E,'table':[[*v,x] for v,x in T.items()]})
  pathlib.Path(a.prefix+'.json').write_text(json.dumps(out))
