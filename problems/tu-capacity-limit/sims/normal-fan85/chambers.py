"""Exact chamber traversal via complete vertex normal fans and double description."""
import itertools as I, math, sys, time
from collections import defaultdict,deque,Counter
from functools import reduce
from dataclasses import dataclass
import numpy as np


def dot(a,b):return sum(x*y for x,y in zip(a,b))
def vadd(a,b):return tuple(x+y for x,y in zip(a,b))
def vsum(a,n):return tuple(sum(x[i] for x in a) for i in range(n))
def primitive(a):
 g=reduce(math.gcd,a,0);assert g
 return tuple(x//g for x in a)
def neg(a):return tuple(-x for x in a)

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

class Model:
 def __init__(self,caps,rev=()):
  self.caps=tuple(sorted(caps));self.rev=tuple(sorted(rev));E=[];v=6
  for e in range(9):
   i,j=e//3,e%3+3
   if e in caps:E.extend([(i,v),(j,v)]);v+=1
   else:E.append((j,i) if e in rev else (i,j))
  self.E=E;self.N=v-1;self.m=len(E);self.V=v
  self.A=[tuple(int(k==i)-int(k==j) for k in range(self.N)) for i,j in E]
  self.trees=[];self.inv=[];self.forms=[];self.forms_id={};self.tf=[];self.treq=[]
  for T in I.combinations(range(self.m),self.N):
   roots=list(range(v));adj=[[] for i in range(v)]
   def find(i):
    while roots[i]!=i:i=roots[i]
    return i
   for e in T:
    i,j=E[e];a,b=find(i),find(j)
    if a==b:break
    roots[a]=b;adj[i].append((j,e));adj[j].append((i,e))
   else:
    inv=[];ids=[]
    for e in T:
     i,j=E[e];seen={i};stack=[i]
     while stack:
      u=stack.pop()
      for w,k in adj[u]:
       if k!=e and w not in seen:seen.add(w);stack.append(w)
     f=tuple(int(k in seen)-int(v-1 in seen) for k in range(self.N));inv.append(f)
     if f not in self.forms_id:self.forms_id[f]=len(self.forms);self.forms.append(f)
     ids.append(self.forms_id[f])
    assert all(dot(f,self.A[e])==int(k==j) for k,f in enumerate(inv) for j,e in enumerate(T))
    self.trees.append(T);self.inv.append(inv);self.tf.append(tuple(ids));self.treq.append(sum(1<<j for j in ids))
  self.nf=len(self.forms);self.nt=len(self.trees);self.form_np=np.array(self.forms,dtype=np.int64)
  print('MODEL',caps,'rev',rev,'dim',self.N,'arcs',self.m,'trees',self.nt,'forms',self.nf,flush=True)
  # graph automorphisms of the original bipartite graph preserving capped set and orientations
  self.perms=[];tree_id={T:k for k,T in enumerate(self.trees)};edge_id={e:k for k,e in enumerate(E)}
  for tr in (0,1):
   for p in I.permutations(range(3)):
    for q in I.permutations(range(3)):
     vperm=tuple(p[i]+3*tr for i in range(3))+tuple(q[j]+3*(1-tr) for j in range(3))
     eperm=tuple((p[i//3]*3+q[i%3]) if not tr else (q[i%3]*3+p[i//3]) for i in range(9))
     if {eperm[e] for e in caps}!=set(caps):continue
     cp={e:6+j for j,e in enumerate(self.caps)}
     vp=vperm+tuple(cp[eperm[e]] for e in self.caps)
     ep=[edge_id.get((vp[i],vp[j]),-1) for i,j in E]
     if min(ep)<0:continue
     tp=tuple(tree_id[tuple(sorted(ep[e] for e in T))] for T in self.trees)
     self.perms.append(tp)
  # Global reflection on all capped edge flows (all graph edges subdivided) preserves the count, maps basis by swapping the two half edges.
  if len(caps)==9:
   ep=[i^1 for i in range(self.m)];flip=tuple(tree_id[tuple(sorted(ep[e] for e in T))] for T in self.trees)
   self.perms.extend([tuple(flip[i] for i in tp) for tp in self.perms[:]])
  self.perm_bits=[tuple(1<<i for i in tp) for tp in self.perms]
  print('symmetries',len(self.perms),flush=True)
 def dots(self,b):
  if max(map(abs,b),default=0)<2**58//self.N:return tuple(map(int,self.form_np@np.array(b,dtype=np.int64)))
  return tuple(dot(f,b) for f in self.forms)
 def mask_from_dots(self,dd):
  s=sum(1<<i for i,x in enumerate(dd) if x>0)
  return tuple(k for k,t in enumerate(self.treq) if t&s==t)
 def mask(self,b):return self.mask_from_dots(self.dots(b))
 def canon(self,mask):return min(sum(p[i] for i in mask) for p in self.perm_bits)
 def initial(self):
  # sum columns with deterministic distinct powers gives positive flow and generic demand
  for t in range(2,100):
   x=tuple(sum(t**i*a[j] for i,a in enumerate(self.A)) for j in range(self.N));d=self.dots(x)
   if all(d):return self.mask_from_dots(d)
  raise AssertionError('could not find generic interior')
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
  # group equal ray sets; discard faces of rank smaller than dim-1
  out={}
  for k,i in enumerate(forms):
   f=tuple(j for j,a in enumerate(active) if a>>k&1)
   if len(f)<self.N-1 or f in out:continue
   if rank([rays[j] for j in f])==self.N-1:out[f]=i
  return out
 def across(self,rays,face,bd):
  qrs=[rays[j] for j in face];n=len(qrs);d=[self.dots(r) for r in qrs];identical=[all(dd[i]==0 for dd in d) for i in range(self.nf)]
  # choose positive generic weights; every nonidentical polynomial has finitely many roots
  for t in range(1,1+(n-1)*self.nf+2):
   qd=tuple(sum(t**j*dd[i] for j,dd in enumerate(d)) for i in range(self.nf))
   if all(a or b for a,b in zip(qd,identical)):break
  else:raise AssertionError('no generic facet point')
  assert all(bd[i] for i,v in enumerate(identical) if v)
  M=1+max(abs(a)//abs(b) for a,b in zip(bd,qd) if b)
  nd=[M*a-b for a,b in zip(qd,bd)];assert all(nd)
  return self.mask_from_dots(nd)
 def traverse(self,maxcells=None,oncell=None):
  mask=self.initial();q=deque([mask]);known={self.canon(mask)};seen=0;totalr=0;totalf=0;outer=0;maxr=0;start=time.time();counts=Counter()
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
   if maxcells and seen>=maxcells:break
  print('END','seen',seen,'known',len(known),'queue',len(q),'rays',totalr,'maxr',maxr,'facets',totalf,'outer',outer,'sizes',dict(counts),flush=True)
  return seen,len(known),len(q)

if __name__=='__main__':
 caps=tuple(map(int,sys.argv[1])) if len(sys.argv)>1 and sys.argv[1]!='-' else ()
 m=Model(caps);m.traverse(int(sys.argv[2]) if len(sys.argv)>2 else None)
