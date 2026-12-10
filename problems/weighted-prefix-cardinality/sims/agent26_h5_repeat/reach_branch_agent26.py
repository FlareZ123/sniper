from exact_residual import *
from gap_pressure_agent26 import random_gap_rows
import sys,time,json,copy
from scipy.sparse import coo_matrix,hstack,vstack
from collections import defaultdict,deque
D=10**14

def gapgraph(base,ws):
 words=[w for w in base if 'a' in w]+ws
 n0=len(words)-len(ws)
 states={};queue=[]
 def state(s):
  if s is None:return -1
  if s==():return -2
  if s not in states:states[s]=len(states);queue.append(s)
  return states[s]
 starts=[]
 for j,w in enumerate(words):
  _,g,r=gapword(w)
  for i,v in enumerate(words[:j]):
   _,h,s=gapword(v)
   t=state(cancel(g,r,h,s))
   if t!=-1:starts.append((i,j,t))
 edges=[]
 for st in queue:
  u=states[st]
  for i,w in enumerate(words):
   t=state(advance(st,w))
   if t!=-1 and t!=u:edges.append((u,i,t))
 return words,n0,states,starts,edges

def bits(mask):
 while mask:
  b=mask&-mask;yield b.bit_length()-1;mask-=b

def closure_masks(n,edgepairs):
 out=[1<<i for i in range(n)]
 for u,v in edgepairs:out[u]|=1<<v
 for k in range(n):
  b=1<<k;z=out[k]
  for i in range(n):
   if out[i]&b:out[i]|=z
 return out

def spread(mask,C):
 out=0
 for k in bits(mask):out|=C[k]
 return out

def prepare_sat_graph(base,ws):
 words,n0,states,starts,edges=gapgraph(base,ws);N=len(states)+1;hit=N-1
 E=[[] for _ in words]
 for u,i,v in edges:E[i].append((u,hit if v==-2 else v))
 start0=0;single=[0]*len(ws);pair=[]
 for i,j,v in starts:
  v=hit if v==-2 else v
  if j<n0:start0|=1<<v
  elif i<n0:single[j-n0]|=1<<v
  else:pair.append((i-n0,j-n0,v))
 E0=[e for es in E[:n0] for e in es]
 C0=closure_masks(N,E0);r0=spread(start0,C0);k0=sum(1<<j for j in range(N) if C0[j]>>hit&1)
 assert r0&k0==0
 R=[];K=[];Cs=[]
 for i in range(len(ws)):
  C=closure_masks(N,E0+E[n0+i]);r=spread(start0|single[i],C);k=sum(1<<j for j in range(N) if C[j]>>hit&1)
  assert r&k==0
  R.append(r);K.append(k);Cs.append(C)
 return words,n0,states,starts,edges,R,K,Cs,C0,r0,k0,E0,E,start0,single,pair

class Model:
 def __init__(self,base,ws,adj,R):
  self.base=base;self.ws=ws;self.n=len(ws);self.adj=adj;self.graph=prepare_sat_graph(base,ws)
  _,n0,states,starts,edges,Reach,Kill,Cs,C0,r0,k0,E0,E,start0,single,pair=self.graph
  N=len(states)+1;hit=N-1;n=self.n
  self.N=N;self.m=n+N-1;self.sc=np.r_[R.sc,np.zeros(N-1,dtype=np.int64)]
  self.rows=[];self.rhs=[];self.tags=[];self.seen=set()
  self.clauses=[];self.cseen=set();self.cnf_index=[[] for _ in range(self.m)]
  for row,b,tag in zip(R.rows,R.rhs,R.tags):self.add({i:int(row[i]) for i in np.flatnonzero(row)},int(b),tag)
  def x(i):return i+1
  def z(s):return n+s+1
  # all direct SP starts and edges. HIT is permanently false.
  for i,j,v in starts:
   if v==-2:out=[]
   else:out=[z(v)]
   if j>=n0:out.append(-x(j-n0))
   if i>=n0:out.append(-x(i-n0))
   self.clause(out)
  for u,i,v in edges:
   out=[-z(u)]
   if i>=n0:out.append(-x(i-n0))
   if v!=-2:out.append(z(v))
   self.clause(out)
  # Saturated one-word implications and all exact incompatibilities.
  for i in range(n):
   for j in bits(adj[i]&((1<<i)-1)):self.clause([-x(i),-x(j)])
   for s in bits(Reach[i]):self.clause([-x(i),z(s)])
   for s in bits(Kill[i]&~(1<<hit)):self.clause([-x(i),-z(s)])
  for s in bits(r0):self.clause([z(s)])
  for s in bits(k0&~(1<<hit)):self.clause([-z(s)])
  # Group candidate reach/kill implications by exact incompatible cliques.
  for s in range(N-1):
   if (r0|k0)>>s&1:continue
   for mode,sets in [('reach',Reach),('kill',Kill)]:
    inds=[i for i,a in enumerate(sets) if a>>s&1]
    for order in [sorted(inds,key=lambda i:-adj[i].bit_count()),sorted(inds,key=lambda i:-score(ws[i]))]:
     for g in greedy_group(order,adj):
      if len(g)>=2:
       assert all(adj[i]>>j&1 for i,j in itertools.combinations(g,2))
       row={i:1 for i in g};row[n+s]=-1 if mode=='reach' else 1
       self.add(row,0 if mode=='reach' else 1,('saturated',mode,s))
  # Saturate transition paths with fixed+one word. Aggregate all words
  # inducing a common implication; clique rows stronger than single guards.
  trans=defaultdict(list)
  for i,C in enumerate(Cs):
   for s in range(N-1):
    if (r0|k0|Kill[i])>>s&1:continue
    for v in bits(C[s]&~C0[s]&~Reach[i]&~(1<<hit)):
     if v!=s and not (k0>>v&1):trans[s,v].append(i)
  for (s,v),inds in trans.items():
   for i in inds:self.clause([-x(i),-z(s),z(v)])
   if len(inds)>1:
    for g in greedy_group(sorted(inds,key=lambda i:-adj[i].bit_count()),adj):
     if len(g)>1:
      assert all(adj[i]>>j&1 for i,j in itertools.combinations(g,2))
      row={i:1 for i in g};row[n+s]=1;row[n+v]=-1;self.add(row,1,('saturated','transition',s,v))
  self.compile()
 def add(self,row,b,tag=''):
  row={int(i):int(a) for i,a in row.items() if a}
  assert all(0<=i<self.m for i in row)
  key=(tuple(sorted(row.items())),int(b))
  if key in self.seen:return False
  self.seen.add(key);self.rows.append(row);self.rhs.append(int(b));self.tags.append(tag);return True
 def clause(self,L):
  L=tuple(sorted(set(L),key=lambda x:(abs(x),x<0)))
  if any(-l in L for l in L):return
  assert all(1<=abs(l)<=self.m for l in L)
  if L in self.cseen:return
  self.cseen.add(L);i=len(self.clauses);self.clauses.append(L)
  for l in L:self.cnf_index[abs(l)-1].append(i)
  self.add({abs(l)-1:(-1 if l>0 else 1) for l in L},sum(l<0 for l in L)-1,('clause',L))
 def compile(self):
  rr=[];cc=[];dd=[];ss=[]
  for k,(row,b) in enumerate(zip(self.rows,self.rhs)):
   s=max([1,abs(b)]+[abs(a) for a in row.values()]);ss.append(s)
   for i,a in row.items():rr.append(k);cc.append(i);dd.append(a/s)
  self.A=coo_matrix((dd,(rr,cc)),shape=(len(self.rows),self.m)).tocsr()
  self.ss=np.array(ss,dtype=float);self.b=np.array(self.rhs)/self.ss
 def propagate(self,fixed):
  f=list(fixed);Q=deque(range(len(self.clauses)))
  while Q:
   L=self.clauses[Q.popleft()];free=[]
   for l in L:
    i=abs(l)-1
    if f[i]==-1:free.append(l)
    elif f[i]==int(l>0):break
   else:
    if not free:return None
    if len(free)==1:
     l=free[0];i=abs(l)-1;f[i]=int(l>0);Q.extend(self.cnf_index[i])
  return f
 def solve(self,fixed,extra=()):
  bounds=[(0,1) if z<0 else (z,z) for z in fixed]
  rows=self.rows;rhs=self.rhs;A=self.A;b=self.b;ss=self.ss
  if extra:
   er=[];ec=[];ed=[];es=[];eb=[];xr=[];xb=[]
   for k,(row,br,tag) in enumerate(extra):
    row={int(i):int(a) for i,a in row.items() if a}
    s=max([1,abs(br)]+[abs(a) for a in row.values()]);es.append(s);eb.append(br/s)
    for i,a in row.items():er.append(k);ec.append(i);ed.append(a/s)
    xr.append(row);xb.append(br)
   A=vstack([A,coo_matrix((ed,(er,ec)),shape=(len(extra),self.m)).tocsr()],format='csr');b=np.r_[b,eb];ss=np.r_[ss,es];rows=rows+xr;rhs=rhs+xb
  res=linprog(-self.sc.astype(float),A_ub=A,b_ub=b,bounds=bounds,method='highs')
  feas=True
  if not res.success:
   assert res.status==2,(res.status,res.message)
   Z=hstack([A,csr_matrix(-np.ones((len(rows),1)))],format='csr')
   res=linprog(np.r_[np.zeros(self.m),1.],A_ub=Z,b_ub=b,bounds=bounds+[(0,None)],method='highs')
   assert res.success,res.message
   feas=False
  lam=[max(0,int(round(-v*D/u))) for v,u in zip(res.ineqlin.marginals,ss)]
  red=[D*int(v) if feas else 0 for v in self.sc];constant=sum(l*int(v) for l,v in zip(lam,rhs))
  for l,row in zip(lam,rows):
   if l:
    for j,v in row.items():red[j]-=l*v
  U=constant+sum(max(0,z) if f<0 else z*f for z,f in zip(red,fixed))
  if not feas:
   assert U<0,('uncertified infeasible',U,res.fun)
  return res,U,red,constant,feas,lam

def build(root,i,ngap=50):
 base,ex,L,numlow=get_branch(root,i);ws,R0=pool(base,ex)
 adj=incompat(base,ws,R0);parts=partitions(ws,adj,N=250);R=constraints(base,ws,adj,parts)
 for _ in range(10):
  res,U,lam,red,c=R.solve()
  if not separate(R,adj,res.x):break
 if ngap:random_gap_rows(R,base,ws,ngap)
 M=Model(base,ws,adj,R)
 return M,L
def main():
 r,i=map(int,sys.argv[1:3]);t=time.monotonic();M,L=build(r,i)
 print('built',r,i,'variables',M.m,'rows',len(M.rows),'clauses',len(M.clauses),'sec',time.monotonic()-t,flush=True)
 f=M.propagate([-1]*M.m);assert f is not None
 res,U,red,c,feas,lam=M.solve(f)
 print('bound',r,i,U/D,'target',L+1,'LP',-res.fun,'feas',feas,'fixed',sum(x>=0 for x in f),'time',time.monotonic()-t,flush=True)

def condition_pressure(M,fixed,extra,scale=10**9):
 """Exact finite dictionary pressure on current candidate box.
 Returns constraints on original x variables; fixed selected words need
 not be subtracted because original base only is charged."""
 ws=[w for w,z in zip(M.ws,fixed) if z!=0]
 rows=[]
 for Dct in [tuple(sorted(M.base+ws)),tuple(sorted(w[::-1] for w in M.base+ws))]:
  a=automaton(Dct)
  for x in [F(2,3)]+[F(i,100) for i in range(45,88,4)]:
   y=certify(a,x)
   budget=1-sum(x**a*y**b for a,b in map(typ,M.base))
   assert budget>=0
   row={i:int(scale*x**typ(w)[0]*y**typ(w)[1]) for i,w in enumerate(M.ws) if fixed[i]!=0}
   rows.append((row,int(scale*budget),('conditional-pressure',str(x),str(y))))
 return rows

def close(M,L,maxnodes=300,trace=None,initial_extra=()):
 stats=Counter();T=(L+1)*D;t0=time.monotonic()
 def report(rec):
  if trace:
   trace.write(json.dumps(rec,separators=(',',':'))+'\n');trace.flush()
 def rec(f,depth,extra=(),nlast=None):
  stats['nodes']+=1;stats['depth']=max(stats['depth'],depth)
  if stats['nodes']>maxnodes:return False
  f=M.propagate(f)
  if f is None:stats['unit']+=1;report({'depth':depth,'unit':True});return True
  nfree=sum(z!=0 for z in f[:M.n])
  if nlast is None:nlast=M.n
  if nfree*5<nlast*4:
   extra=[e for e in extra if e[2][0]!='conditional-pressure']+condition_pressure(M,f,extra);nlast=nfree;stats['reprice']+=1
  res,U,red,c,feas,lam=M.solve(f,extra);delta=U-T
  if not feas or delta<0:
   stats['dual']+=1
   report({'depth':depth,'fixed':[(i,z) for i,z in enumerate(f) if z>=0],'U':str(U),'feasible':feas})
   return True
  fo=[]
  for i,z in enumerate(red):
   if f[i]<0 and abs(z)>delta:
    f[i]=int(z>0);fo.append((i,f[i]))
  if fo:
   stats['forced']+=len(fo);report({'depth':depth,'fix':fo,'U':str(U)})
   return rec(f,depth+1,extra,nlast)
  if all(z<1e-8 or z>1-1e-8 for z in res.x[:M.n]):
   code=M.base+[w for w,z in zip(M.ws,res.x) if z>.5]
   if full_ud(code) and all(v<=1 for (a,b),v in Counter(map(typ,code)).items() if a in getattr(M,"sparse_ranks",(2,3))) and sum(score(w) for w in code if w not in M.base)>L:
    print('WITNESS',code,flush=True);stats['witness']+=1;return False
  n=M.n;Reach=M.graph[5];Kill=M.graph[6];N=M.N
  fr=np.asarray(res.x);free=[i for i in range(M.m) if f[i]<0]
  if not free:raise AssertionError(('integer bound without witness',U/D,L))
  imp=np.zeros((M.m,2),dtype=float)
  for i in range(n):
   if f[i]>=0:continue
   w=score(M.ws[i])*max(fr[i],0.01)
   for s in bits(Reach[i]):imp[n+s,0]+=w
   for s in bits(Kill[i]&~(1<<(N-1))):imp[n+s,1]+=w
   imp[i,1]=sum(score(M.ws[j])*max(fr[j],0.01) for j in bits(M.adj[i]) if f[j]<0)
   imp[i,0]=w
  def priority(i):
   p=max(0.,min(1.,fr[i]))
   return (min(p,1-p)+.015)*(1+min(imp[i,0],imp[i,1])+0.25*max(imp[i,0],imp[i,1]))
  i=max(free,key=priority)
  stats['split']+=1;stats['state_split']+=int(i>=n)
  report({'depth':depth,'branch':i,'U':str(U),'x':float(fr[i]),'fixed':sum(z>=0 for z in f),'pool':nfree})
  if stats['nodes']%20==1:print('node',stats['nodes'],'depth',depth,'bound',U/D,'pool',nfree,'fixed',sum(z>=0 for z in f),'sec',round(time.monotonic()-t0,1),flush=True)
  out=True
  for z in [int(fr[i]>.5),int(fr[i]<=.5)]:
   g=list(f);g[i]=z
   if not rec(g,depth+1,extra,nlast):out=False
   if stats['nodes']>maxnodes:break
  return out
 ok=rec([-1]*M.m,0,list(initial_extra))
 return {'ok':ok,'stats':dict(stats),'seconds':time.monotonic()-t0}

def search_main():
 r,i=map(int,sys.argv[1:3]);maxnodes=int(sys.argv[3]);M,L=build(r,i)
 print('built',r,i,'variables',M.m,'rows',len(M.rows),'clauses',len(M.clauses),flush=True)
 with open(f'r{r}-{i}-reach.jsonl','w') as trace:result=close(M,L,maxnodes,trace)
 print('RESULT',r,i,result,flush=True)

if __name__=='__main__':
 if len(sys.argv)>3:search_main()
 else:main()
