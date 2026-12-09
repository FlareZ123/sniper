"""Exact certificate for the p=5 deficit-four coarse-support theorem.
Python 3 + NumPy; integer arithmetic only. Run alongside the repository's
coarse_modular_certificate_agent14.py for the <=2-support obstruction.
This program independently handles all three- and four-support profiles.
"""
import itertools as it
import math, time
from collections import Counter, defaultdict
import numpy as np

D=[v for v in it.product((-1,0,1),repeat=3) if next((x for x in v if x),0)==1]


def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])


def dot(a,b):return sum(x*y for x,y in zip(a,b))


def rank(A,p,N):
 A=np.asarray(A,dtype=np.int64).reshape(-1,N).copy();i=0
 for j in range(N):
  cand=np.flatnonzero(A[i:,j]%p)
  if not len(cand):continue
  k=i+int(cand[0]);A[[i,k]]=A[[k,i]];A[i]=A[i]*pow(int(A[i,j]%p),-1,p)%p
  A[i+1:]=(A[i+1:]-A[i+1:,j:j+1]*A[i])%p;i+=1
  if i==len(A):break
 return i


H=defaultdict(set)
for i,j in it.combinations(range(13),2):
 c=cross(D[i],D[j]);g=math.gcd(*c);c=tuple(x//g for x in c);c=tuple(-x for x in c) if next(x for x in c if x)<0 else c;H[c].update([i,j])
H={h:sorted(ds) for h,ds in sorted(H.items())}
assert len(H)==25 and sum(len(ds)-1 for ds in H.values())==47


def kernel(p,V):
 n=p*p;m=n-p
 A=np.zeros((m+1,n,n,n),dtype=np.int64);A[0,0,0,0]=1
 for z in V:
  for k in range(1,m+1):A[k]+=np.roll(A[k-1],z,axis=(0,1,2))
 return A[m]


class Kernel:
 def __init__(self,V):
  p=5;n=25;G=kernel(p,V);self.B=B=math.comb(n,p);assert int(G.sum())==B and 35*B%n==0;self.CB=35*B//n
  X=np.indices((n,n,n)).reshape(3,-1).T;self.ge=[];self.gh={}
  for e in D:
   i=next(i for i,x in enumerate(e) if x);js=[j for j in range(3) if j!=i]
   Y=(X[:,js]-X[:,i,None]*np.array(e)[js])%n
   a=np.zeros(n*n,dtype=np.int64);np.add.at(a,Y[:,0]*n+Y[:,1],G.ravel());self.ge.append(a.reshape(n,n))
  for h in H:
   Y=X@np.array(h)%n;a=np.zeros(n,dtype=np.int64);np.add.at(a,Y,G.ravel());self.gh[h]=a

def kernels():
 C=list(it.product([0,1],repeat=3))[:6]
 return [Kernel(C),Kernel([tuple(2*x-1 for x in v) for v in C])]


def orbit_reps(p,multi):
 # normalize a point to origin. For multiplicities 2,1,1, the doubled point is unique.
 P=list(it.product(range(p),repeat=3));idx={x:i for i,x in enumerate(P)};zero=0
 # signed permutations and common scalar, dedup by mod p map
 maps={tuple(idx[tuple(s[i]*x[perm[i]]%p for i in range(3))] for x in P) for perm in it.permutations(range(3)) for s0 in it.product([-1,1],repeat=3) for c in range(1,p) for s in [tuple(c*y for y in s0)]}
 maps=list(maps);sub=np.empty((len(P),len(P)),dtype=np.int64)
 for i,a in enumerate(P):
  for j,b in enumerate(P):sub[i,j]=idx[tuple((x-y)%p for x,y in zip(b,a))]
 k=2 if multi else 3;todo=set(it.combinations(range(1,len(P)),k));out=[]
 for rep in it.combinations(range(1,len(P)),k):
  if rep not in todo:continue
  out.append((zero,)+rep);A=(zero,)+rep
  for a in ((zero,) if multi else A):
   B=tuple(int(sub[a,b]) for b in A if b!=a)
   for f in maps:todo.discard(tuple(sorted(f[b] for b in B)))
 assert not todo
 return [[P[i] for i in A] for A in out]


def moment_system(p,A):
 A=np.asarray(A,dtype=np.int64);k=len(A);coords=[];keys=[];members=[];offset=[0]
 for e in D:
  i=next(i for i,x in enumerate(e) if x);js=[j for j in range(3) if j!=i];coords.append(js)
  y=(A[:,js]-A[:,i,None]*np.array(e)[js])%p;Y=np.unique(y,axis=0);keys.append(Y)
  members.append([np.flatnonzero(np.all(y==t,axis=1)).tolist() for t in Y]);offset.append(offset[-1]+len(Y))
 N=2*offset[-1];rows=[]
 for h,ds in H.items():
  vals=A@np.array(h)%p;ps=np.unique(vals);e0=ds[0]
  for v in ps:
   for e in ds[1:]:
    row=[0]*N
    for z,sgn in ((e0,1),(e,-1)):
     for j,mem in enumerate(members[z]):
      if vals[mem[0]]==v:
       i=2*(offset[z]+j);row[i:i+2]=[sgn*h[c]%p for c in coords[z]]
    rows.append(row)
 return N-rank(rows,p,N),N,len(rows),members


def double_data(p):
 Q=[];proj=[];V=list(it.product(range(p),repeat=3))
 for e in D:
  pivot=next(i for i,x in enumerate(e) if x);js=[j for j in range(3) if j!=pivot]
  def can(y):return min(tuple(x%p for x in y),tuple(-x%p for x in y))
  reps=[x for x in it.product(range(p),repeat=2) if any(x) and x==can(x)]
  X=[]
  for y in reps:
   x=[0]*3
   for j,z in zip(js,y):x[j]=z
   X.append(tuple(x))
  Q.append(X)
  masks=[]
  for y in reps:
   masks.append(sum(1<<i for i,v in enumerate(V) if can(tuple((v[j]-v[pivot]*e[j])%p for j in js))==y))
  proj.append(masks)
 compat={}
 for i,j in it.permutations(range(13),2):
  h=cross(D[i],D[j]);compat[i,j]=[sum(1<<l for l,w in enumerate(Q[j]) if (dot(h,v)**2-dot(h,w)**2)%p==0) for v in Q[i]]
 return Q,proj,compat,(1<<len(V))-1


def double_test(p,removed,DAT):
 Q,proj,C,allV=DAT;R=[i for i in range(13) if i not in removed];full=(1<<len(Q[0]))-1;cnt=0;bad=None
 def dfs(choices,domains,mask):
  nonlocal cnt,bad
  if not domains:
   cnt+=1
   if not mask:bad=choices.copy();return False
   return True
  i=min(domains,key=lambda i:domains[i].bit_count());a=domains[i]
  while a:
   k=(a&-a).bit_length()-1;a^=1<<k
   DD={j:dom&C[i,j][k] for j,dom in domains.items() if j!=i}
   if any(x==0 for x in DD.values()):continue
   if not dfs({**choices,i:k},DD,mask&proj[i][k]):return False
  return True
 ok=dfs({},dict.fromkeys(R,full),allV)
 return ok,cnt,bad


def rref(A,p,N):
 A=np.asarray(A,dtype=np.int64).reshape(-1,N).copy()%p;i=0;piv=[]
 for j in range(N):
  cand=np.flatnonzero(A[i:,j])
  if not len(cand):continue
  k=i+int(cand[0]);A[[i,k]]=A[[k,i]];A[i]=A[i]*pow(int(A[i,j]),-1,p)%p
  factors=A[:,j].copy();factors[i]=0;A=(A-factors[:,None]*A[i])%p;piv.append(j);i+=1
  if i==len(A):break
 return A[:i],piv


def nullspace(A,p,N):
 R,piv=rref(A,p,N);free=[j for j in range(N) if j not in piv];B=[]
 for j in free:
  v=np.zeros(N,dtype=np.int64);v[j]=1
  for i,k in enumerate(piv):v[k]=-R[i,j]%p
  B.append(v)
 return np.array(B).T


class Case:
 def __init__(self,A,p=5):
  self.p=p;self.A=A=np.array(A,dtype=np.int64);self.blocks=[];self.edirs=[];self.Hgroups=[];self.N=0
  for ei,e in enumerate(D):
   i=next(i for i,x in enumerate(e) if x);js=[j for j in range(3) if j!=i];raw=A[:,js]-A[:,i,None]*np.array(e)[js];Q=raw%p;Y=np.unique(Q,axis=0);ids=[]
   for q in Y:
    mem=np.flatnonzero(np.all(Q==q,axis=1));base=((raw[mem]-q)//p).sum(axis=0)%p
    ids.append(len(self.blocks));self.blocks.append((ei,i,js,q,tuple(map(int,mem)),base,self.N));self.N+=2
   self.edirs.append(ids)
  N=self.N;rows=[]
  for h,ds in H.items():
   raw=A@np.array(h);vals=raw%p
   for v in np.unique(vals):
    groups=[]
    for e in ds:
     ids=[j for j in self.edirs[e] if vals[self.blocks[j][4][0]]==v];groups.append(ids)
    for ids in groups[1:]:
     row=np.zeros(N,dtype=np.int64)
     for gg,sgn in ((groups[0],1),(ids,-1)):
      for j in gg:
       b=self.blocks[j];row[b[6]:b[6]+2]=[sgn*h[k] for k in b[2]]
     rows.append(row)
    self.Hgroups.append((h,int(v),groups))
  self.rows=np.array(rows,dtype=np.int64);self.B=nullspace(self.rows,p,N);self.dim=self.B.shape[1]
  self.L=np.zeros((N,12),dtype=np.int64)
  for ei,i,js,q,mem,base,o in self.blocks:
   for a in mem:
    for k,j in enumerate(js):self.L[o+k,3*a+j]=1;self.L[o+k,3*a+i]=-D[ei][j]
  assert np.all(self.rows@self.L%p==0) and rank(self.L,p,12)==12
  basis=self.L.copy();extra=[]
  for v in self.B.T:
   T=np.column_stack([basis,v]);r=rank(T,p,T.shape[1])
   if r==T.shape[1]:extra.append(v);basis=T
  assert basis.shape[1]==self.dim
  self.extra=np.array(extra,dtype=np.int64).T if extra else np.empty((N,0),dtype=np.int64)
  # actual graph automorphisms: translate by p*b and multiply by 1+p*t
  # set w_0=0 and one nonzero coordinate of a_1 to zero
  k=next(i for i,x in enumerate(A[1]) if x%p);self.free=[i for i in range(3,12) if i!=3+k];assert len(self.free)==8
  self.W=self.L[:,self.free]
  self.shared=[j for j,b in enumerate(self.blocks) if len(b[4])>1]

 def forms(self,z):
  p=self.p;E=self.extra@np.array(z,dtype=np.int64)%p
  # each block high sum is W rows*w + extra+base
  M=[(self.W[b[6]:b[6]+2],(E[b[6]:b[6]+2]+b[5])%p) for b in self.blocks]
  groups=[]
  for h,v,gs in self.Hgroups:
   forms=[]
   for g in gs:
    fs=[]
    for j in g:
     b=self.blocks[j];js=b[2];q=b[3];s=len(b[4]);hv=np.array([h[k] for k in js]);c=(int(hv@q)-v)//p
     w,const=M[j];fs.append((tuple(map(int,hv@w%p)),int((hv@const+s*c)%p)))
    forms.append(fs)
   groups.append((h,v,gs,forms))
  return M,groups


def add_eq(R,rows,p=5,N=8):
 R=[list(r) for r in R]
 for rr in rows:
  r=[int(x)%p for x in rr]
  for s in R:
   j=next(i for i in range(N) if s[i]);a=r[j]
   if a:r=[(x-a*y)%p for x,y in zip(r,s)]
  pivot=next((i for i in range(N) if r[i]),None)
  if pivot is None:
   if r[-1]:return None
   continue
  a=pow(r[pivot],-1,p);r=[x*a%p for x in r]
  for j,s in enumerate(R):
   a=s[pivot]
   if a:R[j]=[(x-a*y)%p for x,y in zip(s,r)]
  R.append(r);R.sort(key=lambda s:next(i for i in range(N) if s[i]))
 return tuple(tuple(r) for r in R)


def disjunctions(C,groups):
 p=C.p;out=[]
 for h,v,gs,forms in groups:
  full=next((i for i,g in enumerate(gs) if all(len(C.blocks[j][4])==1 for j in g)),None)
  if full is None:continue
  F=forms[full];k=len(F)
  if k<2:continue
  for i,g in enumerate(gs):
   if i==full:continue
   alternatives=set();sz=[len(C.blocks[j][4]) for j in g]
   for perm in it.permutations(range(k)):
    rows=[];a=0
    for s,(w,c) in zip(sz,forms[i]):
     idx=perm[a:a+s];a+=s;v=[sum(F[j][0][t] for j in idx)-w[t] for t in range(8)];rhs=c-sum(F[j][1] for j in idx);rows.append(v+[rhs])
    R=add_eq((),rows,p)
    if R is not None:alternatives.add(R)
   if () in alternatives:continue
   if not alternatives:return [set()]
   out.append(alternatives)
 # dedup and prioritize small alternative sets then higher rank
 out=list({frozenset(s) for s in out});out.sort(key=lambda x:(len(x),-min(map(len,x))))
 return out


def solve_disjunctions(ds,p=5):
 R={()}
 for alts in ds:
  out=set()
  for s in R:
   for t in alts:
    v=add_eq(s,t,p)
    if v is not None:out.add(v)
  R=out
  if not R:break
 return R


def enum_affine(R,p=5,N=8):
 piv=[next(i for i in range(N) if r[i]) for r in R];free=[i for i in range(N) if i not in piv]
 for a in it.product(range(p),repeat=len(free)):
  w=[0]*N
  for i,x in zip(free,a):w[i]=x
  for j,r in zip(piv,R):w[j]=(r[-1]-sum(r[i]*w[i] for i in free))%p
  yield tuple(w)


def all_sets(p=5):
 Q=list(it.product(range(p),repeat=2));d=defaultdict(list)
 for s in range(1,5):
  for A in it.combinations(Q,s):
   t=tuple(sum(a[i] for a in A)%p for i in range(2));d[s,t].append(A)
 return d


def make_constraints(C):
 # list each block's scalar histogram tables (normal h and fixed carry per plane).
 cons=[];inc=[[] for b in C.blocks]
 for ci,(h,v,gs) in enumerate(C.Hgroups):
  one=[]
  for gi,g in enumerate(gs):
   for j in g:
    b=C.blocks[j];hv=tuple(h[k] for k in b[2]);c=(dot(hv,b[3])-v)//C.p
    inc[j].append((ci,gi,hv,int(c)))
   one.append(tuple(g))
  cons.append(one)
 return cons,inc


def signatures(p,sets,h,c):
 return [sum((p**((dot(h,a)+c)%p)) for a in A) for A in sets]


class Checker:
 def __init__(self,C,sets,mods):
  self.C=C;self.sets=sets;self.mods=mods;self.cons,self.inc=make_constraints(C);self.p=C.p
  self.blocksign=[{} for b in C.blocks]
  # precompute each possible sum domain's histogram signatures on all constraints
  for j,b in enumerate(C.blocks):
   s=len(b[4]);
   for t in it.product(range(self.p),repeat=2):
    ds=sets[s,t];
    self.blocksign[j][t]=[tuple(signatures(self.p,[A],h,c)[0] for _,_,h,c in self.inc[j]) for A in ds]
  self.n=self.p*self.p
  self.counters=Counter()
  # First 12 translations, fixed in advance. A single failed congruence suffices.
  coarse=list(it.product(range(self.p),repeat=3));self.trans=[coarse[(17*i+11)%self.p**3] for i in range(12)]
  n=self.n;self.pre=[];self.rhs=[]
  X=np.array(self.trans[:12],dtype=np.int64)
  for model in mods:
   ps=[]
   for j,b in enumerate(C.blocks):
    ei,i,js,q,mem,base,o=b;e=D[ei];zs=np.array(list(it.product(range(self.p),repeat=2)),dtype=np.int64);Y=q+self.p*zs
    Q=(X[:,js]-X[:,i,None]*np.array(e)[js])%n;diff=(Q[:,None,:]-Y[None,:,:])%n
    a=n*model.ge[ei][diff[:,:,0],diff[:,:,1]]
    for h,ds in H.items():
     if ds[0]!=ei:continue
     Hx=X@np.array(h)%n;Hy=Y@np.array([h[k] for k in js])%n
     a-=(len(ds)-1)*model.gh[h][(Hx[:,None]-Hy[None,:])%n]
    ps.append(a.T%(n*n))
   self.pre.append(ps);self.rhs.append((n*model.B-model.CB*4)%(n*n))

 def check_integrality(self,holes):
  p,n=self.p,self.n
  # first 12 translations of every kernel, summed with precomputed contributions
  for ps,rhs in zip(self.pre,self.rhs):
   a=np.zeros(12,dtype=np.int64)
   for j,A in enumerate(holes):
    for y,z in A:a+=ps[j][y*p+z]
   if np.any(a%(n*n)!=rhs):return False
  return True

 def check(self,M,w):
  C=self.C;p=self.p;wv=np.asarray(w,dtype=np.int64)
  totals=[tuple(map(int,(a@wv+b)%p)) for a,b in M]
  # domains encoded by candidate indices within all_sets[s,total]
  A=[self.sets[len(b[4]),t] for b,t in zip(C.blocks,totals)]
  sig=[self.blocksign[j][t] for j,t in enumerate(totals)]
  # fixed singleton contributions and constraint-specific incidence indexes
  vals=[[0]*len(g) for g in self.cons];unknown=[[0]*len(g) for g in self.cons]
  for j,b in enumerate(C.blocks):
   if len(b[4])==1:
    for k,(ci,gi,h,c) in enumerate(self.inc[j]):vals[ci][gi]+=sig[j][0][k]
   else:
    for ci,gi,h,c in self.inc[j]:unknown[ci][gi]+=1
  # prefilter domains by every known target and every group with exactly one unknown
  domains={j:list(range(len(A[j]))) for j in C.shared}
  for ci,g in enumerate(self.cons):
   fixed=[vals[ci][i] for i,x in enumerate(unknown[ci]) if x==0]
   if fixed and any(x!=fixed[0] for x in fixed):self.counters['singleton_mismatch']+=1;return True
   if not fixed:continue
   target=fixed[0]
   for gi,g0 in enumerate(g):
    if unknown[ci][gi]!=1:continue
    j=next(j for j in g0 if len(C.blocks[j][4])>1)
    k=next(k for k,t in enumerate(self.inc[j]) if t[:2]==(ci,gi));want=target-vals[ci][gi]
    domains[j]=[i for i in domains[j] if sig[j][i][k]==want]
    if not domains[j]:self.counters['empty_domain']+=1;return True
  self.counters['domain_pass']+=1
  assigned={};order=sorted(C.shared,key=lambda j:len(domains[j]))
  def dfs(t):
   if t==len(order):
    self.counters['compatible']+=1
    holes=[A[j][assigned[j]] if j in assigned else A[j][0] for j in range(len(C.blocks))]
    if self.check_integrality(holes):
     self.counters['integrality_survivor']+=1;print('INTEGRAL SURVIVOR',C.A.tolist(),totals,holes,flush=True);return False
    return True
   j=order[t]
   for a in domains[j]:
    touched=set();assigned[j]=a
    for k,(ci,gi,h,c) in enumerate(self.inc[j]):vals[ci][gi]+=sig[j][a][k];unknown[ci][gi]-=1;touched.add(ci)
    ok=True
    for ci in touched:
     fixed=[vals[ci][i] for i,x in enumerate(unknown[ci]) if x==0]
     if fixed and any(x!=fixed[0] for x in fixed):ok=False;break
     # remaining partial histograms must be componentwise <= any fixed target
     if fixed:
      target=fixed[0]
      for gi,x in enumerate(unknown[ci]):
       if x and any((vals[ci][gi]//p**k)%p>(target//p**k)%p for k in range(p)):ok=False;break
      if not ok:break
    if ok and not dfs(t+1):return False
    for k,(ci,gi,h,c) in enumerate(self.inc[j]):vals[ci][gi]-=sig[j][a][k];unknown[ci][gi]+=1
    del assigned[j]
   return True
  return dfs(0)


def main():
 p=5;start=time.monotonic();counts=Counter()
 R=orbit_reps(p,True);assert len(R)==120
 for A in R:
  d,*_=moment_system(p,A);assert d==9,(A,d)
 print('120 weighted three-support orbits: moment dimension 9',flush=True)
 DAT=double_data(p);worst=0
 for k in range(3):
  for R in it.combinations(range(13),k):
   ok,cnt,bad=double_test(p,R,DAT);assert ok,(R,bad);worst=max(worst,cnt)
 print('92 retained-direction subsets: every centered double family lifts; max leaves',worst,flush=True)
 R=orbit_reps(p,False);assert len(R)==997;bad=[];dims=Counter()
 for A in R:
  d,*_=moment_system(p,A);dims[d]+=1
  if d>12:bad.append(A)
 assert dims=={12:961,13:33,14:2,15:1},dims
 print('997 four-support orbits: moment dimensions',dict(dims),flush=True)
 sets=all_sets(p);mods=kernels();total=0
 for i,A in enumerate(bad):
  C=Case(A);ck=Checker(C,sets,mods);n=0
  for z in it.product(range(p),repeat=C.dim-12):
   if not any(z):continue
   M,G=C.forms(z);R=solve_disjunctions(disjunctions(C,G),p);seen=set()
   for r in R:
    for w in enum_affine(r,p):
     if w in seen:continue
     seen.add(w);n+=1
     assert ck.check(M,w),(i,z,w)
  total+=n;counts.update(ck.counters)
  print('exception',i,'support',A,'assignments',n,'counts',dict(ck.counters),flush=True)
 assert total==20008 and counts=={'domain_pass':20008,'compatible':20008},(total,counts)
 print('PASS: all nonlifting first-moment families violate kernel congruence; assignments',total,'seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':main()
