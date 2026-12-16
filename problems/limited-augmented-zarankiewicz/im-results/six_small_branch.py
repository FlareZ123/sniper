"""Exact adaptive row-type branch proof for maximal six-column bases.
All leaf LP duals (including phase-I infeasibility) checked with integers.
Run with assertions enabled, after six_small_bases.py and six_small_binary_lp.py.
"""
from itertools import combinations, permutations
from collections import Counter, defaultdict
from fractions import Fraction as Q
from pathlib import Path
import numpy as np, math, sys, json, time
from scipy.sparse import coo_matrix, csr_matrix, vstack, hstack
from scipy.optimize import linprog
import networkx as nx
N=6
T=[sum(1<<j for j in c) for c in combinations(range(N),3)];P=[sum(1<<j for j in c) for c in combinations(range(N),2)]
TI={t:i for i,t in enumerate(T)}
COL={s:tuple(j for j in range(N) if s>>j&1) for s in range(1,1<<N)}

def check(base,edges,n=6):
 m=len(base);occ=list(base);seen=set()
 for a,b in edges:
  assert a!=b
  for e in (a,b):
   i,j=divmod(e,n);assert 0<=i<m and e not in seen and not(occ[i]>>j&1);seen.add(e);occ[i]|=1<<j
 for a,b in edges:
  i,j=divmod(a,n);p,q=divmod(b,n)
  if i!=p and j!=q:assert not(occ[i]>>q&1 and occ[p]>>j&1)
  for k in range(m):
   if k in (i,p):continue
   for l in range(n):
    if l in (j,q):continue
    assert not all(occ[r]>>c&1 for r,c in [(k,l),(k,j),(k,q),(i,l),(p,l)])
 return True

class Solver:
 def __init__(self,B,target,tag):
  self.B=tuple(B);self.m=len(B);self.target=target;self.tag=tag;self.bc=Counter(B)
  H=[p for p in P if not any(p&b==p for b in B)];assert len(H)<=1;self.H=H[0] if H else 0
  self.TT=T+([self.H] if self.H else []);self.req={s:tuple(i for i,t in enumerate(self.TT) if t&s==t) for s in COL}
  self.X=[(b,s) for b in sorted(self.bc) for s in COL if b&s==b]
  self.EP=sorted(set((s,j) for b,s in self.X for j in COL[s] if not b>>j&1))
  self.Y=[]
  for i,(S,j) in enumerate(self.EP):
   for R,q in self.EP[i:]:
    req=[]
    if S==R and j!=q:
     if not any(b&S==b and not (b>>j&1 or b>>q&1) for b in self.bc):continue
     for l in COL[S]:
      if l not in (j,q):req.append((TI[(1<<j)|(1<<q)|(1<<l)],1))
    elif j==q:
     C=S&R
     if C==1<<j:
      if S==R:continue
     elif self.H and C==self.H:req.append((len(T),2))
     else:continue
    else:
     if S>>q&1 and R>>j&1:continue
     for l in COL.get(S&R,()):
      if l in (j,q):continue
      t=(1<<j)|(1<<q)|(1<<l);req.append((TI[t],int(t&S==t or t&R==t)))
    self.Y.append((S,j,R,q,tuple(req)))
  self.perms=[]
  for p in permutations(range(N)):
   perm=lambda s:sum(1<<p[j] for j in COL[s])
   if Counter(perm(b) for b in B)!=self.bc:continue
   self.perms.append(tuple(TI[perm(t)] for t in T)+((len(T),) if self.H else ()))
  self.start=time.time();self.nodes=0;self.leaves=0;self.maxdepth=0;self.seen=set()
  self.out=open(f'filtered-{tag}.jsonl','w',buffering=1)
 def canonical(self,L,U):
  return min((tuple(L[j] for j in p),tuple(U[j] for j in p)) for p in self.perms)
 def build(self,L,U,lo,hi):
  X=[(b,s) for b,s in self.X if all(U[i]>0 for i in self.req[s])]
  ep=set((s,j) for b,s in X for j in COL[s] if not b>>j&1)
  Y=[(S,j,R,q,req) for S,j,R,q,req in self.Y if (S,j) in ep and (R,q) in ep and all(L[i]<=lim for i,lim in req)]
  while True:
   deg=set((S,j) for S,j,R,q,_ in Y)|set((R,q) for S,j,R,q,_ in Y)
   XX=[(b,s) for b,s in X if all((s,j) in deg for j in COL[s] if not b>>j&1)]
   if len(XX)==len(X):break
   X=XX;ep=set((s,j) for b,s in X for j in COL[s] if not b>>j&1)
   Y=[(S,j,R,q,req) for S,j,R,q,req in Y if (S,j) in ep and (R,q) in ep]
  ep=sorted(ep);eq=[('ep',s,j) for s,j in ep]+[('base',b) for b in sorted(self.bc)]
  en={q:i for i,q in enumerate(eq)};be=[0]*len(ep)+[self.bc[b] for b in sorted(self.bc)]
  ineq=[('upper',i) for i in range(len(L)) if U[i]<self.m]+[('lower',i) for i in range(len(L)) if L[i]>0]
  rhs=[U[i] for i in range(len(L)) if U[i]<self.m]+[-L[i] for i in range(len(L)) if L[i]>0];un={q:i for i,q in enumerate(ineq)}
  names=[];E=[];V=[];c=[];reql=[];occ=[]
  for b,s in X:
   name=('x',b,s);e={en['ep',s,j]:-1 for j in COL[s] if not b>>j&1};e[en['base',b]]=1
   v={un['upper',i]:1 for i in self.req[s] if ('upper',i) in un};v.update({un['lower',i]:-1 for i in self.req[s] if ('lower',i) in un})
   names.append(name);E.append(e);V.append(v);c.append(0);reql.append(());occ.append(self.req[s])
  for S,j,R,q,req in Y:
   name=('y',S,j,R,q);a=en['ep',S,j];b=en['ep',R,q];e={a:1,b:1} if a!=b else {a:2}
   names.append(name);E.append(e);V.append({});c.append(1);reql.append(req);occ.append(())
  ix={n:i for i,n in enumerate(names)}
  if any(v>0 and name not in ix for name,v in lo.items()):return None
  for name,k in sorted(lo.items()):
   if name in ix:
    V[ix[name]][len(rhs)]=-1;rhs.append(-k)
  for name,k in sorted(hi.items()):
   if name in ix:
    V[ix[name]][len(rhs)]=1;rhs.append(k)
  for a,name in enumerate(names):
   if name[0]!='y':continue
   _,S,j,R,q=name
   if S!=R or j==q:continue
   r=len(rhs);rhs.append(0);V[a][r]=1
   for b in self.bc:
    ix0=ix.get(('x',b,S))
    if ix0 is not None and not (b>>j&1 or b>>q&1):V[ix0][r]=-1
  def mat(L,rows):
   ii=[];jj=[];vv=[]
   for j,d in enumerate(L):
    for i,a in d.items():ii.append(i);jj.append(j);vv.append(a)
   return coo_matrix((vv,(ii,jj)),shape=(rows,len(names)),dtype=float).tocsc()
  return names,E,V,np.array(c),reql,occ,be,rhs,mat(E,len(be)),mat(V,len(rhs))
 def dual(self,M,cc,rhs,v):
  y=[Q(float(-a)).limit_denominator(10000000) for a in v];D=math.lcm(*(a.denominator for a in y));Y=[a.numerator*(D//a.denominator) for a in y]
  for j,c in enumerate(cc):
   a=sum(Y[i]*int(x) for i,x in zip(M.indices[M.indptr[j]:M.indptr[j+1]],M.data[M.indptr[j]:M.indptr[j+1]]));assert a>=int(c)*D,(j,a,int(c)*D)
  return Q(sum(a*int(b) for a,b in zip(Y,rhs)),D),[str(a) for a in y]
 def lp(self,data):
  names,E,V,c,req,occ,b,d,A,B=data
  if len(c)==0:return None,['no-vars'],None
  r=linprog(-c,A_ub=B if d else None,b_ub=d if d else None,A_eq=A,b_eq=b,bounds=(0,None),method='highs')
  if r.status==2:
   M=vstack([A,-A,B]).tocsc();rhs=[*b,*[-x for x in b],*d];M=hstack([M,csr_matrix(-np.ones((len(rhs),1)))]).tocsc();cc=[0]*len(c)+[-1]
   s=linprog(-np.array(cc),A_ub=M,b_ub=rhs,bounds=(0,None),method='highs');assert s.success,s.message
   bd,ce=self.dual(M,cc,rhs,s.ineqlin.marginals);assert all(Q(v)>=0 for v in ce);assert bd<0,(bd,s.fun)
   return None,['infeas',str(bd),ce],None
  assert r.success,r.message
  if -r.fun<self.target-1e-8:
   M=vstack([A,B]).tocsc();rhs=b+d;bd,ce=self.dual(M,c,rhs,list(r.eqlin.marginals)+list(r.ineqlin.marginals))
   assert all(Q(v)>=0 for v in ce[len(b):]);assert bd<self.target,(bd,r.fun)
   return bd,['dual',str(bd),ce],None
  return -r.fun,None,r.x
 def actual(self,names,x):
  base=[];rows=[]
  for name,w in zip(names,x):
   if name[0]!='x':continue
   if abs(w-round(w))>1e-7:return None
   _,b,s=name;base.extend([b]*round(w));rows.extend([s]*round(w))
  assert Counter(base)==self.bc
  holes=[i*6+j for i,(b,s) in enumerate(zip(base,rows)) for j in COL[s] if not b>>j&1];g=nx.Graph();g.add_nodes_from(holes)
  for a,b in combinations(holes,2):
   i,j=divmod(a,6);p,q=divmod(b,6)
   if i!=p and j!=q and rows[i]>>q&1 and rows[p]>>j&1:continue
   if any(all(rows[r]>>c&1 for r,c in [(k,l),(k,j),(k,q),(i,l),(p,l)]) for k in range(self.m) if k not in (i,p) for l in range(6) if l not in (j,q)):continue
   g.add_edge(a,b)
  match=sorted(nx.max_weight_matching(g,maxcardinality=True));check(base,match)
  if len(match)>=self.target:
   w=dict(m=self.m,base=base,edges=match);print('FOUND',self.tag,len(match),w,flush=True);Path(f'fixed-witness-{self.tag}.json').write_text(json.dumps(w));raise RuntimeError('Witness above target')
  return len(match)
 def go(self,L,U,lo,hi,depth=0):
  assert all(a<=b for a,b in zip(L,U))
  if not lo and not hi:
   L,U=self.canonical(L,U)
   if (L,U) in self.seen:return
   self.seen.add((L,U))
  self.nodes+=1;self.maxdepth=max(self.maxdepth,depth)
  v=ALL
  for i in range(len(T)):
   if L[i]>=2:v &= HAS[i]
   elif U[i]<=1:v &= ALL^HAS[i]
   if not v:break
  if not v:
   self.leaves+=1;self.out.write(json.dumps(['leaf',L,U,sorted(lo.items()),sorted(hi.items()),['binary-filter']])+'\n');return
  LL=list(L);UU=list(U)
  for i in range(len(T)):
   if LL[i]<2<=UU[i]:
    if not v&HAS[i]:UU[i]=1
    elif not v&(ALL^HAS[i]):LL[i]=2
  if tuple(LL)!=L or tuple(UU)!=U:
   self.out.write(json.dumps(['force',L,U,sorted(lo.items()),sorted(hi.items()),LL,UU])+'\n');self.go(tuple(LL),tuple(UU),lo,hi,depth+1);return
  data=self.build(L,U,lo,hi)
  if data is None:res=(None,['removed'],None)
  else:res=self.lp(data)
  val,cert,x=res
  if self.nodes%100==0 or self.nodes==1:print(self.tag,'nodes',self.nodes,'leaves',self.leaves,'depth',depth,'maxdepth',self.maxdepth,'val',val,'time',round(time.time()-self.start),flush=True)
  state=[L,U,sorted(lo.items()),sorted(hi.items())]
  if cert is not None:
   self.leaves+=1;self.out.write(json.dumps(['leaf',*state,cert])+'\n');return
  names,E,V,c,req,occ,b,d,A,B=data
  nocc=np.zeros(len(L));score=defaultdict(float)
  for w,oc in zip(x,occ):
   if w>1e-8:
    for i in oc:nocc[i]+=w
  for w,rr in zip(x,req):
   if w<=1e-8:continue
   for i,lim in rr:
    if L[i]<=lim<U[i] and nocc[i]>lim+1e-8:score[i,lim]+=w*min(1,nocc[i]-lim)
  if score:
   rep=[(i,1) for i in range(len(T)) if L[i]<2<=U[i] and 0<(v&HAS[i]).bit_count()<v.bit_count()]
   if rep and v.bit_count()>8:
    i,lim=max(rep,key=lambda q:(min((v&HAS[q[0]]).bit_count(),(v&(ALL^HAS[q[0]])).bit_count()),score.get(q,0)))
   else:i,lim=max(score,key=score.get)
   a=list(U);a[i]=lim;b=list(L);b[i]=lim+1
   self.out.write(json.dumps(['split-triple',*state,i,lim])+'\n');self.go(L,tuple(a),lo,hi,depth+1);self.go(tuple(b),U,lo,hi,depth+1);return
  intmatch=self.actual(names,x)
  fr=[(name,w) for name,w in zip(names,x) if abs(w-round(w))>1e-7]
  if not fr:
   raise RuntimeError('Integral LP did not lift; inspect model')
  name,w=max(fr,key=lambda a:(a[0][0]=='x',min(a[1]%1,1-a[1]%1)));k=math.floor(w)
  assert lo.get(name,0)<=k<hi.get(name,self.m*6+1)
  self.out.write(json.dumps(['split-var',*state,name,k])+'\n');self.go(L,U,lo,{**hi,name:k},depth+1);self.go(L,U,{**lo,name:k+1},hi,depth+1)
 def run(self):
  L=tuple(sum(t&b==t for b in self.B) for t in self.TT);U=(self.m,)*len(L)
  self.go(L,U,{},{});print('DONE',self.tag,'nodes',self.nodes,'leaves',self.leaves,'depth',self.maxdepth,'time',time.time()-self.start,flush=True)
def masks(m,target):
 states=json.load(open(f'lp-{m}.json'));ps=[]
 for p in permutations(range(6)):
  ps.append(tuple(1<<TI[sum(1<<p[j] for j in COL[t])] for t in T))
 C=set()
 for s,b,ce in states:
  if Q(b)<target:continue
  ones=[i for i,a in enumerate(s) if a==2]
  for p in ps:C.add(sum(p[i] for i in ones))
 C=sorted(C);a=(1<<len(C))-1;has=[]
 for i in range(len(T)):
  h=bytearray((len(C)+7)//8)
  for j,c in enumerate(C):
   if c>>i&1:h[j//8]|=1<<(j%8)
  has.append(int.from_bytes(h,'little'))
 print('binary candidate masks',m,target,len(C),flush=True);return a,has
if __name__=='__main__':
 assert __debug__
 m=int(sys.argv[1]);D=next(a for a in json.loads(Path('bases.json').read_text()) if a['m']==m);target=int(sys.argv[2]);ALL,HAS=masks(m,target);ids=range(len(D['bases'])) if len(sys.argv)<4 else [int(sys.argv[3])]
 for i in ids:Solver(D['bases'][i],target,f'{m}-{i}').run()
