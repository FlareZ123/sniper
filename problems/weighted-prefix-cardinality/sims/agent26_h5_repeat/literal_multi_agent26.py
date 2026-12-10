"""Exact multi-marker signed-tail search; stage 2 is original literal
reachability, stage 0 the stronger swapped-anchor root screen, stage 3
additionally uses repeated occupancy and exact spectral disjunction.
All closure bounds are checked in integer arithmetic.
"""
import sys,time,json,math,random,itertools
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'rank5_multi_agent4'))
import residual_lrat as gb
import exact_residual as gp
import reach_branch_agent26 as rb
from residual_lrat import typ,sp,sp_add,cmp,greedy_group,full_ud,gapword
from multi_rank5_agent4 import cost,g,decode
from gap_spectral_agent26 import GapLaw,best_disjunction
from literal_extra_agent26 import literal_conditioned_rows,repeated_type_cuts
from fractions import Fraction as F
from collections import Counter,defaultdict
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from functools import lru_cache

D=10**14
SCALE=10**9
def literal_graph(base,ws):
 words=base+ws;n0=len(base);states={};queue=[]
 def state(s):
  if s is None:return -1
  if s=='':return -2
  if s not in states:states[s]=len(states);queue.append(s)
  return states[s]
 starts=[]
 for j,w in enumerate(words):
  for i,v in enumerate(words[:j]):
   t=state(cmp(w,v))
   if t!=-1:starts.append((i,j,t))
 edges=[]
 for s in queue:
  u=states[s]
  for i,w in enumerate(words):
   t=state(cmp(s,w))
   if t!=-1 and t!=u:edges.append((u,i,t))
 return words,n0,states,starts,edges
rb.gapgraph=literal_graph
@lru_cache(None)
def all_high(j,S):
 out=[]
 for a in range(1,6):
  for b in range(2,S+1):
   if cost(a,j,S-b)<=0:continue
   for inds in itertools.combinations(range(a+b),a):
    w=['b']*(a+b)
    for i in inds:w[i]='a'
    out.append(''.join(w))
 return tuple(out)
def pool(base,j,S,rs,excluded=()):
 R=sp(base);assert R is not None
 fixed=Counter(map(typ,base));ex=set(excluded)
 return [w for w in all_high(j,S) if w not in ex and w not in base and (typ(w)[0]>rs or not fixed[typ(w)]) and sp_add(base,R,w) is not None],R
def incompat(base,ws,R0,rs,m):
 Rs=[sp_add(base,R0,w) for w in ws];adj=[0]*len(ws)
 for i,w in enumerate(ws):
  for j,v in enumerate(ws[:i]):
   if (typ(w)==typ(v) and typ(w)[0]<=rs) or sp_add(base+[w],Rs[i],v) is None:
    adj[i]|=1<<j;adj[j]|=1<<i
 return adj
class Relax(gp.Relax):
 def __init__(self,ws,score):
  self.ws=ws;self.n=len(ws);self.sc=np.array([score(w) for w in ws],dtype=np.int64);self.rows=[];self.rhs=[];self.tags=[];self.seen=set()
 def solve(self):
  A=np.array(self.rows);b=np.array(self.rhs);s=np.maximum(A.max(axis=1),b);s=np.maximum(s,1)
  res=linprog(-self.sc.astype(float),A_ub=csr_matrix(A/s[:,None]),b_ub=b/s,bounds=(0,1),method='highs')
  assert res.success,res.message
  lam=[max(0,int(round(-v*D/u))) for v,u in zip(res.ineqlin.marginals,s)];red=[D*int(v) for v in self.sc];constant=sum(l*int(v) for l,v in zip(lam,b))
  for l,row in zip(lam,A):
   if l:
    for k,v in enumerate(row):red[k]-=l*int(v)
  return res,constant+sum(max(0,z) for z in red),lam,red,constant
def partitions(ws,adj,score,N=50):
 n=len(ws);rng=random.Random(926);out={};deg=[a.bit_count() for a in adj]
 for i in range(N):
  if i%4==0:order=sorted(range(n),key=lambda j:(-deg[j]+rng.randrange(20),-score(ws[j]),j))
  elif i%4==1:order=sorted(range(n),key=lambda j:(-score(ws[j]),-deg[j]+rng.randrange(50),j))
  elif i%4==2:order=sorted(range(n),key=lambda j:(rng.random()*n/2-deg[j],j))
  else:order=sorted(range(n),key=lambda j:(-score(ws[j])+rng.random()*2,-deg[j],j))
  gr=greedy_group(order,adj);val=sum(max(score(ws[j]) for j in g) for g in gr)
  key=tuple(sorted(tuple(sorted(g)) for g in gr));out[key]=val
 return sorted(((v,k) for k,v in out.items()))
def info(w):return (*typ(w),len(w)-len(w.lstrip('b')),len(w)-len(w.rstrip('b')))
@lru_cache(None)
def full_counts(sig,m,I=12,T=8):
 # All words contain b; marker is the only A=0 word.
 D=np.zeros((I+1,T+1),dtype=np.int64);D[0,0]=1
 if m:D[0,::m]=1
 for i in range(1,I+1):
  for a,b,l,r in sig:
   if i>=a and b<=T:D[i,b:]+=D[i-a,:T+1-b]
  if m:
   for t in range(m,T+1):D[i,t]+=D[i,t-m]
 C=np.zeros_like(D)
 if m:
  for a,b,l,r in sig:
   if a<=I and b-l-r<=T:C[a,b-l-r]+=1
   for aa,bb,ll,rr in sig:
    s=a+aa;t=b-l+bb-rr
    if s<=I and t<=T:C[s:,t:]+=D[:I+1-s,:T+1-t]
 return D,C
def rowcounts(R,base,ws,m,I=12,T=8):
 sig=tuple(sorted(info(w) for w in base if 'a' in w));old=full_counts(sig,m,I,T)
 ts=list(map(info,ws));unique=sorted(set(ts));cache={}
 for v in unique:
  A=full_counts(tuple(sorted(sig+(v,))),m,I,T);cache[v]=[x-y for x,y in zip(A,old)]
 caps=[np.array([[math.comb(i+t,i) for t in range(T+1)] for i in range(I+1)],dtype=np.int64)]
 if m:caps.append(np.array([[m*(math.comb(i+t-2,i-2) if i>=2 else int(i==1 and t==0)) for t in range(T+1)] for i in range(I+1)],dtype=np.int64))
 for k,cap in enumerate(caps):
  assert np.all(old[k][1:]<=cap[1:]);mat=np.array([cache[v][k] for v in ts]);rhs=cap-old[k]
  for i in range(1,I+1):
   for t in range(T+1):
    row=mat[:,i,t];b=int(rhs[i,t]);assert np.all(row>=0) and np.all(row<=b),(m,k,i,t,base,ws[np.argmax(row)],b)
    R.add(row,b,('occupancy',k,i,t))
 full_counts.cache_clear()
def marker_gap_data(m,weights):
 W=sum(weights);p=[F(z,W) for z in weights]
 def H(r,l):
  k=r+l
  if k>=len(p):return F(0)
  return sum(p[k::m]) if m else p[k]
 return p,[[H(r,l) for l in range(5)] for r in range(5)]
def gap_rows(R,base,ws,m,n=10,sat=False):
 rng=random.Random(92655)
 for t in range(n):
  weights=[rng.randrange(100) for _ in range(9)]
  if t%3==0:weights=[rng.randrange(1000),rng.randrange(1000)]+[rng.randrange(20) for _ in range(7)]
  if t%3==1:
   k=rng.randrange(1,5);weights=[rng.randrange(100) if i<=k else 0 for i in range(9)]
  if not any(weights):continue
  p,H=marker_gap_data(m,weights)
  def internal(w):
   l,g,r=gapword(w);return l,math.prod(p[j] for j in g),r
  W=[internal(w) for w in ws];B=[internal(w) for w in base if 'a' in w]
  if sat:
   T=[[F(0) for _ in range(5)] for _ in range(5)]
   for l,z,r in B:
    for t in range(5):T[t][r]+=z*H[t][l]
   K=[row[:] for row in H];Z=[row[:] for row in H]
   for _ in range(6):
    Z=[[sum(T[r][k]*Z[k][l] for k in range(5)) for l in range(5)] for r in range(5)]
    K=[[K[r][l]+Z[r][l] for l in range(5)] for r in range(5)]
  else:K=H
  for k in range(5):
   u=[K[r][k] for r in range(5)]
   if not any(u):continue
   v=[min(K[r][l]/u[r] for r in range(5) if u[r]) for l in range(5)]
   assert all(u[r]*v[l]<=K[r][l] for r in range(5) for l in range(5))
   budget=F(1) if sat else 1-sum(z*u[r]*v[l] for l,z,r in B);assert budget>=0
   R.add([int(SCALE*z*u[r]*v[l]) for l,z,r in W],int(SCALE*budget),('marker-gap',m,sat,tuple(weights),k))
def constraints(base,ws,adj,parts,m,rs,score):
 R=Relax(ws,score);types=list(map(typ,ws));cores=defaultdict(list);slots=defaultdict(list);by=defaultdict(list)
 for _,grs in parts[:12]:
  for gr in grs:R.group(gr)
 for i,w in enumerate(ws):
  a,b,l,r=info(w);cores[w.strip('b')].append(i)
  if m:slots[w.strip('b'),l%m,r%m].append(i)
  if a<=rs:by[a,b].append(i)
 for gr in list(slots.values())+list(by.values()):R.group(gr)
 if m:
  for u,ids in cores.items():R.group(ids,m-sum(w.strip('b')==u for w in base if 'a' in w),tag='core')
  R.group([i for i,w in enumerate(ws) if typ(w)[0]==1],m-sum(typ(w)[0]==1 for w in base),tag='rank-one')
 for Dct in [tuple(sorted(base+ws)),tuple(sorted(w[::-1] for w in base+ws))]:
  rows=gp.automaton(Dct)
  for x in [F(2,3)]+[F(i,100) for i in range(40,91,5)]:
   y=gp.certify(rows,x);budget=1-sum(x**a*y**b for a,b in map(typ,base));assert budget>=0
   R.add([int(SCALE*x**a*y**b) for a,b in types],int(SCALE*budget),('p',str(x),str(y)))
 rowcounts(R,base,ws,m)
 return R
def solve_root(case,m,rs,maxnodes=300,stage=2):
 ids,j,S,L=case[:4];base=list(map(decode,ids))
 assert L==g(j,S)-1-sum(cost(a,j,S-b) for a,b in map(typ,base))
 score=lambda w:cost(typ(w)[0],j,S-typ(w)[1])
 rb.score=score;rb.gapgraph=literal_graph
 ws,R0=pool(base,j,S,rs)
 if sum(map(score,ws))<=L:return 'direct',0,{}
 adj=incompat(base,ws,R0,rs,m);parts=partitions(ws,adj,score,N=40)
 if parts[0][0]<=L:return 'color',0,{}
 R=constraints(base,ws,adj,parts,m,rs,score)
 assert R.rows
 for t in range(4):
  res,U,lam,red,c=R.solve()
  if U<(L+1)*D:return 'dual',0,{'bound':U/D}
  if not gp.separate(R,adj,res.x,limit=20):break
 gap_rows(R,base,ws,m,n=20 if stage==2 else 12)
 if stage!=2:GapLaw(base,ws,m,'b').rank_rows(R,ntrial=12)
 for t in range(4):
  res,U,lam,red,c=R.solve()
  if U<(L+1)*D:return 'gap-dual',0,{'bound':U/D}
  if not gp.separate(R,adj,res.x,limit=30):break
 if stage==0:return 'open',0,{'bound':U/D}
 if stage==2:gap_rows(R,base,ws,m,n=10,sat=True)
 else:
  cap=literal_conditioned_rows(R,base,ws,m,full_counts,info)
  for t in range(5):
   res,U,lam,red,c=R.solve()
   if U<(L+1)*D:return 'language-dual',0,{'bound':U/D}
   if not repeated_type_cuts(R,base,ws,m,full_counts,info,res.x,cap):break
  gap_rows(R,base,ws,m,n=8,sat=True)
  for anchor in ('a','b'):
   if any(anchor in w for w in base+ws):GapLaw(base,ws,m,anchor).rank_rows(R,ntrial=8,saturation='inverse')
 res,U,lam,red,c=R.solve()
 if U<(L+1)*D:return 'sat-gap-dual',0,{'bound':U/D}
 if stage!=2:
  for row,b in zip(R.rows,R.rhs):
   heavy=[i for i,z in enumerate(row) if 2*int(z)>b]
   for i in heavy:
    for jj,z in enumerate(row):
     if i!=jj and int(row[i])+int(z)>b:adj[i]|=1<<jj;adj[jj]|=1<<i
  parts2=partitions(ws,adj,score,N=20)
  if parts2[0][0]<=L:return 'color2',0,{}
  for _,grs in parts2[:8]:
   for gr in grs:R.group(gr)
 M=rb.Model(base,ws,adj,R);M.sparse_ranks=tuple(range(1,rs+1))
 if stage>=3:
  f=M.propagate([-1]*M.m)
  if f is None:return 'reach',0,{'ok':True,'stats':{'unit':1}}
  rr,U,red,c,feas,lam=M.solve(f)
  if not feas or U<(L+1)*D:return 'reach',1,{'ok':True,'stats':{'dual':1}}
  cuts=best_disjunction(base,ws,m,rr.x[:len(ws)])
  if cuts:
   results=[rb.close(M,L,max(50,maxnodes//len(cuts)),initial_extra=(row,)) for row in cuts]
   result={'ok':all(z['ok'] for z in results),'stats':{'nodes':sum(z['stats'].get('nodes',0) for z in results),'disjunctions':len(cuts)},'children':results}
   return ('disj-reach' if result['ok'] else 'open'),result['stats']['nodes'],result
 result=rb.close(M,L,maxnodes)
 return ('reach' if result['ok'] else 'open'),result['stats'].get('nodes',0),result
def worker(args):
 case,m,rs,maxnodes,stage=args
 t=time.monotonic()
 try:
  status,n,result=solve_root(case,m,rs,maxnodes,stage)
 except Exception as e:
  import traceback
  status,n,result='error',0,{'error':repr(e),'trace':traceback.format_exc()[-2000:]}
 return {'case':case,'status':status,'nodes':n,'result':result,'sec':time.monotonic()-t}
def run(m,j,rs,workers,maxnodes,stage,source=None):
 import multiprocessing as mp
 source=source or str(Path(__file__).parent/f'frontier-m{m}-j{j}.json')
 data=json.load(open(source));cases=data['bad'];stats=Counter();out=[];t=time.monotonic()
 with mp.Pool(workers) as P,open(Path(__file__).parent/f'results-{Path(source).stem}-stage{stage}.jsonl','w') as f:
  for k,result in enumerate(P.imap_unordered(worker,[(c,m,rs,maxnodes,stage) for c in cases],chunksize=1),1):
   f.write(json.dumps(result)+'\n');f.flush();stats[result['status']]+=1
   if result['status'] in ('open','error'):out.append(result['case'])
   if k%10==0 or result['status']=='error':
    print('progress',m,j,k,'/',len(cases),dict(stats),'sec',round(time.monotonic()-t,1),flush=True)
    if result['status']=='error':print(result,flush=True)
 print('DONE',m,j,dict(stats),'sec',round(time.monotonic()-t,1),flush=True)
 (Path(__file__).parent/f'next-{Path(source).stem}-stage{stage}.json').write_text(json.dumps({'bad':out,'stats':dict(stats)}))
if __name__=='__main__':
 m,j,rs,workers,maxnodes,stage=map(int,sys.argv[1:7]);run(m,j,rs,workers,maxnodes,stage,sys.argv[7] if len(sys.argv)>7 else None)
