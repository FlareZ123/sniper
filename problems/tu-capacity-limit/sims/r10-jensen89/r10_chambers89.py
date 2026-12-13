"""Exact R10 chamber enumeration; generalization of Agent85 normal-fan method."""
import itertools as I, math, sys, time, pickle
from collections import defaultdict,deque,Counter
from functools import reduce
from fractions import Fraction as F

A=tuple(tuple(int(i==j) for i in range(5)) for j in range(5))+tuple(tuple(-int(i==j)+int(i==(j+1)%5)+int(i==(j-1)%5) for i in range(5)) for j in range(5))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def vsum(a,n=5):return tuple(sum(x[i] for x in a) for i in range(n))
def primitive(a):
 g=reduce(math.gcd,a,0); assert g
 return tuple(x//g for x in a)
def rank(a):
 a=[list(r) for r in a];r=0
 if not a:return 0
 for j in range(len(a[0])):
  t=next((k for k in range(r,len(a)) if a[k][j]),None)
  if t is None:continue
  a[r],a[t]=a[t],a[r]
  for k in range(r+1,len(a)):
   if not a[k][j]:continue
   p,q=a[r][j],a[k][j];a[k]=[p*x-q*y for x,y in zip(a[k],a[r])];g=reduce(math.gcd,a[k],0)
   if g>1:a[k]=[x//g for x in a[k]]
  r+=1
  if r==len(a):break
 return r

def det(M):
 n=len(M)
 if n==0:return 1
 if n==1:return M[0][0]
 return sum((-1)**i*M[0][i]*det([r[:i]+r[i+1:] for r in M[1:]]) for i in range(n) if M[0][i])

def checktu():
 count=0
 for k in range(1,6):
  for rs in I.combinations(range(5),k):
   for cs in I.combinations(range(10),k):
    z=det([[A[c][r] for c in cs] for r in rs]);assert abs(z)<=1
    count+=1
 print('TU minors',count,flush=True)

def inverse(T):
 B=[list(r) for r in zip(*[A[i] for i in T])];d=det(B)
 if not d:return None
 assert abs(d)==1
 inv=tuple(tuple((-1)**(i+j)*d*det([r[:i]+r[i+1:] for k,r in enumerate(B) if k!=j]) for j in range(5)) for i in range(5))
 assert all(dot(f,A[e])==int(k==j) for k,f in enumerate(inv) for j,e in enumerate(T));return inv

BASES=[(t,inv) for t in I.combinations(range(10),5) if (inv:=inverse(t)) is not None]

def automorphisms(signed=False):
 ids={a:i for i,a in enumerate(A)}
 if signed:ids.update({tuple(-x for x in a):i+10 for i,a in enumerate(A)})
 out=[]
 for T,_ in BASES:
  for p in I.permutations(T):
   for eps in (I.product((1,-1),repeat=5) if signed else [(1,)*5]):
    cols=[tuple(s*x for x in A[i]) for i,s in zip(p,eps)]
    mp=[]
    for a in A:
     c=tuple(sum(a[j]*cols[j][i] for j in range(5)) for i in range(5))
     if c not in ids:break
     mp.append(ids[c])
    else:
     assert len(set(i%10 for i in mp))==10;out.append(tuple(mp))
 return out

class Model:
 def __init__(self,eps=(1,)*10,perms=None):
  self.N=5;self.m=10;self.eps=eps;self.A=[tuple(s*x for x in a) for s,a in zip(eps,A)]
  self.trees=[];self.inv=[];self.forms=[];self.forms_id={};self.tf=[];self.treq=[]
  for T,inv in BASES:
   iv=[tuple(eps[e]*x for x in f) for e,f in zip(T,inv)];ids=[]
   for f in iv:
    if f not in self.forms_id:self.forms_id[f]=len(self.forms);self.forms.append(f)
    ids.append(self.forms_id[f])
   self.trees.append(T);self.inv.append(iv);self.tf.append(tuple(ids));self.treq.append(sum(1<<j for j in ids))
  self.nf=len(self.forms);self.nt=len(self.trees)
  if perms is None:perms=automorphisms()
  tree_id={T:k for k,T in enumerate(self.trees)}
  self.perms=[tuple(tree_id[tuple(sorted(ep[e] for e in T))] for T in self.trees) for ep in perms]
  self.perm_bits=[tuple(1<<i for i in p) for p in self.perms]
  print('MODEL','dim',self.N,'cols',self.m,'bases',self.nt,'forms',self.nf,'symmetries',len(self.perms),flush=True)
 def dots(self,b):return tuple(dot(f,b) for f in self.forms)
 def mask_from_dots(self,dd):
  s=sum(1<<i for i,x in enumerate(dd) if x>0)
  return tuple(k for k,t in enumerate(self.treq) if t&s==t)
 def mask(self,b):return self.mask_from_dots(self.dots(b))
 def canon(self,mask):return min(sum(p[i] for i in mask) for p in self.perm_bits)
 def initial(self):
  for t in range(2,100):
   x=tuple(sum(t**i*a[j] for i,a in enumerate(self.A)) for j in range(self.N));d=self.dots(x)
   if all(d):return self.mask_from_dots(d)
  raise AssertionError('no generic interior')
 def chamber(self,mask):
  T=self.trees[mask[0]];base=list(self.tf[mask[0]]);forms=base+sorted(set(i for k in mask for i in self.tf[k])-set(base));rays=[self.A[e] for e in T];active=[((1<<self.N)-1)^(1<<j) for j in range(self.N)]
  for k,i in enumerate(forms[self.N:],self.N):
   f=self.forms[i];dd=[dot(f,r) for r in rays];pos=[j for j,d in enumerate(dd) if d>0];nr=[];na=[];nz=[j for j,d in enumerate(dd) if d<0];z=[j for j,d in enumerate(dd) if d==0];bit=1<<k
   assert pos
   if nz:
    for u in pos:
     for v in nz:
      common=active[u]&active[v]
      if common.bit_count()<self.N-2:continue
      if any(j!=u and j!=v and a&common==common for j,a in enumerate(active)):continue
      r=primitive(tuple(-dd[v]*x+dd[u]*y for x,y in zip(rays[u],rays[v])));nr.append(r);na.append(common|bit)
    assert nr or z
   for j in pos:nr.append(rays[j]);na.append(active[j])
   for j in z:nr.append(rays[j]);na.append(active[j]|bit)
   rays,active=nr,na
   assert len(set(rays))==len(rays)
  assert all(dot(self.forms[i],r)>=0 for i in forms for r in rays)
  return forms,rays,active
 def facets(self,forms,rays,active):
  out={}
  for k,i in enumerate(forms):
   f=tuple(j for j,a in enumerate(active) if a>>k&1)
   if len(f)<self.N-1 or f in out:continue
   if rank([rays[j] for j in f])==self.N-1:out[f]=i
  return out
 def across(self,rays,face,bd):
  d=[self.dots(rays[j]) for j in face];n=len(d);identical=[all(dd[i]==0 for dd in d) for i in range(self.nf)]
  for t in range(1,1+(n-1)*self.nf+2):
   qd=tuple(sum(t**j*dd[i] for j,dd in enumerate(d)) for i in range(self.nf))
   if all(a or b for a,b in zip(qd,identical)):break
  else:raise AssertionError('no generic facet point')
  assert all(bd[i] for i,v in enumerate(identical) if v)
  M=1+max(abs(a)//abs(b) for a,b in zip(bd,qd) if b)
  nd=[M*a-b for a,b in zip(qd,bd)];assert all(nd)
  return self.mask_from_dots(nd)
 def traverse(self,maxcells=None,oncell=None,checkpoint=None):
  if checkpoint:
   try:
    q,known,seen,totalr,totalf,outer,maxr,counts=pickle.load(open(checkpoint,'rb'))
   except FileNotFoundError:checkpoint0=True
   else:checkpoint0=False
  else:checkpoint0=True
  if checkpoint0:
   mask=self.initial();q=deque([mask]);known={self.canon(mask)};seen=0;totalr=0;totalf=0;outer=0;maxr=0;counts=Counter()
  start=time.time();oldseen=seen
  while q:
   mask=q.popleft();forms,rays,active=self.chamber(mask);bd=self.dots(vsum(rays,self.N));assert self.mask_from_dots(bd)==mask
   faces=self.facets(forms,rays,active);neigh=[]
   for face,fi in faces.items():
    m=self.across(rays,face,bd);neigh.append((face,fi,m))
    if not m:outer+=1;continue
    key=self.canon(m)
    if key not in known:known.add(key);q.append(m)
   if oncell:oncell(mask,forms,rays,active,neigh)
   seen+=1;totalr+=len(rays);totalf+=len(faces);maxr=max(maxr,len(rays));counts[len(rays)]+=1
   if seen%100==0 or seen==1:print('at',seen,'known',len(known),'queue',len(q),'rays',totalr,'maxr',maxr,'facets',totalf,'outer',outer,'elapsed',round(time.time()-start,1),flush=True)
   if maxcells and seen-oldseen>=maxcells:break
  if checkpoint:pickle.dump((q,known,seen,totalr,totalf,outer,maxr,counts),open(checkpoint,'wb'))
  print('END','seen',seen,'known',len(known),'queue',len(q),'rays',totalr,'maxr',maxr,'facets',totalf,'outer',outer,'sizes',dict(counts),flush=True)
  return seen,len(known),len(q)

if __name__=='__main__':
 checktu();m=Model();m.traverse(int(sys.argv[1]) if len(sys.argv)>1 else None,checkpoint='/tmp/r10_fan.pickle')
