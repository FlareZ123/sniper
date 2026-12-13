#!/usr/bin/env python3
"""Exact certificate for depth-five UD squarefree stock bounds.
Python stdlib only. Run witness and local checks, then optionally generate
CNFs and check textual LRUP proofs for the two exceptional upper bounds.
"""
import argparse, itertools as it, json, math, hashlib, subprocess, pathlib, gzip
from collections import defaultdict
from functools import lru_cache
HERE=pathlib.Path(__file__).resolve().parent
ST=list(it.product(range(3),repeat=5))
WORDS=list(it.permutations(range(5),2))+list(it.permutations(range(5),3))
VID={w:i for i,w in enumerate(WORDS)}
def freeze(x):return tuple(map(freeze,x)) if isinstance(x,list) else x

def patterns(s,r):
 return sorted({min(x[i:]+x[:i] for i in range(5)) for x in it.permutations((1,)*s+(2,)*r+(0,)*(5-s-r))})

def features(s,p,t,pats):
 v=defaultdict(int)
 if s==pats[0]:
  for z in pats[1:]:v['c',z]-=1
 else:v['c',s]+=1
 for i in range(5):
  a,b,c,d,e=(s[(i+j)%5] for j in range(5))
  if d!=e:v['t',a,b,c,min(d,e),max(d,e),p[i],p[(i+1)%5],t[i]]+=1 if d<e else -1
  u=(a,b,p[i]);w=(c,d,p[(i+2)%5])
  if u!=w:v['d',min(u,w),max(u,w),e]+=1 if u<w else -1
  z=(c,d,e);zs=sorted(set(it.permutations(z)));base=zs[0]
  if z==base:
   for zz in zs[1:]:v['p',a,b,p[i],base,zz]-=1
  else:v['p',a,b,p[i],base,z]+=1
 return v

def allowed(z,prefix,suffix):
 return z==0 or all(not ((z==1 and p!=0) or (z==2 and p==1)) or q==2 for p,q in zip(prefix,suffix))

def local_rows(s):
 # Independent explicit split checks; all indices cyclic.
 def at(x,i):return x[i%5]
 @lru_cache(None)
 def cap(A,R,B):
  dom=[[0]+([1] if A>>i&1 else [])+([2] if R>>i&1 else []) for i in range(5)]
  best=0
  for q in it.product(*dom):
   full=sum(bool(B>>i&1) and (s[i]==0 or at(q,i+1)==2) and (q[i]==0 or at(s,i+4)==2) for i in range(5))
   best=max(best,q.count(1)+full)
  return best
 for p in ST:
  if not all(allowed(p[i],[s[i]],[at(s,i+1)]) for i in range(5)):continue
  for t in ST:
   if not all(allowed(t[i],[s[i],p[i]],[at(p,i+1),at(s,i+2)]) for i in range(5)):continue
   A=R=B=0
   for i in range(5):
    pp=[s[i],p[i],t[i]];qq=[at(t,i+1),at(p,i+2),at(s,i+3)]
    A|=int(allowed(1,pp,qq))<<i;R|=int(allowed(2,pp,qq))<<i
    B|=int(allowed(1,[p[i],t[i]],[at(t,i+2),at(p,i+3)]))<<i
   yield p,t,s.count(1)+p.count(1)+t.count(1)+cap(A,R,B)

def check_local(c,target=123):
 s,r,d,delta=(c[k] for k in ('s','r','d','delta'))
 theta={freeze(k):v for k,v in c['keys']};assert len(theta)==len(c['keys']) and d>0
 pats=patterns(s,r);tabs={};g=0;counts=[];budget=24*delta-(target-120)*d
 for pat in pats:
  tab=[];count=0
  for p,t,M in local_rows(pat):
   slack=delta+sum(theta.get(k,0)*v for k,v in features(pat,p,t,pats).items())-d*(M-5)
   assert slack>=0,(s,r,pat,p,t,M,slack)
   g=math.gcd(g,slack);count+=1
   if slack<=budget:tab.append((p+t,slack))
  counts.append(count);tabs[pat]=tab
 bound=120+24*delta//d
 print('local',s,r,'bound',bound,'d',d,'delta',delta,'rows',counts,flush=True)
 if budget<0:return None
 g=max(1,g);B=budget//g;sig=[1]*s+[2]*r+[0]*(5-s-r);factors=[]
 for rest in it.permutations(range(1,5)):
  order=(0,)+rest;order=min((order[i:]+order[:i] for i in range(5)),key=lambda x:tuple(sig[a] for a in x));pat=tuple(sig[i] for i in order)
  vs=[VID[tuple(order[(i+j)%5] for j in range(k))] for k in (2,3) for i in range(5)]
  factors.append((vs,[(row,cost//g) for row,cost in tabs[pat]]))
 return B,factors

def check_witness(w):
 s,r=w['s'],w['r'];C=set(w['code']);R=set(w['residuals']);assert len(C)==len(w['code']) and len(R)==len(w['residuals'])
 assert not C&R and all(0<len(x)<=5 and set(x)<=set('01234') and len(set(x))==len(x) for x in C|R)
 assert all(len(x)<=4 for x in R)
 assert sum(len(x)==1 for x in C)==s and sum(len(x)==1 for x in R)==r
 for word,z in [(x,1) for x in C]+[(x,2) for x in R]:
  for i in range(1,len(word)):
   p,q=word[:i],word[i:]
   assert not (p in C or (z==1 and p in R)) or q in R,(word,p,q,z)
 # Independently compute reachable SP residuals, not just closure witness.
 front={b[len(a):] for a in C for b in C if b!=a and b.startswith(a)};seen=set()
 while front:
  assert '' not in front and front<=R
  seen|=front;front=({b[len(a):] for a in front for b in C if b.startswith(a)}|{a[len(b):] for a in front for b in C if a.startswith(b)})-seen
 score=sum(math.factorial(5-len(x)) for x in C);assert score==w['score'];assert sum(len(x)==1 for x in seen)==r
 print('witness',s,r,'score',score,'words',len(C),'reachable',len(seen),flush=True)

class CNF:
 def __init__(self):self.n=1;self.cl=[(1,)];self.T=1;self.F=-1
 def new(self):self.n+=1;return self.n
 def add(self,*lits):
  a=set(lits)
  if self.T in a or any(-x in a for x in a):return
  a.discard(self.F);self.cl.append(tuple(sorted(a,key=lambda x:(abs(x),x<0))))
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n')
   for cl in self.cl:f.write(' '.join(map(str,cl))+' 0\n')

def make_cnf(B,factors,path):
 C=CNF();X=[[C.new() for _ in range(3)] for i in WORDS];costs=[]
 for x in X:
  C.add(*x)
  for a,b in it.combinations(x,2):C.add(-a,-b)
 for vs,rows in factors:
  if not rows:C.add();continue
  U=[C.new() for _ in range(max(cost for _,cost in rows))];costs+=U
  for a,b in zip(U,U[1:]):C.add(-b,a)
  trie={row:U[cost-1] if cost else C.T for row,cost in rows}
  for depth in range(9,-1,-1):
   groups={}
   for row,node in trie.items():groups.setdefault(row[:-1],[C.F]*3)[row[-1]]=node
   memo={};nxt={};x=X[vs[depth]]
   for pref,ch in groups.items():
    z=tuple(ch)
    if z[0]==z[1]==z[2]:node=z[0]
    elif z in memo:node=memo[z]
    else:
     node=C.new();memo[z]=node
     for a,b in zip(x,z):C.add(-node,-a,b);C.add(node,-a,-b)
     C.add(-node,*[b for b in z if b!=C.F])
    nxt[pref]=node
   trie=nxt
  assert set(trie)=={()};C.add(trie[()])
 # One-direction sequential threshold counter, exact for existence.
 prev=[C.T]+[C.F]*(B+1)
 for x in costs:
  curr=[C.T]+[C.new() for _ in range(B+1)]
  for k in range(1,B+2):C.add(-prev[k],curr[k]);C.add(-x,-prev[k-1],curr[k])
  prev=curr
 C.add(-prev[B+1]);C.write(path);print('CNF',path,C.n,len(C.cl),'budget',B,flush=True)

def check_lrup(cnf,proof):
 # Text LRAT with positive RUP hints only. Validate each addition by
 # reverse unit propagation, permitting unused hints only after conflict.
 clauses={}
 with open(cnf) as f:
  for line in f:
   if not line.strip() or line[0] in 'cp':continue
   x=list(map(int,line.split()));assert x[-1]==0;clauses[len(clauses)+1]=tuple(x[:-1])
 added=deleted=0;empty=False;last=max(clauses)
 with open(proof) as f:
  for line in f:
   z=line.split()
   if not z:continue
   idx=int(z[0])
   if z[1]=='d':
    assert z[-1]=='0'
    for i in map(int,z[2:-1]):assert i in clauses;del clauses[i];deleted+=1
    continue
   a=list(map(int,z[1:]));sep=a.index(0);cl=tuple(a[:sep]);hints=a[sep+1:-1];assert a[-1]==0 and all(i>0 for i in hints)
   assert idx>last and idx not in clauses;last=idx
   ass={-l for l in cl};conflict=any(-l in ass for l in ass)
   for i in hints:
    if conflict:break
    h=clauses[i]
    if any(l in ass for l in h):continue
    remaining=[l for l in h if -l not in ass]
    assert len(remaining)<=1,(idx,i,remaining)
    if not remaining:conflict=True
    else:ass.add(remaining[0])
   assert conflict,('no RUP conflict',idx)
   clauses[idx]=cl;added+=1
   if not cl:empty=True
 assert empty,'no empty clause';print('LRUP PASS',proof,'additions',added,'deletions',deleted,flush=True)

def main():
 p=argparse.ArgumentParser();p.add_argument('--potentials',type=pathlib.Path,default=HERE/'potentials.json.gz');p.add_argument('--witnesses',type=pathlib.Path,default=HERE/'witnesses.json');p.add_argument('--case',nargs=2,type=int);p.add_argument('--out',type=pathlib.Path,default=HERE);p.add_argument('--cadical');p.add_argument('--replay',action='store_true');a=p.parse_args()
 W=json.load(open(a.witnesses));P=json.load(gzip.open(a.potentials,'rt') if str(a.potentials).endswith('.gz') else open(a.potentials));assert {(c['s'],c['r']) for c in P}=={(s,r) for s in range(6) for r in range(6-s)}
 for w in W:
  if a.case is None or list(a.case)==[w['s'],w['r']]:check_witness(w)
 for c in P:
  s,r=c['s'],c['r']
  if a.case is not None and list(a.case)!=[s,r]:continue
  z=check_local(c)
  if (s,r) not in ((0,2),(0,3)):continue
  assert z is not None
  a.out.mkdir(parents=True,exist_ok=True);cnf=a.out/f'depth5-{s}-{r}.cnf';proof=cnf.with_suffix('.lrat');make_cnf(*z,cnf)
  if a.cadical:
   proc=subprocess.run([a.cadical,'-q','--lrat','--no-binary',str(cnf),str(proof)],stdout=subprocess.PIPE,text=True);assert proc.returncode==20,proc.stdout
   check_lrup(cnf,proof)
  elif a.replay:check_lrup(cnf,proof)
  if proof.exists():print('sha256',hashlib.sha256(cnf.read_bytes()).hexdigest(),hashlib.sha256(proof.read_bytes()).hexdigest(),flush=True)
if __name__=='__main__':main()
