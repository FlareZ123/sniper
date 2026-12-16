import itertools as it, sys, os, subprocess, time
from pathlib import Path
from functools import lru_cache
N=18; D=6; K=9
OUT=Path(os.environ.get("CERTDIR", "dunkl93-certs")); OUT.mkdir(parents=True,exist_ok=True)
E=list(it.combinations(range(N),2)); ev={e:i+1 for i,e in enumerate(E)}
def edge(a,b):return ev[tuple(sorted((a,b)))]
@lru_cache(None)
def mats(v):
 if not v:return ((),)
 a=v[0];out=[]
 for i in range(1,len(v)):
  b=v[i]
  for m in mats(v[1:i]+v[i+1:]):out.append(tuple(sorted((edge(a,b),)+m)))
 return tuple(out)
P=[(2*i,2*i+1) for i in range(K)]; PE=tuple(edge(*p) for p in P)
def swxy(m):return ((m&1)<<1)|((m&2)>>1)|((m&4)<<1)|((m&8)>>1)
def swab(m):return ((m&3)<<2)|((m&12)>>2)
def norm(m):return min(m,swxy(m))
def can(p):return min(tuple(sorted(p)),tuple(sorted(norm(swab(m)) for m in p)))
def patterns():
 out=set();single=(1,4);non=[m for m in range(1,16) if norm(m)==m and 2<=m.bit_count()<=3];
 for t in (1,2):
  for p in it.combinations_with_replacement(non,t):
   if sum(m.bit_count()-1 for m in p)>2:continue
   for a in range(9-t):
    z=(1,)*a+(4,)*(8-t-a)+p
    if sum((m&3).bit_count() for m in z)>5 or sum((m&12).bit_count() for m in z)>5:continue
    out.add(can(z))
 return sorted(out)
class CNF:
 def __init__(self):self.n=len(E);self.c=[];self.fixed={}
 def var(self):self.n+=1;return self.n
 def add(self,*c):
  if len(c)==1:
   x=c[0];v=abs(x);y=x>0
   if v in self.fixed and self.fixed[v]!=y: self.c.append(())
   self.fixed[v]=y
  z=[];ss=set()
  for l in c:
   if -l in ss:return
   if l not in ss:z.append(l);ss.add(l)
  self.c.append(tuple(z))
 def atmost(self,x,k):
  # Sinz sequential counters: s_i,j records at least j inputs among first i.
  n=len(x)
  if k<0:self.add();return
  if k>=n:return
  if k==0:
   for v in x:self.add(-v)
   return
  s=[[self.var() for j in range(k)] for i in range(n-1)]
  for i in range(n-1):
   self.add(-x[i],s[i][0])
   if i:
    for j in range(k):self.add(-s[i-1][j],s[i][j])
    for j in range(1,k):self.add(-x[i],-s[i-1][j-1],s[i][j])
  for i in range(1,n):self.add(-x[i],-s[i-1][k-1])
 def sat(self,tag,timeout=45,proof=False):
  file=str(OUT / (tag+'.cnf')); pr=str(OUT / (tag+'.lrat'))
  # simplify fixed literals once (keep unit clauses for proof)
  fixed=self.fixed;clauses=[]
  for c in self.c:
   if len(c)==1:clauses.append(c);continue
   if any(fixed.get(abs(l),None)==(l>0) for l in c):continue
   clauses.append(tuple(l for l in c if abs(l) not in fixed))
  with open(file,'w') as f:
   f.write(f'p cnf {self.n} {len(clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in clauses)
  cmd=[os.environ.get('CADICAL','cadical'),'-q','-t',str(timeout),file]
  if proof:cmd.extend([pr,'--lrat','--no-binary'])
  r=subprocess.run(cmd,capture_output=True,text=True)
  if r.returncode==20:return None
  if r.returncode!=10:raise RuntimeError((r.returncode,r.stdout[-1000:],r.stderr[-1000:]))
  return {int(x) for l in r.stdout.splitlines() if l.startswith('v ') for x in l.split()[1:] if int(x)>0}
def initial(c,p):
 c.add(PE[0]);
 for i,m in enumerate(p,1):
  c.add(-PE[i]);a,b=P[i]
  for j,(u,v) in enumerate(((0,a),(0,b),(1,a),(1,b))):c.add(edge(u,v) if m>>j&1 else -edge(u,v))
 A=[P[i][0] for i,m in enumerate(p,1) if m==1];B=[P[i][0] for i,m in enumerate(p,1) if m==4]
 for a in A:
  for b in B:c.add(edge(a,b))
 for u in range(N):
  es=[edge(u,v) for v in range(N) if v!=u];c.atmost([e for e in es if e not in c.fixed],D-sum(c.fixed.get(e,False) for e in es))
 # triangle codegree <= 2 for every forbidden edge in minimal H.
 for u,v in E:
  z=edge(u,v)
  if c.fixed.get(z)==False:continue
  poss=[w for w in range(N) if w not in (u,v) and c.fixed.get(edge(u,w))!=False and c.fixed.get(edge(v,w))!=False]
  for ws in it.combinations(poss,3):c.add(-z,*[-edge(i,w) for w in ws for i in (u,v)])
def local(c,depth):
 # Every matching reached by rearranging at most depth initial pairs including defect.
 mv={}; triples=set(); initialm=tuple(PE)
 def get(m):
  if m not in mv:
   v=c.var();mv[m]=v;c.add(-v,*m)
  return mv[m]
 for sub in it.combinations(range(1,K),depth-1):
  sub=(0,)+sub;v=tuple(sorted(x for i in sub for x in P[i]));outside=tuple(PE[i] for i in range(K) if i not in sub)
  for localm in mats(v):
   m=tuple(sorted(localm+outside));l=get(m)
   for p,q in it.combinations(localm,2):
    a,b=E[p-1];x,y=E[q-1];rest=tuple(z for z in m if z not in (p,q))
    l2=get(tuple(sorted(rest+(edge(a,x),edge(b,y)))));l3=get(tuple(sorted(rest+(edge(a,y),edge(b,x)))))
    tr=tuple(sorted((l,l2,l3)))
    if tr not in triples:
     triples.add(tr);a,b,z=tr;c.add(-a,b,z);c.add(a,-b,z);c.add(a,b,-z)
 c.add(get(initialm));return mv

def neighbors(model):
 return [sum(1<<v for v in range(N) if v!=u and edge(u,v) in model) for u in range(N)]
def big_bicliques(nb):
 # Enumerate 4/5 subsets via a common vertex's neighborhood; return every 4x6 or 5x5 encountered.
 ss=set();res=[]
 for x in range(N):
  ns=[u for u in range(N) if nb[x]>>u&1]
  for k in (4,5):
   for s in it.combinations(ns,k):
    if s in ss:continue
    ss.add(s);com=(1<<N)-1
    for u in s:com&=nb[u]
    if com.bit_count()>=10-k:
     for t in it.combinations([u for u in range(N) if com>>u&1],10-k):res.append((s,t))
 return res

def leaks(c,mv,model,nb,limit=5000):
 n=0
 for m,l in mv.items():
  if l not in model:continue
  h=[e for e in m if e in model]
  if len(h)!=1:continue
  ab=h[0];a,b=E[ab-1];s=[]
  for e in m:
   if e==ab:continue
   x,y=E[e-1];inc=[edge(a,x),edge(a,y),edge(b,x),edge(b,y)];hit=[i for i,z in enumerate(inc) if z in model]
   if len(hit)==1:
    i=hit[0];s.append((i//2,(x,y)[i%2],tuple(z if j==i else -z for j,z in enumerate(inc))))
  for (side,x,inc),(side2,y,inc2) in it.combinations(s,2):
   if side==side2 or edge(x,y) in model:continue
   c.add(-l,-ab,*(e for e in m if e!=ab),*(-z for z in inc),*(-z for z in inc2),edge(x,y));n+=1
   if n>=limit:return n
 return n

def run(i,depth=4,steps=200):
 p=patterns()[i];c=CNF();initial(c,p);mv=local(c,depth)
 assert len(mv)==4105
 print('start',i,p,'vars',c.n,'clauses',len(c.c), 'matchings',len(mv),flush=True)
 start=time.time();tot=[0,0];tag=f'p{i}_d{depth}'
 for j in range(steps):
  m=c.sat(tag,timeout=60)
  if m is None:
   assert c.sat(tag,timeout=60,proof=True) is None
   from check_rup93 import replay
   cert=replay(OUT/(tag+'.cnf'), OUT/(tag+'.lrat'), OUT/(tag+'_core'))
   print('UNSAT',i,j,tot,'RUP',cert,'secs',round(time.time()-start,2),flush=True);return
  nb=neighbors(m);bigs=big_bicliques(nb)
  for a,b in bigs:c.add(*[-edge(x,y) for x in a for y in b])
  leak=0 if bigs else leaks(c,mv,m,nb)
  tot[0]+=len(bigs);tot[1]+=leak
  if not (bigs or leak):raise RuntimeError(('SAT candidate',i,j))
 raise RuntimeError(('LIMIT',i,tot))

if __name__=='__main__':
 assert len(patterns())==12
 for i in [int(x) for x in sys.argv[1:]] or range(12):run(i)
