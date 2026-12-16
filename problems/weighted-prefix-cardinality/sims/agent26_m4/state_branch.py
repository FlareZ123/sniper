"""Exact branch on residual-state membership, with conditional pair graphs.
Every valid code admits a closed residual set avoiding bad states.
Split on state present/absent (both are exact necessary conditional tests).
m=0 is literal Sardinas-Patterson; m=4 uses modular normalized residuals.
"""
from literal_cover import *
import ctypes as ct

def lp_penalized(rows,cs,B):
 n=len(cs);ri=[];ci=[];va=[];rhs=[];scales=[]
 for k,(r,b) in enumerate(rows.items()):
  s=max(1,abs(b),max((abs(v) for i,v in r),default=1));scales.append(s);rhs.append(b/s)
  for i,v in r:ri.append(k);ci.append(i);va.append(v/s)
  ri.append(k);ci.append(n);va.append(-1.0)
 A=csr_matrix((va,(ri,ci)),shape=(len(rows),n+1))
 for penalty in (10**5,10**8):
  sol=linprog(np.array([-c for c in cs]+[penalty],dtype=float),A_ub=A,b_ub=rhs,bounds=[(0,1)]*n+[(0,None)],method='highs')
  if not sol.success:continue
  lam=[max(0,round(-float(v)*DUAL/s)) for v,s in zip(sol.ineqlin.marginals,scales)]
  red=[DUAL*c for c in cs];U=0
  for (r,b),l in zip(rows.items(),lam):
   if not l:continue
   U+=l*b
   for i,c in r:red[i]-=l*c
  U+=sum(max(0,v) for v in red)
  if U<DUAL*(B+1) or sol.x[-1]<1e-8:return sol.x[:-1],U,lam,red
 return None,None,None,None

libst=ct.CDLL('./state_graph.so');fnst=libst.stgraph
fnst.argtypes=[ct.c_int,ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint8),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64),ct.c_int]
class StateEngine:
 def __init__(self,base,V,o,m=4):
  self.base=tuple(w for w in base if 'a' in w);self.V=V;self.D=DS[o] if m else frozenset();self.words=self.base+V;self.f=len(self.base);self.n=len(self.words);self.N=len(V)
  self.states=[];self.ids={}
  def get(st):
   if st is None:return -1
   if m and st[0]=='end':return -1 if st[1] in self.D else -2
   if not m and st=='':return -2
   if st not in self.ids:self.ids[st]=len(self.states);self.states.append(st)
   return self.ids[st]
  def litcancel(u,v):
   if u.startswith(v):return u[len(v):]
   if v.startswith(u):return v[len(u):]
   return None
  n=self.n;ini=[-1]*(n*n)
  for i,j in combinations(range(n),2):
   if m:
    d,st=initial(self.words[i],self.words[j],m)
    if d in self.D|{0}:ini[i*n+j]=ini[j*n+i]=get(st)
   else:ini[i*n+j]=ini[j*n+i]=get(litcancel(self.words[i],self.words[j]))
  tr=[]
  for st in self.states:
   for w in self.words:tr.append(get(advance(st,w,m) if m else litcancel(st,w)))
  self.ns=len(self.states);assert self.ns<=256
  self.ini=(ct.c_int*len(ini))(*ini);self.tr=(ct.c_int*len(tr))(*tr)
 def build(self,F,V,Y,N,pairs=True):
  n=len(V);nb=(n+63)//64;M=4;arr=lambda x:(ct.c_uint64*M)(*[x>>(64*i)&((1<<64)-1) for i in range(M)])
  a=(ct.c_uint64*(n*nb))();ok=(ct.c_uint8*n)();each=(ct.c_uint64*(n*M))();r=arr(0)
  fs=list(range(self.f))+[self.f+i for i in F];vs=[self.f+i for i in V]
  good=fnst(self.n,self.ns,self.ini,self.tr,len(fs),(ct.c_int*len(fs))(*fs),n,(ct.c_int*n)(*vs),arr(Y),arr(N),r,ok,each,a,int(pairs))
  if not good:return None
  R=sum(int(r[i])<<(64*i) for i in range(M));rr=[sum(int(each[i*M+j])<<(64*j) for j in range(M)) for i in range(n)]
  J=[i for i,v in enumerate(ok) if v]
  if not pairs:return R,J,rr,None
  adj=[sum(int(a[i*nb+j])<<(64*j) for j in range(nb)) for i in range(n)]
  return R,J,rr,adj

class StateBranch:
 def __init__(self,base,V,o,B,rows,adj,cs,m=4):
  self.base=base;self.V=V;self.o=o;self.B=B;self.rows=rows;self.adj=adj;self.cs=cs;self.E=StateEngine(base,V,o,m);self.stat=Counter();self.rootadj=adj
 def prepare(self,F,V,Y,N,rows):
  z=self.E.build(F,V,Y,N)
  if z is None:return 'conflict',None
  R,J,rr,adj=z
  if len(J)!=len(V):V=[V[j] for j in J];z=self.E.build(F,V,R,N);assert z is not None;R,J,rr,adj=z;assert len(J)==len(V)
  if sum(self.cs[i] for i in F)+sum(self.cs[i] for i in V)<=self.B:return 'score',None
  idx={v:i for i,v in enumerate(V)};ff=set(F);Q={}
  for r,b in rows.items():
   b-=sum(c for i,c in r if i in ff)
   row=tuple((idx[i],c) for i,c in r if i in idx)
   if b<0 and all(c>=0 for i,c in row):return 'capacity',None
   if sum(max(0,c) for i,c in row)>b:Q[row]=min(b,Q.get(row,b))
  n=len(V);cs=[self.cs[i] for i in V]
  for i,u in enumerate(V):
   for j in range(i):
    if not(self.rootadj[u]>>V[j]&1):adj[i]&=~(1<<j);adj[j]&=~(1<<i)
  for i in range(n):
   for j in bits(((1<<i)-1)&~adj[i]):Q[((j,1),(i,1))]=1
  for r in greedy_clique_rows(adj,n,cs):Q[r]=min(1,Q.get(r,1))
  C=sorted(range(n),key=lambda i:(-cs[i],adj[i].bit_count()));P=(1<<n)-1;upper=sum(self.cs[i] for i in F)
  while P:
   G=0;allow=P;v=0
   for i in C:
    if allow>>i&1:G|=1<<i;allow&=~(adj[i]|(1<<i));v=max(v,cs[i])
   P^=G;upper+=v
  if upper<=self.B:return 'color',None
  B=self.B-sum(self.cs[i] for i in F)
  if not n:return 'failure',None
  x,U,lam,red=lp_penalized(Q,cs,B)
  if U is None:return 'failure',None
  if U<DUAL*(B+1):return 'dual',None
  for _ in range(2):
   if not clique_cut(Q,adj,x):break
   x,U,lam,red=lp_penalized(Q,cs,B)
   if U is None:return 'failure',None
   if U<DUAL*(B+1):return 'dual',None
  return 'branch',(V,R,rr,adj,Q,x,U,red)
 def dfs(self,F,V,Y,N,rows,limit,depth=0,ready=None):
  self.stat['nodes']+=1
  if self.stat['nodes']>limit:return False
  status,z=ready if ready is not None else self.prepare(F,V,Y,N,rows)
  if status!='branch':self.stat[status]+=1;return status!='failure'
  V,R,rr,adj,Q,x,U,red=z;n=len(V);Y=R
  B=self.B-sum(self.cs[i] for i in F);slack=U-DUAL*(B+1)
  inc=[i for i,r in enumerate(red) if r>slack];exc=[i for i,r in enumerate(red) if r< -slack]
  if inc or exc:
   self.stat['fix']+=1
   if any(not(adj[i]>>j&1) for i,j in combinations(inc,2)):return True
   A=[V[i] for i in inc];P=[V[i] for i in range(n) if i not in set(inc)|set(exc) and all(adj[j]>>i&1 for j in inc)]
   return self.dfs(F+A,P,Y,N,rows,limit,depth+1)
  unknown=((1<<self.E.ns)-1)&~(Y|N);order=[]
  wx=np.array(x)*np.array([self.cs[i] for i in V]);total=sum(wx)
  for s in bits(unknown):
   loss0=sum(v for v,r in zip(wx,rr) if r>>s&1)
   zz=self.E.build(F,V,Y|(1<<s),N,pairs=False)
   if zz is None:
    self.stat['forced_no']+=1;return self.dfs(F,V,Y,N|(1<<s),rows,limit,depth+1)
   loss1=total-sum(wx[i] for i in zz[1])
   if max(loss0,loss1)>1e-5:order.append((min(loss0,loss1)+.08*max(loss0,loss1),s,loss0,loss1))
  best=None
  for score,s,l0,l1 in sorted(order,reverse=True)[:3]:
   A=self.prepare(F,V,Y,N|(1<<s),rows);B1=self.prepare(F,V,Y|(1<<s),N,rows)
   if A[0]!='branch' and A[0]!='failure' and B1[0]!='branch' and B1[0]!='failure':self.stat['state_both']+=1;return True
   u=lambda a: a[1][6] if a[0]=='branch' else U+DUAL if a[0]=='failure' else -DUAL
   priority=max(u(A),u(B1))+.1*min(u(A),u(B1))
   if best is None or priority<best[0]:best=(priority,s,A,B1)
  if best is not None:
   _,s,A,B1=best;self.stat['state_split']+=1
   if depth<2:print('STATE',depth,s,self.E.states[s],A[0],B1[0],U/DUAL,flush=True)
   if not self.dfs(F,V,Y,N|(1<<s),rows,limit,depth+1,A):return False
   return self.dfs(F,V,Y|(1<<s),N,rows,limit,depth+1,B1)
  f=[i for i,v in enumerate(x) if 1e-6<v<1-1e-6]
  if not f:f=[i for i,v in enumerate(x) if v>0.5]
  if not f:self.stat['unresolved']+=1;return False
  i=max(f,key=lambda i:(min(x[i],1-x[i]),self.cs[V[i]],-adj[i].bit_count()));u=V[i];self.stat['word_split']+=1
  P=[v for j,v in enumerate(V) if j!=i and adj[i]>>j&1]
  if not self.dfs(F+[u],P,Y,N,rows,limit,depth+1):return False
  return self.dfs(F,[v for j,v in enumerate(V) if j!=i],Y,N,rows,limit,depth+1)
 def solve(self,limit=500):return self.dfs([],list(range(len(self.V))),0,0,self.rows,limit)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('indices',nargs='+',type=int);p.add_argument('--limit',type=int,default=300);p.add_argument('--out',default='state.json');a=p.parse_args();out=[]
 for k in a.indices:
  t=time.monotonic();base,V,o,B=load(k);s,z=lit_system(base,V,o,B,rounds=20)
  if s=='branch':
   V,adj,rows,lam,red,U,cs,x,stat=z;solver=StateBranch(base,V,o,B,rows,adj,cs);ok=solver.solve(a.limit);st=dict(solver.stat)
  else:ok=s in ('dual','phase');st={s:1}
  v={'k':k,'closed':ok,'stats':st,'secs':round(time.monotonic()-t,3)};out.append(v);print(v,flush=True);pathlib.Path(a.out).write_text(json.dumps(out))
