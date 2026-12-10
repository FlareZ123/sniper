"""Generic sparse-rank strict-tail search using literal SP state branching.
No phase orientation is required; pure markers are included in literal SP.
"""
from markerfree import *
from phase_profile import core_profile,literal_caps
from collections import Counter

class StateEngineLiteral(StateEngine):
 def __init__(self,base,V):
  self.base=base;self.V=V;self.words=base+V;self.f=len(base);self.n=len(self.words);self.N=len(V)
  self.states=[];self.ids={}
  def get(s):
   if s is None:return -1
   if s=='':return -2
   if s not in self.ids:self.ids[s]=len(self.states);self.states.append(s)
   return self.ids[s]
  def cancel(u,v):
   if u.startswith(v):return u[len(v):]
   if v.startswith(u):return v[len(u):]
   return None
  n=self.n;ini=[-1]*(n*n)
  for i,j in combinations(range(n),2):ini[i*n+j]=ini[j*n+i]=get(cancel(self.words[i],self.words[j]))
  tr=[]
  for s in self.states:
   for w in self.words:tr.append(get(cancel(s,w)))
  self.ns=len(self.states);assert self.ns<=1024
  self.ini=(ct.c_int*len(ini))(*ini);self.tr=(ct.c_int*len(tr))(*tr)
  self.M=4 if self.ns<=256 else 16
  self.fn=fnst if self.M==4 else ct.CDLL('./state_graph_big.so').stgraph
  self.fn.argtypes=fnst.argtypes
  self.rev=[];self.bad=[]
  for w in range(n):
   rev=[0]*self.ns;bad=0
   for s in range(self.ns):
    t=tr[s*n+w]
    if t==-2:bad|=1<<s
    elif t>=0:rev[t]|=1<<s
   self.rev.append(rev);self.bad.append(bad)
 def backward(self,F,N):
  words=list(range(self.f))+[self.f+i for i in F]
  for w in words:N|=self.bad[w]
  seen=0
  while N&~seen:
   Z=N&~seen;seen|=Z
   for t in bits(Z):
    for w in words:N|=self.rev[w][t]
  return N
 def build(self,F,V,Y,N,pairs=True):
  n=len(V);nb=(n+63)//64;M=self.M;arr=lambda x:(ct.c_uint64*M)(*[x>>(64*i)&((1<<64)-1) for i in range(M)])
  a=(ct.c_uint64*(n*nb))();ok=(ct.c_uint8*n)();each=(ct.c_uint64*(n*M))();r=arr(0)
  fs=list(range(self.f))+[self.f+i for i in F];vs=[self.f+i for i in V]
  good=self.fn(self.n,self.ns,self.ini,self.tr,len(fs),(ct.c_int*len(fs))(*fs),n,(ct.c_int*n)(*vs),arr(Y),arr(N),r,ok,each,a,int(pairs))
  if not good:return None
  R=sum(int(r[i])<<(64*i) for i in range(M));rr=[sum(int(each[i*M+j])<<(64*j) for j in range(M)) for i in range(n)]
  J=[i for i,v in enumerate(ok) if v]
  if not pairs:return R,J,rr,None
  adj=[sum(int(a[i*nb+j])<<(64*j) for j in range(nb)) for i in range(n)]
  return R,J,rr,adj

class GenericBranch(StateBranch):
 def __init__(self,base,V,B,rows,adj,cs):
  self.base=base;self.V=V;self.B=B;self.rows=rows;self.adj=adj;self.cs=cs;self.E=StateEngineLiteral(base,V);self.stat=Counter();self.rootadj=adj

 def dfs(self,F,V,Y,N,rows,limit,depth=0,ready=None):
  M=self.E.backward(F,N);self.stat['backward_states']+=(M&~N).bit_count()
  return super().dfs(F,V,Y,M,rows,limit,depth,ready)
 def prepare(self,F,V,Y,N,rows):
  N=self.E.backward(F,N)
  s,z=super().prepare(F,V,Y,N,rows)
  if s!='branch':return s,z
  V,R,rr,adj,Q,x,U,red=z
  # Recompute pressure in the conditional finite dictionary. Exact rows, no
  # numerical infeasibility is treated as an exclusion. The root rows remain.
  if len(V)>0 and (F or len(V)<0.85*len(self.V)):
   base=self.base+tuple(self.V[i] for i in F);pool=tuple(self.V[i] for i in V)
   n=0
   for r,b in finite_rows(base,pool):
    if sum(c*x[i] for i,c in r)>b+1e-4 and b<Q.get(r,b+1):Q[r]=b;n+=1
   if n:
    self.stat['adaptive_rows']+=n;B=self.B-sum(self.cs[i] for i in F)
    x1,U1,lam1,red1=lp_penalized(Q,[self.cs[i] for i in V],B)
    if U1 is not None:
     if U1<DUAL*(B+1):return 'adaptive_dual',None
     if U1<U:x,U,red=x1,U1,red1
  return 'branch',(V,R,rr,adj,Q,x,U,red)

def spgraph_rs(base,V,rs):
 n=len(V);nb=(n+63)//64;a=(ct.c_uint64*(n*nb))();ok=(ct.c_uint8*n)()
 success=graph(len(base),(ct.c_int*len(base))(*base),n,(ct.c_int*n)(*V),rs,a,ok)
 if not success:return None,None
 return [sum(int(a[i*nb+k])<<(64*k) for k in range(nb)) for i in range(n)],list(ok)

def norm_occ(base,V,m,I=8,T=6):
 pos=[(w,*info(w),-1) for w in base if 'a' in w]+[(w,*info(w),i) for i,w in enumerate(V)];pos.sort(key=lambda t:(t[1],t[2]));occ=defaultdict(lambda:defaultdict(Counter))
 def visit(core,a,b,l,r,s):
  occ[core][(l%m)*m+((-r)%m)][s]+=1
  for w,aa,bb,ll,rr,k in pos:
   if a+aa>I:break
   if s!=-1 and k!=-1 and s!=k:continue
   bb0=bb-ll-rr
   for gap in range(r+ll,T-b-bb0+1,m):visit(core+'b'*gap+w.strip('b'),a+aa,b+gap+bb0,l,rr,max(s,k))
 for w,a,b,l,r,k in pos:
  if b-l-r<=T:visit(w.strip('b'),a,b-l-r,l,r,k)
 rows={}
 def row(c,cap):
  b=cap-c.pop(-1,0)
  if b<0:return False
  if sum(c.values())<=b:return True
  r=tuple(sorted(c.items()));rows[r]=min(b,rows.get(r,b));return True
 for core,slots in occ.items():
  c=Counter()
  for z in slots.values():c.update(z)
  if not row(c,m):return None
  for z in slots.values():
   if not row(z,1):return None
 return rows

class RepeatGeneric(RepeatPhase):
 def __init__(self,base,V,m,I=10,T=7):
  self.base=Counter(info(w) for w in base);self.V=V;self.m=m;self.I=I;self.T=T
  R,profiles=core_profile(tuple(sorted(base+V)),m,I,T);self.R=R;self.caps=[]
  masks=[(1<<(R*R))-1]+([1<<k for k in range(R*R)] if m else [])
  for mask in masks:
   full=mask==(1<<(R*R))-1;cap=np.zeros((I+1,T+1),dtype=object)
   for a in range(1,I+1):
    for t in range(T+1):cap[a,t]=sum(c*((min(m,z.bit_count()) if m else z.bit_count()) if full else int(bool(z&mask))) for z,c in profiles[a][t].items())
   self.caps.append((mask,cap))
  self.litcap=literal_caps(tuple(sorted(base+V)),I,T);self.types=defaultdict(list);self.signatures=defaultdict(list)
  for i,w in enumerate(V):
   v=info(w);self.types[v[:2]].append(i);self.signatures[v].append(i)
  self.fixedG=self.G(None,0);self.fixedO=self.O(None,0)

def generic_root(base,V,m,j,S,rs,strict,limit=500,strong=True):
 B=g(j,S)-strict-sum(cost(*info(w)[:2],j,S) for w in base)
 y=certify(automaton(tuple(w for w in base if info(w)[1]==1 and 'a' in w)),F(2,3))
 # For m=1, b itself is part of the one-b superdictionary; retain it.
 if m==1:y=certify(automaton(tuple(w for w in base if info(w)[1]==1)),F(2,3))
 if F(g(j,S))-3**S*F(3,2)**j*F(1,3)/y>strict-1:return 'cutoff',{}
 if B<0:return 'witness',{'B':B}
 cs=[cost(*info(w)[:2],j,S) for w in V]
 if sum(cs)<=B:return 'direct',{'B':B}
 adj,ok=spgraph_rs([enc(w) for w in base],[enc(w) for w in V],rs);assert adj is not None
 if not all(ok):
  V=tuple(w for w,k in zip(V,ok) if k);cs=[cost(*info(w)[:2],j,S) for w in V];adj,ok=spgraph_rs([enc(w) for w in base],[enc(w) for w in V],rs);assert all(ok)
 n=len(V)
 if sum(cs)<=B:return 'direct',{'B':B}
 for order in [sorted(range(n),key=lambda i:(-cs[i],adj[i].bit_count())),sorted(range(n),key=lambda i:(adj[i].bit_count(),-cs[i])),list(range(n)),list(reversed(range(n)))]:
  if simple_color(adj,cs,order)<=B:return 'color',{'B':B}
 rows={r:1 for r in greedy_clique_rows(adj,n,cs)}
 aut=automaton(tuple(w for w in base if info(w)[1]==1))
 for x in XS[:19]:
  y=certify(aut,x);b=int(P*(1-sum(x**info(w)[0]*y**info(w)[1] for w in base)));assert b>=0
  r=tuple((i,int(P*x**info(w)[0]*y**info(w)[1])) for i,w in enumerate(V));rows[r]=min(b,rows.get(r,b))
 if m:
  C=defaultdict(list)
  for i,w in enumerate(V):C[w.strip('b')].append((i,1))
  for r in C.values():
   r=tuple(r)
   if len(r)>m:rows[r]=min(m,rows.get(r,m))
 sol,lam,red,U=lp(rows,cs)
 if U is None:return 'failure',{}
 if U<DUAL*(B+1):return 'dual',{'B':B,'U':U}
 for r,b in finite_rows(base,V):rows[r]=min(b,rows.get(r,b))
 for i in range(n):
  for k in bits(((1<<i)-1)&~adj[i]):rows[((k,1),(i,1))]=1
 Q=literal_occ(base,V,I=8,T=6)
 if Q is None:return 'collision',{}
 if m:
  R=norm_occ(base,V,m)
  if R is None:return 'collision',{}
  for r,b in R.items():Q[r]=min(b,Q.get(r,b))
 for r,b in Q.items():rows[r]=min(b,rows.get(r,b))
 sol,lam,red,U=lp(rows,cs)
 if U is None:return 'failure',{}
 if U<DUAL*(B+1):return 'dual',{'B':B,'U':U}
 for _ in range(3):
  if not clique_cut(rows,adj,sol.x):break
  sol,lam,red,U=lp(rows,cs)
  if U is None:return 'failure',{}
  if U<DUAL*(B+1):return 'dual',{'B':B,'U':U}
 if strong:
  rp=RepeatGeneric(base,V,m,10,7);rp.add(rows);mix=MixedCover(rp)
  for k in range(5):
   sol,lam,red,U=lp(rows,cs)
   if U is None:rp.close();return 'failure',{}
   if U<DUAL*(B+1):rp.close();return 'dual',{'B':B,'U':U}
   if not(rp.add(rows,sol.x)+mix.add(rows,sol.x)+clique_cut(rows,adj,sol.x)):break
  rp.close()
 q=GenericBranch(base,V,B,rows,adj,cs);ok=q.solve(limit)
 return ('state' if ok else 'open'),{'B':B,'U':U,'stats':dict(q.stat)}

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--m',type=int,required=True);p.add_argument('--j',type=int,default=4);p.add_argument('--S',type=int,required=True);p.add_argument('--rs',type=int,default=2);p.add_argument('--strict',type=int,default=1);p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int,default=1000000);p.add_argument('--limit',type=int,default=500);p.add_argument('--out',required=True);p.add_argument('--indices',nargs='*',type=int);p.add_argument('--weak',action='store_true');a=p.parse_args();out=[];stat=Counter();t=time.monotonic()
 with open(f'm{a.m}j{a.j}s{a.S}.txt') as f:lines=f.readlines()
 for k in (a.indices if a.indices else range(a.start,min(len(lines),a.end))):
  v=list(map(int,lines[k].split()));i=v.index(0);base=tuple(map(decode,v[:i]));V=tuple(map(decode,v[i+1:]));tt=time.monotonic()
  s,z=generic_root(base,V,a.m,a.j,a.S,a.rs,a.strict,a.limit,not a.weak);stat[s]+=1;out.append({'k':k,'kind':s,**z,'secs':round(time.monotonic()-tt,3)})
  if s in ('open','witness','failure') or k%50==0:print(k,s,z,dict(stat),'secs',round(time.monotonic()-t,1),flush=True)
  if k%10==0 or s in ('open','witness','failure'):pathlib.Path(a.out).write_text(json.dumps(out))
 pathlib.Path(a.out).write_text(json.dumps(out));print('FINAL',dict(stat),len(out),round(time.monotonic()-t,1),flush=True)
