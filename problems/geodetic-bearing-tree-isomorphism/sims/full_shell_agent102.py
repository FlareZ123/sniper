#!/usr/bin/env python3
"""All-order affine chamber model of rank-two, two-leaf odd cacti.
No bound on lengths; finite antipode order types are coverage-checked in QF_LIA.
"""
from dataclasses import dataclass
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement
from functools import cached_property, lru_cache
import ctypes as C, ctypes.util, random, re, sys, time, json, os

lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
P=C.c_void_p
for n,ret,args in [
 ('Z3_mk_config',P,[]),('Z3_del_config',None,[P]),('Z3_set_param_value',None,[P,C.c_char_p,C.c_char_p]),
 ('Z3_mk_context',P,[P]),('Z3_del_context',None,[P]),
 ('Z3_mk_solver',P,[P]),('Z3_solver_inc_ref',None,[P,P]),('Z3_solver_dec_ref',None,[P,P]),
 ('Z3_solver_from_string',None,[P,P,C.c_char_p]),('Z3_solver_check',C.c_int,[P,P]),
 ('Z3_solver_get_model',P,[P,P]),('Z3_model_to_string',C.c_char_p,[P,P]),
 ('Z3_solver_get_reason_unknown',C.c_char_p,[P,P]),
 ('Z3_get_full_version',C.c_char_p,[])]:
 f=getattr(lib,n);f.restype=ret;f.argtypes=args

def solve(q,timeout=10000):
 c=lib.Z3_mk_config();lib.Z3_set_param_value(c,b'timeout',str(timeout).encode());ctx=lib.Z3_mk_context(c);lib.Z3_del_config(c)
 s=lib.Z3_mk_solver(ctx);lib.Z3_solver_inc_ref(ctx,s)
 try:
  lib.Z3_solver_from_string(ctx,s,q.encode());r=lib.Z3_solver_check(ctx,s)
  if r==-1:return 'unsat',{}
  if r==0:return 'unknown',lib.Z3_solver_get_reason_unknown(ctx,s).decode()
  m=lib.Z3_solver_get_model(ctx,s);t=lib.Z3_model_to_string(ctx,m).decode()
  # Names are simple alphanumeric variables; Z3 prints either -1 or (- 1).
  out={a:int(b) if b[0]!='(' else -int(re.search(r'\d+',b).group()) for a,b in re.findall(r'([A-Za-z][A-Za-z0-9_]*)\s*->\s*(-?\d+|\(-\s+\d+\))',t)}
  return 'sat',out
 finally:lib.Z3_solver_dec_ref(ctx,s);lib.Z3_del_context(ctx)

@dataclass(frozen=True,order=True)
class L:
 terms:tuple=()
 c:int=0
 def __add__(self,o):
  o=lin(o);d=defaultdict(int,self.terms)
  for k,v in o.terms:d[k]+=v
  return L(tuple(sorted((k,v) for k,v in d.items() if v)),self.c+o.c)
 __radd__=__add__
 def __neg__(self):return self*(-1)
 def __sub__(self,o):return self+-lin(o)
 def __rsub__(self,o):return lin(o)+-self
 def __mul__(self,n):
  assert isinstance(n,int);return L(tuple((k,v*n) for k,v in self.terms if v*n),self.c*n)
 __rmul__=__mul__
 @cached_property
 def smt(self):
  t=[k if v==1 else f'(* {v} {k})' for k,v in self.terms]
  if self.c or not t:t.append(str(self.c))
  return t[0] if len(t)==1 else '(+ '+' '.join(t)+')'
 def val(self,d):return self.c+sum(d[k]*v for k,v in self.terms)
 def split(self):return L(tuple((k,v) for k,v in self.terms if k!='z'),self.c),dict(self.terms).get('z',0)

def lin(x):return x if isinstance(x,L) else L((),x)
def var(s):return L(((s,1),),0)
Z=var('z')
def pred(op,a,b):return f'({op} {lin(a).smt} {lin(b).smt})'
def eq(a,b):return pred('=',a,b)
def ge(a,b):return pred('>=',a,b)
def le(a,b):return pred('<=',a,b)
def lt(a,b):return pred('<',a,b)
def neq(a,b):return f'(not {eq(a,b)})'
def AND(xs):
 xs=list(xs);return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def OR(xs):
 xs=list(xs);return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def NOT(x):return f'(not {x})'
def ite(x,a,b):return f'(ite {x} {a} {b})'
def decl(vars):return '\n'.join(f'(declare-const {v.smt} Int)' for v in vars)+'\n'
def asserts(cs):return '\n'.join('(assert '+c+')' for c in cs)+'\n'

# A complete finite set of weak order types of marks and antipodal endpoints.
# Types are proposed by small representatives, then COVERAGE is decided over
# arbitrary positive integer radii by QF_LIA, independently of any order limit.
def pattern(h,ss):
 p=2*h+1; f={'0':0,'p':p}
 for i,s in enumerate((0,*ss)):
  f[f'm{i}']=s; f[f'a{i}']=(s+h)%p; f[f'b{i}']=(s+h+1)%p
 return tuple(tuple(sorted(k for k,v in f.items() if v==n)) for n in sorted(set(f.values())))

@dataclass(frozen=True)
class Cell:
 h:int
 sites:tuple
 pat:tuple
 def build(self,H,ss):
  p=2*H+1; f={'0':lin(0),'p':p};m=lin(0),*ss
  for i,s in enumerate(m):
   f[f'm{i}']=s
   for c,t in [('a',0),('b',1)]:
    raw=s+H+t; wrap=(0,*self.sites)[i]+self.h+t>=2*self.h+1
    f[f'{c}{i}']=raw-p if wrap else raw
  cs=[]
  for k,v in f.items():
   if k!='p':cs.extend([ge(v,0),lt(v,p)])
  groups=[]
  for g in self.pat:
   v=f[g[0]];groups.append((g,v))
   cs.extend(eq(v,f[k]) for k in g[1:])
  cs.extend(lt(a[1],b[1]) for a,b in zip(groups,groups[1:]))
  return f,groups,cs
 def e(self):
  p=2*self.h+1
  return sum(min(s,p-s)==self.h for s in self.sites)
 def deg(self,i):
  p=2*self.h+1;m=(0,*self.sites);s=m[i]
  return sum(min((s-t)%p,(t-s)%p)==self.h for t in m)

CELLS={}
for count in (0,1,2):
 d={}
 for h in range(1,11):
  for ss in combinations(range(1,2*h+1),count):
   if count==1 and ss[0]>h:continue
   if count==2 and sum(ss)>2*h+1:continue
   pat=pattern(h,ss);d.setdefault(pat,Cell(h,ss,pat))
 CELLS[count]=list(d.values())

def domain(h,ss):
 cs=[ge(h,1)]
 cs.extend(ge(s,1) for s in ss);cs.extend(le(s,2*h) for s in ss)
 cs.extend(lt(a,b) for a,b in zip(ss,ss[1:]))
 if len(ss)==1:cs.append(le(ss[0],h))
 if len(ss)==2:cs.append(le(sum(ss),2*h+1))
 return cs

def coverage():
 for m in (0,1,2):
  h=var('h');ss=tuple(var('u'+str(i)) for i in range(m));dom=domain(h,ss)
  cells=[AND(c.build(h,ss)[2]) for c in CELLS[m]]
  st,d=solve(decl((h,*ss))+asserts(dom+[NOT(OR(cells))]),60000)
  print('coverage',m,len(cells),st,d,flush=True);assert st=='unsat'
  # Cell predicates also pairwise disjoint under the base domain.
  for i,j in combinations(range(len(cells)),2):
   st,d=solve(decl((h,*ss))+asserts(dom+[cells[i],cells[j]]));assert st=='unsat',(m,i,j,st,d)
  print('disjoint',m,'PASS',flush=True)

@dataclass
class Site:
 loc:int
 pos:L
 rad:L
 gate:int

@dataclass
class Run:
 length:L
 entries:tuple
 mult:int=1
 def row(self,z):return tuple(B+v*z for B,v in self.entries)
 @cached_property
 def sum(self):return sum(B for B,v in self.entries),sum(v for B,v in self.entries)

# Templates: Y (one site on cycle), P (one cycle, one connector),
# C (one on each), D (both on one cycle). Connector-only excluded by D>4.
# One-cycle marked orientation intrinsic; C orders cell indices then lex
# (radius,position,length); D chooses reflected orientation by site sum,
# ties by path lengths. These select one canonical descriptor per isomorphism type.
SPECS=[('W',0,0),('B',0,0)]
for i in range(len(CELLS[1])):SPECS.extend([('Y',i,0),('P',i,0)])
SPECS.extend(('C',i,j) for i in range(len(CELLS[1])) for j in range(i,len(CELLS[1])))
SPECS.extend(('D',i,0) for i in range(len(CELLS[2])))

def name(spec):return ''.join(map(str,spec))

class Model:
 def __init__(self,spec,prefix,scope=None):
  self.spec=spec;self.name=name(spec);self.prefix=prefix;self.vars={};self.cs=[];self.runs=[];self.sites=[]
  t,i,j=spec
  if scope is None:scope=os.getenv('SHELL_SCOPE','all')
  def V(n,lo=1):
   v=var(prefix+n);self.vars[n]=v;self.cs.append(ge(v,lo));return v
  h,k,d,a,b=V('h'),V('k'),V('d'),V('a'),V('b');self.h,self.k,self.d,self.a,self.b=h,k,d,a,b
  self.s=V('s') if t in ('Y','W') else None
  self.u=V('u');self.v=V('v') if t in ('P','C','D','B') else None
  c0=CELLS[2 if t=='D' else 0 if t in ('W','B') else 1][i];c1=CELLS[1 if t=='C' else 0][j]
  self.cells=(c0,c1);self.markpos=((self.u,self.v) if t=='D' else () if t in ('W','B') else (self.u,), (self.v,) if t=='C' else ())
  for loc,H,ss,c in zip((0,1),(h,k),self.markpos,self.cells):
   self.cs.extend(domain(H,ss));f,g,cs=c.build(H,ss);self.cs.extend(cs)
  self.e=[c0.e(),c1.e()]
  for loc,H,ss,c in zip((0,1),(h,k),self.markpos,self.cells):
   for si,pos in enumerate(ss,1):
    rad=self.metric(c,H,lin(0),pos,0,c.sites[si-1]);self.sites.append(Site(loc,pos,rad,c.deg(si)))
  if t=='P':self.cs.append(lt(self.v,d));self.sites.append(Site(2,self.v,self.v,0))
  if t in ('W','B'):
   self.cs.extend([le(h,k),lt(self.u,d)]);self.sites.append(Site(2,self.u,self.u,0))
   if t=='W':self.cs.append(OR([lt(h,k),le(2*self.u,d)]))
   else:
    self.cs.extend([lt(self.u,self.v),lt(self.v,d),OR([lt(h,k),lt(self.u+self.v,d),AND([eq(self.u+self.v,d),le(a,b)])])]);self.sites.append(Site(2,self.v,self.v,0))
  if t in ('Y','W'):self.cs.append(le(a,b))
  if t=='D':self.cs.append(OR([lt(self.u+self.v,2*h+1),le(a,b)]))
  if t=='C' and i==j:self.cs.append(OR([lt(h,k),AND([eq(h,k),lt(self.u,self.v)]),AND([eq(h,k),eq(self.u,self.v),le(a,b)])]))
  self.n=2*h+2*k+d+1+a+b+(self.s if self.s is not None else 0)
  if scope in ('nonblock','residual'):self.cs.append(OR([ge(h,2),ge(k,2)]))
  self.make_runs()
  if scope=='residual':self.cs.extend([ge(self.n,48),eq(self.size(3),0),ge(self.size(6),1),ge(sum((6-j)*self.size(j) for j in (3,4,5)),5)])
 def metric(self,c,H,x,y,x0,y0):
  # Representative selects the affine branch. Marks and their two antipodes
  # are breakpoints, so this choice is constant throughout that open interval
  # or singleton, except at the empty antipode-to-antipode interval.
  p=2*H+1;d=x-y;dd=x0-y0;p0=2*c.h+1
  if dd<0:d=-d;dd=-dd
  return d if 2*dd<=p0 else p-d
 def add(self,length,entries,mult=1):
  length=lin(length)
  if not length.terms and length.c==0:return
  r=Run(length,tuple(lin(x).split() for x in entries),mult)
  assert 3<=len(r.entries)<=6,(self.name,r)
  self.runs.append(r)
 def cdist(self,rLoc,rRad,site,own):
  if rLoc==site.loc:return own
  if rLoc==0:return rRad+(self.d+site.rad if site.loc==1 else site.rad)
  if rLoc==1:return rRad+(self.d+site.rad if site.loc==0 else self.d-site.rad)
  return rRad+site.rad if site.loc==0 else self.d-rRad+site.rad
 def fake(self,loc,r,c):
  h,k,d=self.h,self.k,self.d;e,f=self.e
  if loc==0:return [h]*(2-c)+[k+d+r]*(2-f)
  if loc==1:return [h+d+r]*(2-e)+[k]*(2-c)
  return [h+r]*(2-e)+[k+d-r]*(2-f)
 def root(self,length,loc,r,own,c,mult=1):
  ds=[self.cdist(loc,r,t,own.get(i)) for i,t in enumerate(self.sites)]
  assert all(x is not None for x in ds),(self.name,loc)
  tr=[ds[0]+self.s+self.a,ds[0]+self.s+self.b] if self.s is not None else [ds[0]+self.a,ds[1]+self.b]
  self.add(length,tr+self.fake(loc,r,c),mult)
 def cycle(self,loc,H,cell,ss):
  f,groups,cs=cell.build(H,ss)
  nums={'0':0,'p':2*cell.h+1}
  for i,s in enumerate((0,*cell.sites)):
   nums[f'm{i}']=s;nums[f'a{i}']=(s+cell.h)%nums['p'];nums[f'b{i}']=(s+cell.h+1)%nums['p']
  inds=[i for i,t in enumerate(self.sites) if t.loc==loc]
  for (g,x),(ng,y) in zip(groups,groups[1:]):
   x0,y0=nums[g[0]],nums[ng[0]]
   if not any(w.startswith('m') for w in g):
    r=self.metric(cell,H,x,lin(0),x0,0)
    own={i:self.metric(cell,H,x,self.sites[i].pos,x0,cell.sites[j]) for j,i in enumerate(inds)}
    c=sum(w[0] in ('a','b') for w in g);self.root(1,loc,r,own,c)
   z=x+1+Z;mid=(x0+y0)/2
   r=self.metric(cell,H,z,lin(0),mid,0)
   own={i:self.metric(cell,H,z,self.sites[i].pos,mid,cell.sites[j]) for j,i in enumerate(inds)}
   self.root(y-x-1,loc,r,own,0)
 def make_runs(self):
  for loc,H,cell,ss in zip((0,1),(self.h,self.k),self.cells,self.markpos):self.cycle(loc,H,cell,ss)
  a,b,d,s=self.a,self.b,self.d,self.s;t,i,j=self.spec
  if t=='P':
   u=self.v;self.root(u-1,2,1+Z,{1:u-1-Z},0);self.root(d-u-1,2,u+1+Z,{1:1+Z},0)
  elif t=='W':
   u=self.u;self.root(u-1,2,1+Z,{0:u-1-Z},0);self.root(d-u-1,2,u+1+Z,{0:1+Z},0)
  elif t=='B':
   u,v=self.u,self.v;self.root(u-1,2,1+Z,{0:u-1-Z,1:v-1-Z},0);self.root(v-u-1,2,u+1+Z,{0:1+Z,1:v-u-1-Z},0);self.root(d-v-1,2,v+1+Z,{0:v-u+1+Z,1:1+Z},0)
  else:self.root(d-1,2,1+Z,{},0)
  if t in ('Y','W'):
   site=self.sites[0];F=self.fake(site.loc,site.rad,site.gate)
   self.add(s-1,[s-1-Z+a,s-1-Z+b]+[v+1+Z for v in F])
   self.add(a-1,[a-1-Z,b+1+Z]+[v+s+1+Z for v in F])
   self.add(b-1,[a+1+Z,b-1-Z]+[v+s+1+Z for v in F])
  else:
   S,T=self.sites
   if t=='D':
    cell=self.cells[0];D=self.metric(cell,self.h,S.pos,T.pos,*cell.sites)
   elif t=='C':D=S.rad+d+T.rad
   elif t=='B':D=T.rad-S.rad
   else:D=S.rad+T.rad
   for site,l,other in [(S,a,b),(T,b,a)]:
    F=self.fake(site.loc,site.rad,site.gate)
    self.add(l-1,[l-1-Z,D+other+1+Z]+[v+1+Z for v in F])
 def size(self,k):return sum((r.length*r.mult for r in self.runs if len(r.entries)==k),lin(0))
 def rows(self,vals):
  d={self.prefix+k:v for k,v in vals.items()};rows=[]
  for r in self.runs:
   N=r.length.val(d);assert N>=0,(self.name,r,N,d)
   for z in range(N):rows.extend([tuple(sorted(B.val(d)+v*z for B,v in r.entries))]*r.mult)
  return tuple(sorted(rows))
 def actual(self,vals):
  from collections import deque
  dct={self.prefix+k:v for k,v in vals.items()};v=lambda x:lin(x).val(dct)
  h,k,d,a,b=map(v,(self.h,self.k,self.d,self.a,self.b));p,q=2*h+1,2*k+1;m=p+q+d-1
  adj=[[] for _ in range(m)]
  def edge(i,j):adj[i].append(j);adj[j].append(i)
  for i in range(p):edge(i,(i+1)%p)
  for i in range(q):edge(p+i,p+(i+1)%q)
  c=0
  for i in range(1,d):t=p+q+i-1;edge(c,t);c=t
  edge(c,p)
  def path(i,l):
   for _ in range(l):j=len(adj);adj.append([]);edge(i,j);i=j
   return i
  sites=[v(t.pos)+(0 if t.loc==0 else p if t.loc==1 else p+q-1) for t in self.sites]
  if self.s is not None:
   f=path(sites[0],v(self.s));path(f,a);path(f,b)
  else:path(sites[0],a);path(sites[1],b)
  rows=[]
  for r in range(len(adj)):
   if len(adj[r])!=2:continue
   dd=[-1]*len(adj);dd[r]=0;Q=deque([r]);ch=[0]*len(adj)
   while Q:
    i=Q.popleft()
    for j in adj[i]:
     if dd[j]<0:dd[j]=dd[i]+1;Q.append(j)
   for i in range(len(adj)):
    if i==r:continue
    P=[j for j in adj[i] if dd[j]+1==dd[i]];assert len(P)==1;ch[P[0]]+=1
   rows.append(tuple(sorted(dd[i] for i in range(len(adj)) if i!=r and not ch[i])))
  return tuple(sorted(rows))

# Fixed representative tables used only to generate candidate order cells;
# regression samples from all integer radii 1..20, not restricted to those reps.
def regression(N=5000):
 rng=random.Random(102);by={}
 for m in (0,1,2):by[m]={c.pat:i for i,c in enumerate(CELLS[m])}
 counts=Counter()
 for _ in range(N):
  h,k,d,a,b=rng.randint(1,20),rng.randint(1,20),rng.randint(2,15),rng.randint(1,15),rng.randint(1,15)
  t=rng.choice('YPCDWB');u=rng.randint(1,h);v=None;s=None
  if t=='Y':s=rng.randint(1,15);a,b=sorted((a,b))
  elif t=='P':v=rng.randint(1,d-1)
  elif t=='C':v=rng.randint(1,k)
  elif t=='W':
   h,k=sorted((h,k));u=rng.randint(1,d-1);s=rng.randint(1,15);a,b=sorted((a,b))
   if h==k:u=min(u,d-u)
  elif t=='B':
   h,k=sorted((h,k));d=max(d,3);u,v=sorted(rng.sample(range(1,d),2))
   if h==k and (u+v>d or (u+v==d and a>b)):u,v=d-v,d-u;a,b=b,a
  else:
   u,v=sorted(rng.sample(range(1,2*h+1),2))
   if u+v>2*h+1 or (u+v==2*h+1 and a>b):u,v=2*h+1-v,2*h+1-u;a,b=b,a
  i=0 if t in ('W','B') else by[2 if t=='D' else 1][pattern(h,(u,v) if t=='D' else (u,))];j=by[1][pattern(k,(v,))] if t=='C' else 0
  if t=='C' and (i>j or (i==j and (h,u,a)>(k,v,b))):h,k,u,v,a,b,i,j=k,h,v,u,b,a,j,i
  spec=t,i,j;M=Model(spec,'x','all');vals=dict(h=h,k=k,d=d,a=a,b=b,u=u,v=v,s=s)
  r=M.rows(vals);l=M.actual(vals);assert r==l,(M.name,vals,r,l);counts[M.name]+=1
 print('regression PASS',sum(counts.values()),'templates',len(counts),flush=True)
 print(dict(sorted(counts.items())),flush=True)

def base(X,Y=None):
 cs=list(X.cs);vs=list(X.vars.values())
 if Y is not None:
  cs+=Y.cs+[eq(X.n,Y.n)]+[eq(X.size(j),Y.size(j)) for j in (3,4,5,6)];vs+=Y.vars.values()
  if X.spec==Y.spec:cs.append(OR(neq(X.vars[k],Y.vars[k]) for k in X.vars))
 return decl(vs)+asserts(cs)

# Exact multiplicity of an arbitrary affine row in the deck. For each run,
# matching row sums determine z unless the sum slope is zero. In that case
# one changing entry determines z up to at most j candidate values. The
# equality test of the two multisets uses counts at each distinct value.
def equal_rows(a,b):
 ca,cb=Counter(a),Counter(b)
 common=ca&cb;ca-=common;cb-=common
 if not ca:return 'true'
 # After cancellation, equality is equivalent to equal multiplicities at
 # every value represented on the left. Both residual cardinalities agree.
 def count_at(k,c):
  pieces=[str(v) if k==x else ite(eq(k,x),str(v),'0') for x,v in c.items() if k==x or k.terms!=x.terms]
  return '(+ 0 '+' '.join(pieces)+')' if pieces else '0'
 return AND(f'(= {count_at(k,ca)} {count_at(k,cb)})' for k in ca)

def run_count(r,Q):
 if len(r.entries)!=len(Q):return []
 # Constant runs may have multiplicity proportional to length.
 if all(s==0 for B,s in r.entries):
  con=equal_rows(Q,tuple(B for B,s in r.entries));return [(con,(r.mult*r.length).smt)]
 A,s=r.sum;T=sum(Q)
 if s:
  # z=(T-A)/s; clear denominator and enforce divisibility.
  v=(T-A)*(1 if s>0 else -1);s=abs(s)
  con=[ge(v,0),lt(v,s*r.length)]
  if s>1:con.append(f'(= (mod {v.smt} {s}) 0)')
  con.append(equal_rows(tuple(s*q for q in Q),tuple(s*B+b*v for B,b in r.entries)))
  return [(AND(con),str(r.mult))]
 # Row sum constant: match a coordinate with nonzero slope (+/-1).
 B,b=next((B,b) for B,b in r.entries if b)
 assert abs(b)==1
 ans=[];prev=[]
 for q in dict.fromkeys(Q):
  z=b*(q-B);con=[eq(A,T),ge(z,0),lt(z,r.length)]+[neq(q,p) for p in prev]
  con.append(equal_rows(Q,r.row(z)));ans.append((AND(con),str(r.mult)));prev.append(q)
 return ans

def multiplicity(M,Q):
 terms=[ite(c,w,'0') for r in M.runs for c,w in run_count(r,Q)]
 return '(+ 0 '+' '.join(terms)+')' if terms else '0'

def row_equation(X,Y,Q):return f'(assert (= {multiplicity(X,Q)} {multiplicity(Y,Q)}))\n'

def witnesses(M,kind='single'):
 rows=[]
 for r in M.runs:
  if kind=='single':
   if not r.length.terms and r.length.c==1:rows.append(r.row(0))
  elif kind=='ends':
   rows.extend([r.row(0),r.row(r.length-1)])
  elif kind=='near':rows.extend([r.row(1),r.row(r.length-2)])
 return list(dict.fromkeys(tuple(sorted(q)) for q in rows))

# Fixed finite comparison scheme, independent of graph order. Counts exclude
# 698 pairs, singleton multiplicities exclude 120, endpoint multiplicities
# exclude the two remaining connector-only self-pairs.
def pair_query(x,y,mode):
 X,Y=Model(x,'x','all'),Model(y,'y','all');q=base(X,Y)
 if mode!='size':
  assert mode in ('single','ends')
  for Q in witnesses(X,mode)+witnesses(Y,mode):q+=row_equation(X,Y,Q)
 return q

def pair_worker(args):
 x,y,to=args;t=time.monotonic();rec=[]
 for mode in ('size','single','ends'):
  q=pair_query(x,y,mode);tt=time.monotonic();st,val=solve(q,to);rec.append((mode,st,round(time.monotonic()-tt,3),len(q)))
  if st=='unsat':break
 return dict(x=x,y=y,log=rec,status=st,vals=val,sec=round(time.monotonic()-t,3))

def all_pairs(timeout=60000,workers=3):
 from concurrent.futures import ProcessPoolExecutor,as_completed
 pairs=list(combinations_with_replacement(SPECS,2));assert len(pairs)==820
 records=[]
 with ProcessPoolExecutor(max_workers=workers) as pool:
  fs=[pool.submit(pair_worker,(x,y,timeout)) for x,y in pairs]
  for f in as_completed(fs):
   r=f.result();records.append(r);print(json.dumps(r),flush=True)
 assert len(records)==len(pairs)
 assert all(r['status']=='unsat' for r in records),[(r['x'],r['y'],r['status']) for r in records if r['status']!='unsat']
 print('PASS 820 unbounded cases',dict(Counter(r['log'][-1][0] for r in records)),flush=True,file=sys.stderr)

def symbolic_metric_check():
 # Independently express the literal circular distance via absolute value
 # and min, and every antipodal incidence via equality to the radius.
 for m in (0,1,2):
  H=var('h');ss=tuple(var('u'+str(i)) for i in range(m));marks=(lin(0),*ss);p=2*H+1;x=var('x')
  for i,c in enumerate(CELLS[m]):
   f,groups,cs=c.build(H,ss);dom=domain(H,ss)+cs
   nums={'0':0,'p':2*c.h+1}
   for j,s in enumerate((0,*c.sites)):
    nums[f'm{j}']=s;nums[f'a{j}']=(s+c.h)%nums['p'];nums[f'b{j}']=(s+c.h+1)%nums['p']
   bad=[]
   for (g,L0),(g2,R0) in zip(groups,groups[1:]):
    a,b=nums[g[0]],nums[g2[0]];samples=[]
    if not any(t.startswith('m') for t in g):samples.append((eq(x,L0),a,sum(t[0] in ('a','b') for t in g)))
    samples.append((AND([lt(L0,x),lt(x,R0)]),(a+b)/2,0))
    for loc,mid,count in samples:
     true=[];derived=[];errors=[]
     for M,v in zip(marks,(0,*c.sites)):
      d=x-M;absd=ite(ge(d,0),d.smt,(-d).smt)
      md=ite(f'(<= {absd} {H.smt})',absd,f'(- {p.smt} {absd})')
      true.append(md)
      dd=mid-v
      z=d if dd>=0 else -d
      if 2*abs(dd)>2*c.h+1:z=p-z
      derived.append(z)
      errors.append(f'(not (= {z.smt} {md}))')
     actual_count='(+ 0 '+' '.join(ite(f'(= {md} {H.smt})','1','0') for md in true)+')'
     errors.append(f'(not (= {count} {actual_count}))')
     bad.append(AND([loc,OR(errors)]))
   st,val=solve(decl((H,*ss,x))+asserts(dom+[OR(bad)]),60000)
   assert st=='unsat',(m,i,st,val)
 print('PASS literal min-distance/antipodal-count comparison in all 25 cells',flush=True)
 # The model constraints imply nonnegative run lengths and exact degree-two
 # root count, independently of any sampled graph.
 for spec in SPECS:
  M=Model(spec,'x','all');q=base(M)
  bad=OR([lt(r.length,0) for r in M.runs]+[neq(sum((r.length*r.mult for r in M.runs),lin(0)),M.n-6)])
  st,val=solve(q+asserts([bad]),60000);assert st=='unsat',(spec,st,val)
 print('PASS all 40 model run counts and nonnegative lengths',flush=True)

def targeted_regression(per=50):
 rng=random.Random(3102);samples={}
 for m in (0,1,2):
  samples[m]=defaultdict(list);index={c.pat:i for i,c in enumerate(CELLS[m])}
  for h in range(1,16):
   for ss in combinations(range(1,2*h+1),m):
    if m==1 and ss[0]>h:continue
    if m==2 and sum(ss)>2*h+1:continue
    samples[m][index[pattern(h,ss)]].append((h,ss))
 for spec in SPECS:
  t,i,j=spec;M=Model(spec,'x','all')
  for rep in range(per):
   h,ss=rng.choice(samples[2 if t=='D' else 0 if t in ('W','B') else 1][i]);k,tt=rng.choice(samples[1 if t=='C' else 0][j]);d=rng.randint(3,10);a,b=rng.randint(1,10),rng.randint(1,10);u=ss[0] if ss else None;v=ss[1] if len(ss)==2 else tt[0] if tt else None;s=None
   if t in ('W','B'):
    h,k=sorted((h,k))
    if t=='W':
     u=rng.randint(1,d-1)
     if h==k:u=min(u,d-u)
    else:
     u,v=sorted(rng.sample(range(1,d),2))
     if h==k and (u+v>d or (u+v==d and a>b)):u,v=d-v,d-u;a,b=b,a
   if t in ('W','Y'):s=rng.randint(1,10);a,b=sorted((a,b))
   if t=='P':v=rng.randint(1,d-1)
   if t=='D' and u+v==2*h+1:a,b=sorted((a,b))
   if t=='C' and i==j and (h,u,a)>(k,v,b):h,k,u,v,a,b=k,h,v,u,b,a
   vals=dict(h=h,k=k,d=d,a=a,b=b,u=u,v=v,s=s)
   r=M.rows(vals);l=M.actual(vals);assert r==l,(M.name,vals,r,l)
  print('targeted',M.name,'PASS',per,flush=True)
 print('PASS targeted',per*len(SPECS),'literal BFS comparisons',flush=True)

if __name__=='__main__':
 mode=sys.argv[1] if len(sys.argv)>1 else 'check'
 print('Z3',lib.Z3_get_full_version().decode(),flush=True,file=sys.stderr)
 if mode=='check':coverage();symbolic_metric_check();targeted_regression();regression(5000)
 elif mode=='all':all_pairs(int(sys.argv[2]) if len(sys.argv)>2 else 60000,int(sys.argv[3]) if len(sys.argv)>3 else 3)
 elif mode=='pair':
  D={name(s):s for s in SPECS};x,y=D[sys.argv[2]],D[sys.argv[3]];kind=sys.argv[4] if len(sys.argv)>4 else 'single'
  q=pair_query(x,y,kind);print(q+'(check-sat)')
 elif mode=='regression':targeted_regression();regression(int(sys.argv[2]) if len(sys.argv)>2 else 5000)
 else:raise SystemExit('usage: full_shell.py check | all [timeout_ms workers] | pair NAME NAME size|single|ends | regression [N]')
