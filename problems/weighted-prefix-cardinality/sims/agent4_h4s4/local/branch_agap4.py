"""Exact adaptive branch certificates for residual H4[S=4].
All closing bounds recomputed using integer rows, never LP status alone.
"""
from root_lp4 import *
from agap_split4 import Proposer,proposals,exact_split
from scipy.sparse import vstack
from pathlib import Path
import random,argparse,gzip
class Branch:
 def __init__(self,root,ori,limit=1200,seconds=120,sdepth=3):
  self.root=root;self.ori=ori;self.limit=limit;self.seconds=seconds;self.sdepth=sdepth;self.stats=Counter();self.start=time.time()
  s=build(root,ori)
  if s is None:self.conflict=True;return
  self.conflict=False;self.base,self.V,R,self.bad,self.B,U,red,x,lam=s;self.T=self.B+1;self.N=len(self.V);self.all=(1<<self.N)-1;self.c=list(map(cost,self.V))
  self.R=R;self.rows=R.rows;self.rhs=R.rhs;self.tags=R.tags
  self.scales=np.array([max(1,max(row),b) for row,b in zip(self.rows,self.rhs)],dtype=float)
  self.A=csr_matrix(np.array(self.rows,dtype=float)/self.scales[:,None]);self.b=np.array(self.rhs,dtype=float)/self.scales
  self.tree=[];self.open=[];self.rootbound=U
 def solve(self,one,zero,extra):
  ones=[i for i in range(self.N) if one>>i&1];free=[i for i in range(self.N) if not ((one|zero)>>i&1)]
  rows=self.rows+[r for r,b,tag in extra];rhs=self.rhs+[b for r,b,tag in extra]
  for k,(row,b) in enumerate(zip(rows,rhs)):
   if sum(row[i] for i in ones)>b:return None,('row',k)
  if extra:
   scales=np.array([max(1,max(r),b) for r,b,tag in extra],dtype=float)
   A=vstack([self.A,csr_matrix(np.array([r for r,b,tag in extra],dtype=float)/scales[:,None])],format='csr');b=np.r_[self.b,np.array([b for r,b,tag in extra])/scales];scales=np.r_[self.scales,scales]
  else:A=self.A;b=self.b;scales=self.scales
  bounds=[(1,1) if one>>i&1 else (0,0) if zero>>i&1 else (0,1) for i in range(self.N)]
  lp=linprog(-np.array(self.c,dtype=float),A_ub=A,b_ub=b,bounds=bounds,method='highs')
  if not lp.success:raise RuntimeError(('noncertified LP failure',lp.message))
  lam=[max(0,round(-v*D/s)) for v,s in zip(lp.ineqlin.marginals,scales)];red=[D*c for c in self.c];ub=0
  for row,b,l in zip(rows,rhs,lam):
   if not l:continue
   ub+=b*l
   for i,a in enumerate(row):red[i]-=l*a
  ub+=sum(red[i] for i in ones)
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
  return (U,red,lp.x,[(i,l) for i,l in enumerate(lam) if l],G),None
 def entry(self,kind,one,zero,ex,**data):
  n=len(self.tree);self.tree.append({'id':n,'kind':kind,'one':hex(one),'zero':hex(zero),'extra':[list(tag) for r,b,tag in ex],**data});return n
 def visit(self,one=0,zero=0,extra=(),depth=0,sd=0):
  for i in range(self.N):
   if one>>i&1:zero|=self.bad[i]
  if one&zero:
   self.stats['pair']+=1;return True,self.entry('pair',one,zero,extra)
  if self.stats['nodes']>=self.limit or time.time()-self.start>self.seconds:
   self.stats['cap']+=1;self.open.append((one,zero,extra));return False,self.entry('cap',one,zero,extra)
  self.stats['nodes']+=1
  if self.stats['nodes']%50==1:print('node',self.root,self.ori,self.stats['nodes'],'depth',depth,'fixed',(one|zero).bit_count(),'sec',round(time.time()-self.start,1),'stats',dict(self.stats),flush=True)
  if not phase(self.base+[w for i,w in enumerate(self.V) if one>>i&1]):
   self.stats['phase']+=1;return True,self.entry('phase',one,zero,extra)
  z,reason=self.solve(one,zero,extra)
  if z is None:
   self.stats['row']+=1;return True,self.entry('row',one,zero,extra,row=reason[1])
  U,red,x,lam,G=z;slack=U-D*self.T
  if slack<0:
   self.stats['dual']+=1;return True,self.entry('dual',one,zero,extra,U=str(U),lam=lam,groups=G)
  yes=0;no=0
  for H in G:
   M=max([0]+[red[i] for i in H])
   for i in H:
    if M-red[i]>slack:no|=1<<i
   if M>0:
    i=max(H,key=lambda i:red[i]);second=max([0]+[red[j] for j in H if j!=i])
    if M-second>slack:yes|=1<<i
  if yes|no:
   self.stats['fix']+=1;self.stats['fixed']+=(yes|no).bit_count()
   n=self.entry('fix',one,zero,extra,U=str(U),lam=lam,groups=G,yes=hex(yes),no=hex(no));ok,ch=self.visit(one|yes,zero|no,extra,depth+1,sd);self.tree[n]['children']=[ch];return ok,n
  selected=[i for i,v in enumerate(x) if v>1-1e-8]
  if sum(self.c[i] for i in selected)>=self.T:
   if phase(self.base+[self.V[i] for i in selected]) and all(not self.bad[i]>>j&1 for i,j in combinations(selected,2)):
    from global_tail import sp
    C=self.base+[self.V[i] for i in selected];assert sp(C);print('WITNESS',C,flush=True);self.stats['witness']+=1;return False,self.entry('witness',one,zero,extra,words=C)
   if not phase(self.base+[self.V[i] for i in selected]):
    L=selected.copy()
    for i in selected:
     if not phase(self.base+[self.V[j] for j in L if j!=i]):L.remove(i)
    row=tuple(int(i in L) for i in range(self.N));tag=('collision',tuple(L))
    if not any(t==tag for r,b,t in extra):
     self.stats['collision']+=1;n=self.entry('collision',one,zero,extra,support=L);ok,ch=self.visit(one,zero,extra+((row,len(L)-1,tag),),depth+1,sd);self.tree[n]['children']=[ch];return ok,n
  if sd<self.sdepth and depth<10:
   P=Proposer(self.base,self.V,x);best=None
   for val,rr in proposals(P,seed=4404+sd,limit=5,bank=(sd==0)):
    child=[]
    for row in rr:
     zz,_=self.solve(one,zero,extra+(row,));child.append(-1 if zz is None else zz[0])
    metric=(max(child),sum(v>=D*self.T for v in child),len(rr))
    if best is None or metric<best[0]:best=(metric,rr)
   if best is not None and (best[0][0]<U-D//1000 or best[0][1]<len(best[1])):
    self.stats['spectral']+=1;rr=best[1];n=self.entry('spectral',one,zero,extra,rows=[tag for r,b,tag in rr]);ok=True;child=[]
    for row in rr:
     ans,ch=self.visit(one,zero,extra+(row,),depth+1,sd+1);ok &= ans;child.append(ch)
    self.tree[n]['children']=child;return ok,n
  free=[i for i in range(self.N) if not ((one|zero)>>i&1)]
  if not free:self.stats['unexpected']+=1;return False,self.entry('unexpected',one,zero,extra)
  frac=[i for i in free if 1e-7<x[i]<1-1e-7]
  if not frac:frac=free
  i=max(frac,key=lambda i:(self.c[i]*min(x[i],1-x[i])*(1.4 if typ(self.V[i])[0]<=2 else 1),self.bad[i].bit_count(),self.c[i]))
  self.stats['branch']+=1;n=self.entry('branch',one,zero,extra,var=i);ok1,ch1=self.visit(one|(1<<i),zero,extra,depth+1,sd);ok2,ch2=self.visit(one,zero|(1<<i),extra,depth+1,sd);self.tree[n]['children']=[ch1,ch2];return ok1 and ok2,n
 def run(self,out):
  if self.conflict:return {'root':self.root,'ori':self.ori,'closed':True,'stats':{'base_conflict':1}}
  ok,n=self.visit();assert n==0
  result={'root':self.root,'ori':self.ori,'base':self.base,'V':self.V,'B':self.B,'closed':bool(ok),'stats':dict(self.stats),'seconds':round(time.time()-self.start,3),'rootbound':str(self.rootbound)}
  result['rows']=self.rows;result['rhs']=self.rhs;result['tags']=self.tags;result['bad']=[hex(x) for x in self.bad];result['tree']=self.tree
  with gzip.open(out,'wt',compresslevel=5) as f:json.dump(result,f,separators=(',',':'))
  return {k:v for k,v in result.items() if k not in ('rows','rhs','tags','bad','tree','V')}
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('root',type=int);p.add_argument('ori',type=int);p.add_argument('--seconds',type=int,default=120);p.add_argument('--nodes',type=int,default=1000);p.add_argument('--sdepth',type=int,default=3);p.add_argument('--out');a=p.parse_args()
 B=Branch(a.root,a.ori,a.nodes,a.seconds,a.sdepth);print('RESULT',json.dumps(B.run(a.out or f'branch{a.root}-{a.ori}.json.gz')),flush=True)
