"""Exact grouped reachability extended formulation for input-phase functionality."""
from root_lp4 import *
from path_cuts4 import PathCuts
from scipy.sparse import coo_matrix,vstack
from pathlib import Path
from collections import defaultdict
import random,argparse,gzip
def extend(P):
 n=P.n;H=P.hit;out=[];seen=set()
 def emit(r,b,tag):
  key=tuple(sorted((i,a) for i,a in r.items() if a)),b
  if key not in seen:seen.add(key);out.append((dict(key[0]),b,tag))
 for u,G in P.starts:
  r=defaultdict(int);k=0
  for g in G:
   if not P.groups[g]:continue
   k+=1
   for i in P.groups[g]:r[i]+=1
  if u!=H:r[n+u]-=1
  emit(r,k-1,('start',u,G))
 for u,v,g in P.edges:
  r=defaultdict(int);r[n+u]+=1
  if v!=H:r[n+v]-=1
  H0=P.groups[g]
  for i in H0:r[i]+=1
  emit(r,int(bool(H0)),('edge',u,v,g))
 return out
class EBranch:
 def __init__(self,root,ori,limit=800,seconds=25):
  self.root=root;self.ori=ori;self.limit=limit;self.seconds=seconds;self.stats=Counter();self.start=time.time()
  s=build(root,ori)
  if s is None:self.conflict=True;return
  self.conflict=False;self.base,self.V,R,self.bad,self.B,U,red,x,lam=s;self.T=self.B+1;self.N=len(self.V);self.c=list(map(cost,self.V))
  self.R=R;self.P=PathCuts(self.base,self.V);self.ext=extend(self.P);self.H=self.P.hit;self.nn=self.N+self.H
  self.rows=[{i:a for i,a in enumerate(r) if a} for r in R.rows]+[r for r,b,tag in self.ext];self.rhs=R.rhs+[b for r,b,tag in self.ext]
  self.scales=np.array([max(1,max(map(abs,r.values()),default=0),abs(b)) for r,b in zip(self.rows,self.rhs)],dtype=float)
  rr=[];cc=[];vv=[]
  for k,r in enumerate(self.rows):
   for i,a in r.items():rr.append(k);cc.append(i);vv.append(a/self.scales[k])
  self.A=coo_matrix((vv,(rr,cc)),shape=(len(self.rows),self.nn)).tocsr();self.b=np.array(self.rhs,dtype=float)/self.scales
  self.obj=-np.r_[np.array(self.c,dtype=float),np.zeros(self.H)];self.tree=[];self.rootbound=U;self.extbound=None
 def solve(self,one,zero):
  ones=[i for i in range(self.N) if one>>i&1];free=[i for i in range(self.N) if not ((one|zero)>>i&1)]
  for k,(row,b) in enumerate(zip(self.R.rows,self.R.rhs)):
   if sum(row[i] for i in ones)>b:return None,('row',k)
  bounds=[(1,1) if one>>i&1 else (0,0) if zero>>i&1 else (0,1) for i in range(self.N)]+[(0,1)]*self.H
  lp=linprog(self.obj,A_ub=self.A,b_ub=self.b,bounds=bounds,method='highs')
  if not lp.success:raise RuntimeError(('uncertified LP failure',lp.message))
  lam=[max(0,round(-v*D/s)) for v,s in zip(lp.ineqlin.marginals,self.scales)];red=[D*c for c in self.c]+[0]*self.H;ub=0
  for r,b,l in zip(self.rows,self.rhs,lam):
   if not l:continue
   ub+=b*l
   for i,a in r.items():red[i]-=l*a
  ub+=sum(red[i] for i in ones)+sum(max(0,a) for a in red[self.N:])
  def partition(seed):
   rng=random.Random(seed);order=sorted(free,key=lambda i:(-max(0,red[i]),-self.bad[i].bit_count(),rng.random()));groups=[];masks=[];mx=[]
   for i in order:
    fit=[j for j,mask in enumerate(masks) if mask&~self.bad[i]==0]
    if fit:
     j=min(fit,key=lambda j:(max(0,red[i]-mx[j]),-len(groups[j])));groups[j].append(i);masks[j]|=1<<i;mx[j]=max(mx[j],red[i])
    else:groups.append([i]);masks.append(1<<i);mx.append(max(0,red[i]))
   return sum(mx),groups
  add,G=min((partition(4404+j) for j in range(3)),key=lambda t:t[0]);assert sorted(i for H in G for i in H)==free
  assert all(self.bad[i]>>j&1 for H in G for i,j in combinations(H,2));U=ub+add
  return (U,red,lp.x[:self.N],[(i,l) for i,l in enumerate(lam) if l],G),None
 def entry(self,kind,one,zero,**data):
  n=len(self.tree);self.tree.append({'id':n,'kind':kind,'one':hex(one),'zero':hex(zero),**data});return n
 def visit(self,one=0,zero=0,depth=0):
  for i in range(self.N):
   if one>>i&1:zero|=self.bad[i]
  if one&zero:self.stats['pair']+=1;return True,self.entry('pair',one,zero)
  if self.stats['nodes']>=self.limit or time.time()-self.start>self.seconds:self.stats['cap']+=1;return False,self.entry('cap',one,zero)
  self.stats['nodes']+=1
  if self.stats['nodes']%50==1:print('nodeE',self.root,self.ori,self.stats['nodes'],'depth',depth,'fixed',(one|zero).bit_count(),'sec',round(time.time()-self.start,1),'stats',dict(self.stats),flush=True)
  if not phase(self.base+[w for i,w in enumerate(self.V) if one>>i&1]):self.stats['phase']+=1;return True,self.entry('phase',one,zero)
  zz,reason=self.solve(one,zero)
  if zz is None:self.stats['row']+=1;return True,self.entry('row',one,zero,row=reason[1])
  U,red,x,lam,G=zz;slack=U-D*self.T
  if depth==0:self.extbound=U
  if slack<0:self.stats['dual']+=1;return True,self.entry('dual',one,zero,U=str(U),lam=lam,groups=G)
  yes=0;no=0
  for H in G:
   M=max([0]+[red[i] for i in H])
   for i in H:
    if M-red[i]>slack:no|=1<<i
   if M>0:
    i=max(H,key=lambda i:red[i]);second=max([0]+[red[j] for j in H if j!=i])
    if M-second>slack:yes|=1<<i
  if yes|no:
   self.stats['fix']+=1;self.stats['fixed']+=(yes|no).bit_count();n=self.entry('fix',one,zero,U=str(U),lam=lam,groups=G,yes=hex(yes),no=hex(no));ok,ch=self.visit(one|yes,zero|no,depth+1);self.tree[n]['children']=[ch];return ok,n
  selected=[i for i,v in enumerate(x) if v>1-1e-8]
  if sum(self.c[i] for i in selected)>=self.T:
   C=self.base+[self.V[i] for i in selected]
   if phase(C) and all(not self.bad[i]>>j&1 for i,j in combinations(selected,2)):
    from global_tail import sp
    assert sp(C);print('WITNESS',C,flush=True);self.stats['witness']+=1;return False,self.entry('witness',one,zero,words=C)
  free=[i for i in range(self.N) if not ((one|zero)>>i&1)]
  if not free:self.stats['unexpected']+=1;return False,self.entry('unexpected',one,zero)
  frac=[i for i in free if 1e-7<x[i]<1-1e-7]
  if not frac:frac=free
  i=max(frac,key=lambda i:(self.c[i]*min(x[i],1-x[i])*(1.4 if typ(self.V[i])[0]<=2 else 1),self.bad[i].bit_count(),self.c[i]));self.stats['branch']+=1
  n=self.entry('branch',one,zero,var=i);ok1,ch1=self.visit(one|(1<<i),zero,depth+1);ok2,ch2=self.visit(one,zero|(1<<i),depth+1);self.tree[n]['children']=[ch1,ch2];return ok1 and ok2,n
 def run(self,out):
  if self.conflict:return {'root':self.root,'ori':self.ori,'closed':True,'stats':{'base_conflict':1}}
  ok,n=self.visit();assert n==0
  result={'root':self.root,'ori':self.ori,'base':self.base,'V':self.V,'B':self.B,'closed':bool(ok),'stats':dict(self.stats),'seconds':round(time.time()-self.start,3),'rootbound':str(self.rootbound),'extbound':str(self.extbound),'ext':len(self.ext),'aux':self.H}
  result['rows']=self.R.rows;result['rhs']=self.R.rhs;result['tags']=self.R.tags;result['bad']=[hex(x) for x in self.bad];result['tree']=self.tree;result['extended']=True
  with gzip.open(out,'wt',compresslevel=5) as f:json.dump(result,f,separators=(',',':'))
  return {k:v for k,v in result.items() if k not in ('rows','rhs','tags','bad','tree','V')}
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('root',type=int);p.add_argument('ori',type=int);p.add_argument('--seconds',type=int,default=30);p.add_argument('--nodes',type=int,default=400);p.add_argument('--out');a=p.parse_args()
 B=EBranch(a.root,a.ori,a.nodes,a.seconds);print('RESULT',json.dumps(B.run(a.out or f'extended{a.root}-{a.ori}.json.gz')),flush=True)
