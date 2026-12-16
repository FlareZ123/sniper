#!/usr/bin/env python3
"""Exact singleton-b sparse H5[4] residual SAT encoding (Agent 26).
Only the previously unresolved 20 low branches. All non-UD exclusions are
exact Sardinas-Patterson or normalized gap ambiguity. Require LRAT check.
"""
import argparse,itertools,math,random,json,pathlib,time,subprocess
from functools import lru_cache
from collections import Counter
from concurrent.futures import ProcessPoolExecutor,as_completed
ROOTS=[([3,34,72,80,96],253),([3,34,65,72,80],253),([3,65,66,68,72,80],239),([3,65,68,72,80],266),([3,65,66,72,80],266),([3,65,72,80],293),([3,66,68,80],293),([3,65,66,68,80],266),([3,65,68,80],293),([3,65,66,80],293),([3,65,66,68,72],266),([3,65,68,72],293),([3,65,66,72],293)]
PENDING={1:[18,19],2:[16,17,18,19,27,28,32],3:[18,19],4:[17,18,19],7:[17,18,19],10:[17,18,19]}
def decode(v):return bin(v)[3:].translate(str.maketrans('01','ab'))
@lru_cache(None)
def typ(w):return w.count('a'),w.count('b')
@lru_cache(None)
def score(w):
 a,b=typ(w);j=5-a;s=4-b
 return 3**s if not j else sum(math.comb(v+j-1,j-1)*3**(s-v) for v in range(s+1))
@lru_cache(1<<18)
def cmp(u,v):
 if len(u)>len(v):u,v=v,u
 return v[len(u):] if v.startswith(u) else None
def sp_add(C,R,w):
 S=set(R);q=[]
 def push(x):
  if x=='':return False
  if x is not None and x not in S:S.add(x);q.append(x)
  return True
 for v in C:
  if not push(cmp(v,w)):return None
 for r in R:
  if not push(cmp(r,w)):return None
 for r in q:
  if not push(cmp(r,w)):return None
  for v in C:
   if not push(cmp(r,v)):return None
 return S
def sp(C):
 D=[];R=set()
 for w in C:
  R=sp_add(D,R,w)
  if R is None:return None
  D.append(w)
 return R
def full_ud(C):
 S=set();q=[]
 def push(x):
  if x=='':return False
  if x is not None and x not in S:S.add(x);q.append(x)
  return True
 for u,v in itertools.combinations(C,2):
  if not push(cmp(u,v)):return False
 for r in q:
  for w in C:
   if not push(cmp(r,w)):return False
 return True
ALL=[]
for a in range(1,6):
 for b in range(2,5):
  if (a,b)==(1,2):continue
  for inds in itertools.combinations(range(a+b),a):
   w=['b']*(a+b)
   for i in inds:w[i]='a'
   ALL.append(''.join(w))
def pool(base,excluded=()):
 R=sp(base);assert R is not None
 fixed=Counter(map(typ,base));ex=set(excluded)
 return [w for w in ALL if w not in ex and w not in base and (typ(w)[0] not in (2,3) or not fixed[typ(w)]) and sp_add(base,R,w) is not None],R
def get_branch(root,i):
 base=list(map(decode,ROOTS[root][0]));ws,_=pool(base);low=sorted((w for w in ws if typ(w)[0]<=3),key=lambda w:(typ(w),w))
 return base+[low[i]],tuple(low[:i]),ROOTS[root][1]-score(low[i]),len(low)
def incompat(base,ws,R0):
 Rs=[sp_add(base,R0,w) for w in ws];adj=[0]*len(ws)
 for i,w in enumerate(ws):
  for j in range(i):
   v=ws[j]
   if (typ(w)==typ(v) and typ(w)[0] in (2,3)) or w.strip('b')==v.strip('b') or sp_add(base+[w],Rs[i],v) is None:
    adj[i]|=1<<j;adj[j]|=1<<i
 return adj
def greedy_group(order,adj):
 groups=[];masks=[]
 for i in order:
  for k,mask in enumerate(masks):
   if mask&adj[i]==mask:groups[k].append(i);masks[k]|=1<<i;break
  else:groups.append([i]);masks.append(1<<i)
 return groups
def partitions(ws,adj,N=500):
 n=len(ws);rng=random.Random(926);out={};deg=[a.bit_count() for a in adj]
 for i in range(N):
  if i%4==0:order=sorted(range(n),key=lambda j:(-deg[j]+rng.randrange(20),-score(ws[j]),j))
  elif i%4==1:order=sorted(range(n),key=lambda j:(-score(ws[j]),-deg[j]+rng.randrange(50),j))
  elif i%4==2:order=sorted(range(n),key=lambda j:(rng.random()*n/2-deg[j],j))
  else:order=sorted(range(n),key=lambda j:(-score(ws[j])+rng.random()*2,-deg[j],j))
  gr=greedy_group(order,adj);val=sum(max(score(ws[j]) for j in g) for g in gr)
  key=tuple(sorted(tuple(sorted(g)) for g in gr));out[key]=val
 return sorted(((v,k) for k,v in out.items()))
@lru_cache(None)
def gapword(w):
 l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'))
 g=tuple(len(x) for x in w.strip('b').split('a')[1:-1]);return l,g,r
def cancel(u,r,v,s):
 k=min(len(u),len(v))
 if u[:k]!=v[:k]:return None
 if len(u)==len(v):return ()
 if len(u)>len(v):u,r,v,s=v,s,u,r
 d=v[k]-r
 return (d,v[k+1:],s) if d>=0 else None
def advance(state,w):
 d,g,s=state;l,h,r=gapword(w)
 if d<l:return None
 return cancel(h,r,g,s)
class CNF:
 def __init__(self,n):self.n=n;self.cs=[];self.seen=set()
 def var(self):self.n+=1;return self.n
 def add(self,*lits):
  cs=tuple(sorted(set(lits),key=lambda x:(abs(x),x<0)))
  assert all(x and abs(x)<=self.n for x in cs)
  if any(-x in cs for x in cs):return
  if cs not in self.seen:self.cs.append(cs);self.seen.add(cs)
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cs)}\n')
   for c in self.cs:f.write(' '.join(map(str,c))+' 0\n')
def gap_clauses(cnf,words,ids):
 ids=dict(zip(words,ids));states={};queue=[]
 def dest(st):
  if st is None:return None
  if st==():return []
  if st not in states:states[st]=cnf.var();queue.append(st)
  return [states[st]]
 for u,v in itertools.combinations(words,2):
  _,g,r=gapword(u);_,h,s=gapword(v);d=dest(cancel(g,r,h,s))
  if d is not None:cnf.add(-ids[u],-ids[v],*d)
 for st in queue:
  for w in words:
   d=dest(advance(st,w))
   if d is not None:cnf.add(-states[st],-ids[w],*d)
 return len(states)
def atmost_seq(cnf,xs,cap):
 if cap<0:cnf.add();return
 if len(xs)<=cap:return
 if cap==0:
  for x in xs:cnf.add(-x)
  return
 prev=[]
 for i,x in enumerate(xs):
  if len(prev)==cap:cnf.add(-x,-prev[-1])
  cur=[cnf.var() for _ in range(min(i+1,cap))];cnf.add(-x,cur[0])
  for j,s in enumerate(prev):
   cnf.add(-s,cur[j])
   if j+1<len(cur):cnf.add(-x,-s,cur[j+1])
  prev=cur
def score_clause(cnf,groups,ws,threshold,adj):
 assert sorted(i for g in groups for i in g)==list(range(len(ws)))
 assert all((adj[i]>>j)&1 for g in groups for i,j in itertools.combinations(g,2))
 inds=[];total=0
 for g in groups:
  M=max(score(ws[i]) for i in g);total+=M
  for d in range(1,M+1):
   x=cnf.var();inds.append(x);cnf.add(x,*(i+1 for i in g if score(ws[i])>=M-d+1))
   if d>1:cnf.add(-x,inds[-2])
 atmost_seq(cnf,inds,total-threshold);return total
def encode(root,i,out,npart=4,reverse=False):
 base,ex,L,numlow=get_branch(root,i);ws,R0=pool(base,ex)
 assert sp(base) is not None and full_ud(base)
 adj=incompat(base,ws,R0);ps=partitions(ws,adj)
 positive=[w for w in base if 'a' in w];cnf=CNF(len(ws)+len(positive));ids=list(range(1,cnf.n+1))
 for j in range(len(ws)+1,cnf.n+1):cnf.add(j)
 for j,a in enumerate(adj):
  for k in range(j):
   if (a>>k)&1:cnf.add(-j-1,-k-1)
 state_count=gap_clauses(cnf,ws+positive,ids)
 if reverse:state_count+=gap_clauses(cnf,[w[::-1] for w in ws+positive],ids)
 scores=[score_clause(cnf,gr,ws,L+1,adj) for val,gr in ps[:npart]]
 path=out/f'r{root}-low{i}.cnf';cnf.write(path)
 info={'root':root,'low':i,'low_count':numlow,'base':base,'excluded':list(ex),'L':L,'pool':len(ws),'states':state_count,'partition_upper':scores,'vars':cnf.n,'clauses':len(cnf.cs),'path':str(path),'words':ws}
 (out/f'r{root}-low{i}.json').write_text(json.dumps(info,indent=2));return info
def solve_one(task):
 root,i,out,npart,reverse,cadical,limit=task;out=pathlib.Path(out);start=time.monotonic();info=encode(root,i,out,npart,reverse)
 print('ENCODE',json.dumps({k:v for k,v in info.items() if k not in ('base','excluded','words')}),flush=True)
 path=pathlib.Path(info['path']);proof=path.with_suffix('.lrat');log=path.with_suffix('.log')
 with open(log,'w') as f:p=subprocess.run([cadical,'--lrat','--no-binary','--checkproof=2','-t',str(limit),str(path),str(proof)],stdout=f,stderr=subprocess.STDOUT)
 res={'root':root,'low':i,'returncode':p.returncode,'seconds':round(time.monotonic()-start,3),'proof_size':proof.stat().st_size if proof.exists() else 0,'solver_unsat':p.returncode==20}
 if p.returncode==10:
  selected=set()
  for line in log.read_text().splitlines():
   if line.startswith('v '):selected.update(int(x) for x in line.split()[1:] if int(x)>0)
  code=info['base']+[w for j,w in enumerate(info['words'],1) if j in selected]
  assert full_ud(code) and sum(score(w) for w in code if w not in info['base'])>info['L'];res['witness']=code
 (out/f'r{root}-low{i}.solve.json').write_text(json.dumps(res));return res
def self_test():
 rng=random.Random(2609)
 def gap_ud(C):
  ws=[w for w in C if w!='b'];S=set();q=[]
  def push(v):
   if v==():return False
   if v is not None and v not in S:S.add(v);q.append(v)
   return True
  for u,v in itertools.combinations(ws,2):
   _,g,r=gapword(u);_,h,s=gapword(v)
   if not push(cancel(g,r,h,s)):return False
  for st in q:
   for w in ws:
    if not push(advance(st,w)):return False
  return True
 for _ in range(5000):
  C=['b']+rng.sample(ALL,rng.randrange(1,9))
  assert gap_ud(C)==full_ud(C)==(sp(C) is not None),C
 print('PASS 5000 independent full SP vs gap-automaton checks')
def main():
 p=argparse.ArgumentParser();p.add_argument('--out',default='certs');p.add_argument('--pairs',default='');p.add_argument('--parts',type=int,default=3);p.add_argument('--workers',type=int,default=3);p.add_argument('--seconds',type=int,default=120);p.add_argument('--cadical',default='cadical');p.add_argument('--reverse',action='store_true');p.add_argument('--self-test',action='store_true');a=p.parse_args()
 if a.self_test:self_test();return
 out=pathlib.Path(a.out);out.mkdir(parents=True,exist_ok=True)
 pairs=[tuple(map(int,x.split(':'))) for x in a.pairs.split(',')] if a.pairs else [(r,i) for r,ls in PENDING.items() for i in ls]
 assert all(i in PENDING.get(r,[]) for r,i in pairs)
 with ProcessPoolExecutor(a.workers) as e:
  fs=[e.submit(solve_one,(r,i,str(out),a.parts,a.reverse,a.cadical,a.seconds)) for r,i in pairs]
  for f in as_completed(fs):print('RESULT',json.dumps(f.result()),flush=True)
if __name__=='__main__':main()
