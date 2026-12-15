# Numerical certificate discovery only; use the independent C++ verifier.
import json,sys,numpy as np
import scipy.sparse as sp
from scipy.optimize import linprog
from math import comb
from functools import lru_cache
def C(n,k):return comb(n,k) if 0<=k<=n else 0
X=[(1,0,0,0)]
for _ in range(28):
 a,b,c,d=X[-1];X.append((-d,a,b-3*d,c))
@lru_cache(None)
def atoms(cap,exact=False):
 return np.array([(a,b,c,cap-a-b-c if exact else d) for a in range(cap+1) for b in range(cap+1-a) for c in range(cap+1-a-b) for d in ([0] if exact else range(cap+1-a-b-c))],dtype=np.int16)

def filtered(D):
 return np.array([D.sum(axis=1),D[:,1]+D[:,3],D[:,2]+D[:,3],D[:,3]]).T

@lru_cache(None)
def counts(cap,k,exact=False):
 D=atoms(cap,exact); F=filtered(D); out=np.zeros((len(D),k+1,4),dtype=np.int64)
 for b in range(1,k+1):
  z=np.array([C(d,b) for d in range(cap+1)],dtype=np.int64)[F]
  out[:,b,:]=np.array([z[:,0]-z[:,1]-z[:,2]+z[:,3],z[:,1]-z[:,3],z[:,2]-z[:,3],z[:,3]]).T
 return out

class Joint:
 def __init__(self,r,q,k,e,Q_filter=None,forbid=(),lower=(),upper=(),no_universal=False):
  self.r,self.q,self.k,self.e=r,q,k,e;self.forbid=forbid;self.lower=lower;self.upper=upper;self.prices=lower+upper;self.no_universal=no_universal
  self.Q0=atoms(q,True);self.K0=atoms(r,True)
  QF=filtered(self.Q0); KF=filtered(self.K0)
  Qok=(QF[:,1]<=q-1)&(QF[:,2]<=q-1)&(QF[:,1]<=QF[:,2])
  Kok=(KF[:,1]<=r-1)&(KF[:,2]<=r-1)
  if e:Qok&=QF[:,3]<=q-2;Kok&=KF[:,3]<=r-2
  if Q_filter is not None:Qok&=np.array([Q_filter(x) for x in self.Q0])
  self.Q=self.Q0[Qok];self.K=self.K0[Kok];self.qok=Qok;self.kok=Kok;assert len(self.Q) and len(self.K)
  self.qf=filtered(self.Q);self.kf=filtered(self.K)
  self.ma=counts(q,q,True)[Qok,1:,:].reshape(len(self.Q),q*4)
  self.mb=counts(r,k,True)[Kok,1:,:].reshape(len(self.K),k*4)
  self.Y=np.array([[np.array(X[a:a+d+1]).T@np.array([C(d,i) for i in range(d+1)]) for d in range(r+1)] for a in range(q+3)])
  self.pure=self.Y[0,r]+self.Y[1,self.kf[:,1]]+self.Y[1,self.kf[:,2]]+e*self.Y[2,self.kf[:,3]]
  self.mom=[(a,b,p,u) for a in range(1,q+1) for b in range(1,k+1) for p in range(4) for u in range(4) if a+b<=r and not self.bad(a,b,True) and np.any(self.ma[:,(a-1)*4+p]) and np.any(self.mb[:,(b-1)*4+u]) and a+b+(int(p&u).bit_count() if e else bool(p&u))<=r]
  self.n=4+len(self.mom)+len(self.prices);self.const=np.zeros(self.n,dtype=np.int64)
  self.const[-len(upper):]=[M for a,b,M in upper] if upper else self.const[-len(upper):]
  if lower:self.const[4+len(self.mom):4+len(self.mom)+len(lower)]=[-M for a,b,M in lower]
  self.L=self.prepare(True);self.R=self.prepare(False)
 def bad(self,a,b,left):return any((a>=fa and b>=fb) if left else (b>=fa and a>=fb) for fa,fb in self.forbid)
 def prepare(self,left):
  cap=self.r if left else self.q;own=self.q if left else self.k;D=atoms(cap);FD=filtered(D);P=[(a,p) for a in range(1,own+1) for p in range(4)];cnt=counts(cap,self.k if left else self.q)
  valid=np.zeros((len(P),len(D)),dtype=bool);res=np.zeros((len(P),len(D),4),dtype=np.int64)
  for i,(a,p) in enumerate(P):
   ok=(a+FD[:,0]<=self.r)
   if p&1:ok&=a+FD[:,1]+1<=self.r
   if p&2:ok&=a+FD[:,2]+1<=self.r
   if self.e and p==3:ok&=a+FD[:,3]+2<=self.r
   for fa,fb in self.forbid:
    if left and a>=fa:ok&=FD[:,0]<fb
    if not left and a>=fb:ok&=FD[:,0]<fa
   for fa,fb,M in self.upper:
    if left:ok&=np.array([C(a,fa)*C(d,fb)<=M for d in FD[:,0]])
    else:ok&=np.array([C(a,fb)*C(d,fa)<=M for d in FD[:,0]])
   if self.no_universal and not left and p==3:ok&=FD[:,0]<self.q
   valid[i]=ok
   if left:res[i]=self.Y[a,FD[:,0]]+bool(p&1)*self.Y[a+1,FD[:,1]]+bool(p&2)*self.Y[a+1,FD[:,2]]+(self.e and p==3)*self.Y[a+2,FD[:,3]]
  return cap,own,D,FD,P,cnt,valid,res
 def scores(self,v,left):
  cap,own,D,FD,P,cnt,valid,res=self.L if left else self.R
  w=res@v[:4]; V=np.zeros((own*4,cnt.shape[1],4))
  for z,(a,b,p,u) in zip(v[4:],self.mom):
   if left:V[(a-1)*4+p,b,u]=z
   else:V[(b-1)*4+u,a,p]=-z
  w+=V.reshape(own*4,-1)@cnt.reshape(len(D),-1).T
  if left:
   for z,(a,b,M) in zip(v[4+len(self.mom):],self.prices):
    if a>own:continue
    w[(a-1)*4:a*4,:]+=z*(1 if (a,b,M) in self.lower else -1)*np.array([C(d,b) for d in FD[:,0]])
  return np.where(valid,w,-1e30)
 def supp(self,v,left):
  cap,own,D,FD,P,cnt,valid,res=self.L if left else self.R;S=self.K if left else self.Q
  w=self.scores(v,left);arr=np.full((own*4,)+(cap+1,)*4,-1e30)
  arr[:,D[:,0],D[:,1],D[:,2],D[:,3]]=w
  for ax in range(1,5):np.maximum.accumulate(arr,axis=ax,out=arr)
  z=arr[:,S[:,0],S[:,1],S[:,2],S[:,3]].T
  return z,w
class Branch:
 def __init__(self,o):
  self.o=o;self.p=4+len(o.mom);self.n=o.n
  self.local=[]
  for left in (True,False):
   cap,own,D,FD,P,cnt,valid,res=o.L if left else o.R
   blocks=[]
   for j,(a,p) in enumerate(P):
    inds=[];vals=[]
    for i,(aa,bb,pp,uu) in enumerate(o.mom,4):
     if left and a==aa and p==pp:inds.append(i);vals.append(cnt[:,bb,uu])
     if not left and a==bb and p==uu:inds.append(i);vals.append(-cnt[:,aa,pp])
    if left:
     for i,(aa,b,M) in enumerate(o.prices,self.p):
      if a==aa:inds.append(i);vals.append((1 if i<self.p+len(o.lower) else -1)*np.array([C(d,b) for d in FD[:,0]],dtype=np.int64))
    ids=np.array(list(range(4))+inds,dtype=np.int32);F=np.column_stack([res[j]]+vals) if vals else res[j].copy();blocks.append((ids,F,valid[j]))
   self.local.append(blocks)
 def build(self,a,b):
  o=self.o; rows=[];cols=[];data=[];mass=[];blocks=[];start=0
  for h,(left,S,mults) in enumerate(((True,o.K[b],o.ma[a]),(False,o.Q[a],o.mb[b]))):
   D=(o.L if left else o.R)[2];ok=np.all(D<=S,axis=1)
   for j,(m,(ids,F,valid)) in enumerate(zip(mults,self.local[h])):
    if not m:continue
    ds=np.flatnonzero(ok&valid);assert len(ds)>0
    F=F[ds];nn=len(F);rr,cc=np.nonzero(F);rows.extend(ids[cc]);cols.extend(start+rr);data.extend(F[rr,cc]);rows.extend([self.n+len(mass)]*nn);cols.extend(range(start,start+nn));data.extend([1]*nn);start+=nn;mass.append(int(m));blocks.append((ids,F,int(m)))
  # Residue slacks: all other constraints exact, residue coordinates scaled uniformly
  for i in range(4):rows.extend((i,i));cols.extend((start+i,start+4+i));data.extend((-1,1))
  for j in range(self.n-self.p):rows.append(self.p+j);cols.append(start+8+j);data.append(1)
  mat=sp.coo_matrix((data,(rows,cols)),shape=(self.n+len(mass),start+8+self.n-self.p)).tocsr();c=np.r_[np.zeros(start),np.ones(8+self.n-self.p)]
  # Prices store slack features in >=0 direction, enforce sum feature + const >=0
  Aeq=mat[np.r_[np.arange(self.p),np.arange(self.n,self.n+len(mass))],:];beq=np.r_[-o.pure[b],np.zeros(self.p-4),mass]
  Aub=-mat[self.p:self.n,:] if self.n>self.p else None;bub=o.const[self.p:] if self.n>self.p else None
  return Aeq,beq,Aub,bub,c,blocks
 def support(self,iv,b,blocks):
  o=self.o
  val=int(o.pure[b]@iv[:4])+int(o.const@iv)
  for ids,F,m in blocks:
   # With |iv|<=1e9 and features below 1e5 and at most 50 blocks, safe in int64
   val+=m*int((F@iv[ids]).max())
  return val
 def solve(self,a,b):
  A,beq,U,u,c,blocks=self.build(a,b);res=linprog(c,A_eq=A,b_eq=beq,A_ub=U,b_ub=u,bounds=(0,None),method='highs',options={'time_limit':5})
  if res.status!=0:return None,('status',res.status)
  if res.fun<1e-8:return None,('zero',res.fun)
  iv=np.rint(np.r_[res.eqlin.marginals[:self.p],-res.ineqlin.marginals]*1e8).astype(np.int64)
  val=self.support(iv,b,blocks)
  if val>=0:return None,('rounding',val,res.fun)
  return (iv,val),('pass',val,res.fun)

def write(data,path):
 with open(path,'w') as f:
  f.write(str(len(data))+'\n')
  for d in data:
   f.write(f"{d['r']} {d['q']} {d['k']} {d['e']} {int(d['no_universal'])} {len(d['forbid'])} {len(d['lower'])} {len(d['upper'])} {len(d['directions'])}\n")
   for a in list(d['forbid'])+list(d['lower'])+list(d['upper']):f.write(' '.join(map(str,a))+'\n')
   for z in d['directions']:
    f.write(' '.join(map(str,z['ell']))+'\n'+str(len(z['mom']))+'\n');f.writelines(' '.join(map(str,m))+'\n' for m in z['mom']);f.write(' '.join(map(str,z['price']))+'\n')

def regen(d):
 e,k=d['e'],d['k'];F=tuple(map(tuple,d['forbid']));L=tuple(map(tuple,d['lower']))
 o=Joint(13,8,k,e,None,F,L);br=Branch(o);done=np.zeros((len(o.K),len(o.Q)),dtype=bool);best=np.full_like(done,1e99,dtype=float);directions=[]
 def add(iv):
  l,_=o.supp(iv.astype(float),True);rr,_=o.supp(iv.astype(float),False);V=l@o.ma.T+(rr@o.mb.T).T+(o.pure@iv[:4])[:,None]+o.const@iv
  done[:]|=V<-100;best[:]=np.minimum(best,V)
  directions.append(dict(ell=list(map(int,iv[:4])),mom=[[*m,int(w)] for m,w in zip(o.mom,iv[4:]) if w],price=list(map(int,iv[br.p:]))))
 for a,b in d['origins']:
  sol,diag=br.solve(a,b)
  if sol is not None:add(sol[0])
 print('seed coverage',e,F,done.sum(),done.size,flush=True)
 rejects=np.zeros_like(done);attempt=0
 while not done.all() and attempt<1000:
  if (done|rejects).all():break
  b,a=np.unravel_index(np.where(done|rejects,-1e99,best).argmax(),done.shape);sol,diag=br.solve(a,b);attempt+=1
  if sol is None:rejects[b,a]=True
  else:add(sol[0])
  if attempt%10==0:print('extend',attempt,done.sum(),flush=True)
 assert done.all(),(done.sum(),done.size)
 return dict(d,directions=directions)
if __name__=='__main__':
 data=json.load(open(sys.argv[1]))
 for i,d in enumerate(data):
  if len(sys.argv)>2 and i!=int(sys.argv[2]):continue
  q=regen(d);write([q],f'regen-{i}.txt')
