"""Literal SP state search strengthened by exact D* coefficient capacities.
The profile threshold variables are auxiliary: for every genuine subset their
values are the indicators of its integer type multiplicities.
"""
from profile_core import *
from gap_cut import cut_rows
from sp_cut import sp_cuts
from periodic_cut import periodic_cuts
from integer_cut import round_cuts,dual_target_cuts
from itertools import combinations
from scipy.sparse import csr_matrix
import ctypes as ct
dfa_fn=ct.CDLL('./dfa_library.so').dfa_data
dfa_fn.argtypes=[ct.c_int,ct.POINTER(ct.c_int),ct.c_int,ct.c_int,ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64)]
@lru_cache(maxsize=256)
def dfa_data(words):
 words=tuple(int('1'+w,2) for w in words)
 out=(ct.c_uint64*((H+1)*(A+1)))();p=(ct.c_uint64*9)()
 dfa_fn(len(words),(ct.c_int*len(words))(*words),H,A,out,p)
 return np.array(out,dtype=np.int64).reshape(H+1,A+1),tuple(p)
fn=ct.CDLL('./state_graph.so').stgraph
fn.argtypes=[ct.c_int,ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint8),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64),ct.c_int]

def bits(x):
 while x:
  y=x&-x;yield y.bit_length()-1;x^=y

def decode(w):return bin(w)[3:]

def cancel(u,v):
 if u.startswith(v):return u[len(v):]
 if v.startswith(u):return v[len(u):]
 return None

class Engine:
 def __init__(self,base,V):
  self.words=base+V;self.f=len(base);self.n=len(self.words);self.states=[];self.ids={}
  def get(s):
   if s is None:return -1
   if s=='':return -2
   if s not in self.ids:self.ids[s]=len(self.states);self.states.append(s)
   return self.ids[s]
  n=self.n;ini=[-1]*(n*n)
  for i,j in combinations(range(n),2):ini[i*n+j]=ini[j*n+i]=get(cancel(self.words[i],self.words[j]))
  tr=[]
  for s in self.states:
   for w in self.words:tr.append(get(cancel(s,w)))
  self.ns=len(self.states);assert self.ns<=256
  self.ini=(ct.c_int*len(ini))(*ini);self.tr=(ct.c_int*len(tr))(*tr)
  self.rev=[];self.bad=[]
  for w in range(n):
   rev=[0]*self.ns;bad=0
   for s in range(self.ns):
    z=tr[s*n+w]
    if z==-2:bad|=1<<s
    elif z>=0:rev[z]|=1<<s
   self.rev.append(rev);self.bad.append(bad)
 def back(self,F,N):
  words=list(range(self.f))+[self.f+i for i in F]
  for w in words:N|=self.bad[w]
  done=0
  while N&~done:
   Z=N&~done;done|=Z
   for t in bits(Z):
    for w in words:N|=self.rev[w][t]
  return N
 def build(self,F,V,Y,N,pairs=True):
  n=len(V);nb=(n+63)//64;M=4;arr=lambda x:(ct.c_uint64*M)(*[x>>(64*i)&((1<<64)-1) for i in range(M)])
  a=(ct.c_uint64*(n*nb))();ok=(ct.c_uint8*n)();each=(ct.c_uint64*(n*M))();r=arr(0)
  fs=list(range(self.f))+[self.f+i for i in F];vs=[self.f+i for i in V]
  good=fn(self.n,self.ns,self.ini,self.tr,len(fs),(ct.c_int*len(fs))(*fs),n,(ct.c_int*n)(*vs),arr(Y),arr(N),r,ok,each,a,int(pairs))
  if not good:return None
  R=sum(int(r[i])<<(64*i) for i in range(M));rr=[sum(int(each[i*M+j])<<(64*j) for j in range(M)) for i in range(n)]
  J=[i for i,v in enumerate(ok) if v]
  if not pairs:return R,J,rr,None
  adj=[sum(int(a[i*nb+j])<<(64*j) for j in range(nb)) for i in range(n)]
  return R,J,rr,adj

def partition(adj,order,mask=None):
 P=(1<<len(adj))-1 if mask is None else mask
 out=[]
 while P:
  allow=P;G=0
  for i in order:
   if allow>>i&1:G|=1<<i;allow&=~(adj[i]|(1<<i))
  assert G;P^=G;out.append(tuple(bits(G)))
 return out

def addrow(Q,r,b):
 r=tuple(sorted((int(i),int(v)) for i,v in r if v));b=int(b)
 if sum(max(0,v) for i,v in r)<=b:return
 Q[r]=min(b,Q.get(r,b))

def solve_lp(Q,c):
 n=len(c);ri=[];ci=[];va=[];rhs=[];norm=[]
 for k,(r,b) in enumerate(Q.items()):
  z=max(1,abs(b),max((abs(v) for i,v in r),default=1));norm.append(z);rhs.append(b/z)
  for i,v in r:ri.append(k);ci.append(i);va.append(v/z)
  ri.append(k);ci.append(n);va.append(-1.0)
 M=csr_matrix((va,(ri,ci)),shape=(len(Q),n+1))
 res=linprog(np.array([-x for x in c]+[1e7],dtype=float),A_ub=M,b_ub=rhs,bounds=[(0,1)]*n+[(0,None)],method='highs')
 if not res.success:return None,None,None
 red=[D*x for x in c];u=0;lam=[]
 for (r,b),v,s in zip(Q.items(),res.ineqlin.marginals,norm):
  l=max(0,round(-float(v)*D/s));lam.append(l)
  if l:
   u+=l*b
   for i,z in r:red[i]-=l*z
 u+=sum(max(0,x) for x in red)
 global LASTCERT
 LASTCERT=(tuple(Q.items()),tuple(c),tuple(lam),u,tuple(red))
 return res.x[:-1],u,red

# Literal list occupancy: distinct factor lists using fixed words and exactly
# one distinct optional word (possibly repeated) are disjoint families.
def literal_rows(base,V,I=8,B=6):
 data=[(w,w.count('0'),w.count('1'),-1) for w in base]+[(w,w.count('0'),w.count('1'),i) for i,w in enumerate(V)]
 data.sort(key=lambda t:(t[1],t[2]));occ=collections.defaultdict(collections.Counter)
 def visit(w,a,b,s):
  occ[w][s]+=1
  for u,aa,bb,k in data:
   if a+aa>I:break
   if b+bb>B or (s!=-1 and k!=-1 and s!=k):continue
   visit(w+u,a+aa,b+bb,max(s,k))
 visit('',0,0,-1);Q={}
 for c in occ.values():
  b=1-c.pop(-1,0)
  if b<0:return None
  addrow(Q,c.items(),b)
 return Q

class LiteralBranch:
 def __init__(self,base,V,n,caps,counts,pressure,target,limit=500):
  self.base=tuple(map(decode,base));self.V=tuple(map(decode,V));self.n=n;self.caps=caps;self.counts=counts;self.mass,self.bmass=mass_rows(n,pressure);self.target=target;self.limit=limit;self.stat=collections.Counter();self.witness=None
  self.E=Engine(self.base,self.V);self.types=[T.index(info(w)) for w in V];self.cs=[SCORE[i] for i in self.types]
  self.rootrows=literal_rows(self.base,self.V)
  assert self.rootrows is not None
  self.extra=[]
 def profile(self,F,V,adj,Q,cs,conditional=False):
  n=len(V);lo=[0]*len(T)
  for i in F:lo[self.types[i]]+=1
  G=star(self.n,tuple(lo))
  if conditional:
   caps,pressure=dfa_data(tuple(sorted(self.base+tuple(self.V[i] for i in F)+tuple(self.V[i] for i in V))))
   caps=np.minimum(caps,self.caps)
   mass,bmass=mass_rows(self.n,pressure)
  else:caps=self.caps;mass,bmass=self.mass,self.bmass
  rhs=caps-G
  mb=bmass-mass@lo
  if np.min(rhs)<0 or np.min(mb)<0:return None
  powers=[None,G]
  for r in range(2,H//2+2):powers.append(prod(powers[-1],G))
  pools=[[] for _ in T]
  for i,v in enumerate(V):pools[self.types[v]].append(i)
  units=[];q=[]
  for t,P in enumerate(pools):
   if not P:continue
   mask=sum(1<<i for i in P);orders=[P,sorted(P,key=lambda i:adj[i].bit_count())]
   M=min(len(partition(adj,o,mask)) for o in orders)
   M=min(M,self.counts[t]-lo[t]);assert M>=0
   zs=[]
   for h in range(1,M+1):
    i=n+len(units);units.append((t,h));zs.append(i)
    a,b=T[t];z=np.zeros_like(G)
    for r in range(1,H//b+1):z[r*b:,r*a:]+=(h**r-(h-1)**r)*powers[r+1][:H+1-r*b,:A+1-r*a]
    q.append(z.ravel())
   addrow(Q,[(i,1) for i in P]+[(i,-1) for i in zs],0)
   addrow(Q,[(i,-1) for i in P]+[(i,1) for i in zs],0)
   for i,j in zip(zs,zs[1:]):addrow(Q,[(i,-1),(j,1)],0)
  if units:
   M=np.asarray(q,dtype=np.int64).T;B=rhs.ravel();idx=np.flatnonzero(M.sum(axis=1)>B)
   for k in idx:addrow(Q,[(n+i,int(v)) for i,v in enumerate(M[k]) if v],int(B[k]))
  for row,b in zip(mass,mb):addrow(Q,[(i,int(row[self.types[v]])) for i,v in enumerate(V)],int(b))
  return cs+[0]*len(units),units,tuple(lo),caps
 def mixed_cuts(self,Q,x,n,units,lo,caps,maxcuts=16):
  # Reference integer box, exact typewise telescoping omission cuts.
  # P(u)-P(min(u,h)) <= sum_t [P(u)-P(u with t=min(u_t,h_t))].
  # Marginal differences grow in every other count (nonnegative coefficients).
  refs=[];z=x[n:];hs=[0.0]*len(T);mx=[0]*len(T)
  for (t,k),v in zip(units,z):hs[t]+=v;mx[t]=max(mx[t],k)
  refs.append(tuple(min(m,max(0,math.ceil(v-1e-8))) for m,v in zip(mx,hs)))
  for p in (0.8,0.5,0.2):
   ref=[0]*len(T)
   for (t,k),v in zip(units,z):
    if v>=p:ref[t]=max(ref[t],k)
   if tuple(ref) not in refs:refs.append(tuple(ref))
  candidates=[]
  for u in refs:
   if not sum(u):continue
   full=tuple(a+b for a,b in zip(lo,u));P=star(self.n,full);ex=P-caps;I=np.flatnonzero(ex.ravel()>0)
   if not len(I):continue
   d=ex.ravel()[I];q=[];ii=[]
   for j,(t,k) in enumerate(units):
    if k>u[t]:continue
    v=list(full);v[t]=lo[t]+k
    A1=star(self.n,tuple(v));v[t]-=1;A0=star(self.n,tuple(v));q.append(np.minimum(d,(A1-A0).ravel()[I]));ii.append(j)
   if not q:continue
   M=np.asarray(q,dtype=np.int64).T;B=M.sum(axis=1)-d;assert np.min(B)>=0
   violation=M@z[ii]-B
   for j in np.flatnonzero(violation>1e-7):
    row=tuple((n+i,int(v)) for i,v in zip(ii,M[j]) if v);b=int(B[j]);
    if b<Q.get(row,b+1):candidates.append((float(violation[j])/max(1,int(d[j])),row,b))
  for v,row,b in sorted(candidates,reverse=True)[:maxcuts]:addrow(Q,row,b)
 def prepare(self,F,V,Y,N):
  N=self.E.back(F,N);z=self.E.build(F,V,Y,N)
  if z is None:return 'conflict',None
  R,J,rr,adj=z
  if len(J)!=len(V):V=[V[j] for j in J];z=self.E.build(F,V,R,N);assert z is not None;R,J,rr,adj=z;assert len(J)==len(V)
  # Sparse A=1 at each B: remove edges between same rank-one type.
  for i,u in enumerate(V):
   if T[self.types[u]][0]==1:
    for j in range(i):
     if self.types[V[j]]==self.types[u]:adj[i]&=~(1<<j);adj[j]&=~(1<<i)
  for u in F:
   if T[self.types[u]][0]==1 and any(self.types[v]==self.types[u] for v in V):
    return self.prepare(F,[v for v in V if self.types[v]!=self.types[u]],R,N)
  if len(set(self.types[u] for u in F if T[self.types[u]][0]==1))!=sum(T[self.types[u]][0]==1 for u in F):return 'sparse',None
  need=self.target-sum(self.cs[i] for i in F)
  if need<=0:self.witness=tuple(F);return 'witness',None
  if sum(self.cs[i] for i in V)<need:return 'score',None
  n=len(V);cs=[self.cs[i] for i in V];orders=[sorted(range(n),key=lambda i:(-cs[i],adj[i].bit_count())),sorted(range(n),key=lambda i:(adj[i].bit_count(),-cs[i])),list(range(n)),list(reversed(range(n)))];Q={}
  for o in orders:
   part=partition(adj,o)
   if sum(max(cs[i] for i in G) for G in part)<need:return 'color',None
   for G in part:addrow(Q,[(i,1) for i in G],1)
  idx={v:i for i,v in enumerate(V)};ff=set(F)
  for r,b in self.rootrows.items():
   b-=sum(c for i,c in r if i in ff)
   if b<0:return 'literal',None
   addrow(Q,[(idx[i],c) for i,c in r if i in idx],b)
  for G in self.extra:
   b=len(G)-1-sum(i in ff for i in G)
   if b<0:return 'hyperedge',None
   addrow(Q,[(idx[i],1) for i in G if i in idx],b)
  res=self.profile(F,V,adj,Q,cs,conditional=bool(F) or len(V)<0.9*len(self.V))
  if res is None:return 'capacity',None
  c,units,lo,caps=res
  # Pair rows plus clique cuts. All are exact pairwise incompatibility sets.
  for i in range(n):
   for j in bits(((1<<i)-1)&~adj[i]):addrow(Q,[(i,1),(j,1)],1)
  for cut_round in range(30 if not F and not Y and not N else 8):
   x,U,red=solve_lp(Q,c)
   if U is None:return 'failure',None
   if U<D*need:return 'dual',None
   o=sorted(range(n),key=lambda i:(-x[i],adj[i].bit_count()));old=len(Q)
   for shift in range(min(n,10)):
    order=[o[shift]]+o[:shift]+o[shift+1:]
    for G in partition(adj,order):
     if sum(x[i] for i in G)>1+1e-7:addrow(Q,[(i,1) for i in G],1)
   if cut_round<3:
    self.mixed_cuts(Q,x,n,units,lo,caps)
   sp_old=len(Q);sp_cuts(self.E,F,V,R,N,x,Q,tries=16 if not F and not Y and not N else 6);self.stat["hyper_rows"]+=len(Q)-sp_old
   per_old=len(Q);periodic_cuts(self.base+tuple(self.V[i] for i in F),[self.V[i] for i in V],x,Q,patterns=1800 if not F and not Y and not N else 500,maxrows=40);self.stat["periodic_rows"]+=len(Q)-per_old
   gap_old=len(Q);cut_rows(self.base+tuple(self.V[i] for i in F),[self.V[i] for i in V],x,Q,number=16 if not F and not Y and not N else 8)
   self.stat["gap_rows"]+=len(Q)-gap_old
   int_old=len(Q);dual_target_cuts(Q,x,LASTCERT,need);round_cuts(Q,x,limit=32,scan=40 if not F and not Y and not N else 20);self.stat["integer_rows"]+=len(Q)-int_old
   if len(Q)==old:break
  return 'branch',(V,R,N,rr,adj,x,U,red,need)
 def dfs(self,F,V,Y,N,depth=0,ready=None):
  self.stat['nodes']+=1
  if self.stat['nodes']>self.limit:return False
  status,z=ready if ready is not None else self.prepare(F,V,Y,N)
  if status!='branch':self.stat[status]+=1;return status not in ('failure','witness')
  V,R,N,rr,adj,x,U,red,need=z;n=len(V);slack=U-D*need
  inc=[i for i in range(n) if red[i]>slack];exc=[i for i in range(n) if -red[i]>slack]
  if inc or exc:
   self.stat['fix']+=1
   if any(not(adj[i]>>j&1) for i,j in combinations(inc,2)):return True
   A=[V[i] for i in inc];P=[V[i] for i in range(n) if i not in set(inc)|set(exc) and all(adj[j]>>i&1 for j in inc)]
   return self.dfs(F+A,P,R,N,depth+1)
  # Branch on the residual-state bit with strongest balanced loss; both
  # branches are necessary alternatives for the actual SP reachability set.
  wx=[float(x[i])*self.cs[V[i]] for i in range(n)];total=sum(wx);opts=[]
  for s in bits(((1<<self.E.ns)-1)&~(R|N)):
   l0=sum(v for v,r in zip(wx,rr) if r>>s&1)
   if l0<1e-6:continue
   zz=self.E.build(F,V,R|(1<<s),N,pairs=False)
   if zz is None:self.stat['forced_no']+=1;return self.dfs(F,V,R,N|(1<<s),depth+1)
   l1=total-sum(wx[i] for i in zz[1]);opts.append((min(l0,l1)+.08*max(l0,l1),s))
  if opts:
   _,s=max(opts);self.stat['state_split']+=1
   return self.dfs(F,V,R,N|(1<<s),depth+1) and self.dfs(F,V,R|(1<<s),N,depth+1)
  i=max(range(n),key=lambda i:(min(x[i],1-x[i]),self.cs[V[i]],-adj[i].bit_count()));u=V[i];self.stat['word_split']+=1
  return self.dfs(F+[u],[v for j,v in enumerate(V) if j!=i and adj[i]>>j&1],R,N,depth+1) and self.dfs(F,[v for j,v in enumerate(V) if j!=i],R,N,depth+1)
 def solve(self):return self.dfs([],list(range(len(self.V))),0,0)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=756);p.add_argument('--limit',type=int,default=500);p.add_argument('--output',default='literal4.json');p.add_argument('--indices',type=int,nargs='*');a=p.parse_args()
 lines=open('m0s4.txt').readlines();capslines=open('cap4p.txt').readlines();ks=[]
 for k in range(4):ks+= [r[0] for r in json.load(open(f'profile4_{k}.json')) if not r[1]]
 if a.indices:ks=a.indices
 else:ks=ks[a.start:a.end]
 out=[];t0=time.monotonic();stats=collections.Counter()
 for k in ks:
  vals=list(map(int,lines[k].split()));i=vals.index(0);base=vals[:i];V=vals[i+1:]
  q=LiteralBranch(base,V,*get(k,lines,capslines),limit=a.limit);ok=q.solve();stats['closed' if ok else 'open']+=1
  out.append([k,ok,dict(q.stat),q.witness]);
  if len(out)%5==0 or len(out)==1 or not ok:print(k,dict(stats),q.stat,'seconds',round(time.monotonic()-t0,1),flush=True)
  if len(out)%5==0 or not ok:json.dump(out,open(a.output,'w'))
 json.dump(out,open(a.output,'w'));print('FINAL',dict(stats),time.monotonic()-t0)
