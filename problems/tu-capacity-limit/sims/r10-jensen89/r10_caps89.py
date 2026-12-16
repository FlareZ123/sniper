"""Exact capped-R10 model, retaining free dimension five."""
import itertools as I, math, sys, time, pickle
from collections import defaultdict,deque,Counter
from functools import reduce
from r10_chambers89 import A, BASES, Model, rank, dot, vsum, det, automorphisms
from r10_poly89 import Cert
from r10_orient89 import circuits

class CapModel(Model):
 def __init__(self,caps,eps,perms):
  self.caps=tuple(caps);self.eps=tuple(eps);self.N=5+len(caps);self.m=10+len(caps);N=self.N;m=self.m
  self.A=[tuple(eps[e]*x for x in A[e])+tuple(int(e==c) for c in caps) for e in range(10)]+[tuple(0 for _ in range(5))+tuple(int(i==j) for i in range(len(caps))) for j in range(len(caps))]
  self.trees=[];self.inv=[];self.forms=[];self.forms_id={};self.tf=[];self.treq=[]
  # A basis projects to 5 independent original columns, and for each capped
  # coordinate at least one of its original/slack columns is selected. If
  # both selected, the original is among projected basis; if just original,
  # it is a cap pivot and its demand contribution is determined by the cap.
  for T,iv0 in BASES:
   for pick in I.product((0,1),repeat=sum(c not in T for c in caps)):
    ids0=list(T);ii=iter(pick); cap_pivots=[]
    for i,c in enumerate(caps):
     q=10+i if c in T or not next(ii) else c
     ids0.append(q);cap_pivots.append(q)
    ids0=tuple(sorted(ids0));iv=[]
    for e in ids0:
     if e in T:
      f=tuple(eps[e]*x for x in iv0[T.index(e)])
      z=tuple(-eps[c]*dot(f,A[c]) if q==c else 0 for c,q in zip(caps,cap_pivots));iv.append(f+z)
     elif e<10:
      iv.append(tuple(0 for _ in range(5))+tuple(int(c==e) for c in caps))
     else:
      c=caps[e-10];z=list(tuple(int(i==e-10) for i in range(len(caps))))
      if c in T:
       f=tuple(-eps[c]*x for x in iv0[T.index(c)])
       for i,(cc,q) in enumerate(zip(caps,cap_pivots)):
        if q==cc:z[i]+=-eps[cc]*dot(f,A[cc])
       iv.append(f+tuple(z))
      else:iv.append(tuple(0 for _ in range(5))+tuple(z))
    assert all(dot(f,self.A[e])==int(k==j) for k,f in enumerate(iv) for j,e in enumerate(ids0)),(ids0,iv)
    # all entries in inverse +/-1 from TU; check as well
    assert all(abs(v)<=1 for f in iv for v in f)
    ids=[]
    for f in iv:
     if f not in self.forms_id:self.forms_id[f]=len(self.forms);self.forms.append(f)
     ids.append(self.forms_id[f])
    self.trees.append(ids0);self.inv.append(iv);self.tf.append(tuple(ids));self.treq.append(sum(1<<j for j in ids))
  assert len(set(self.trees))==len(self.trees)
  self.nf=len(self.forms);self.nt=len(self.trees)
  tree_id={T:k for k,T in enumerate(self.trees)}
  self.perms=[tuple(tree_id[tuple(sorted(ep[e] for e in T))] for T in self.trees) for ep in perms]
  self.perm_bits=[tuple(1<<i for i in p) for p in self.perms]
  print('CAPMODEL',caps,'eps',eps,'dim',N,'cols',m,'bases',self.nt,'forms',self.nf,'symmetries',len(self.perms),flush=True)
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
      r=tuple(-dd[v]*x+dd[u]*y for x,y in zip(rays[u],rays[v]));g=reduce(math.gcd,r,0);r=tuple(x//g for x in r);nr.append(r);na.append(common|bit)
    assert nr or z
   for j in pos:nr.append(rays[j]);na.append(active[j])
   for j in z:nr.append(rays[j]);na.append(active[j]|bit)
   rays,active=nr,na
   assert len(set(rays))==len(rays)
  assert all(dot(self.forms[i],r)>=0 for i in forms for r in rays)
  return forms,rays,active

def classify(k,aps=None):
 # Fix sign + on capped columns by swapping their variable and slack; cap
 # set itself is permuted. Only signs of uncapped original columns matter.
 perms=automorphisms();cs=circuits()
 capslist=sorted(I.combinations(range(10),k))
 seen=set();reps=[]
 for caps in capslist:
  cc=set(caps)
  for val in I.product((1,-1),repeat=10-k):
   iv=iter(val);e=tuple(1 if i in cc else next(iv) for i in range(10));key=(caps,e)
   if key in seen:continue
   if any(min(d:=[x*y for i,(x,y) in enumerate(zip(c,e)) if x and i not in cc])>0 or max(d)<0 for c in cs if not any(c[i] for i in cc)):
    continue
   orbit=set();st=[]
   for p in perms:
    nc=tuple(sorted(p[i] for i in caps));ncs=set(nc)
    for s in (1,-1):
     ne=[0]*10
     for i,j in enumerate(p):ne[j]=1 if j in ncs else s*e[i]
     orbit.add((nc,tuple(ne)))
     if nc==caps and tuple(ne)==e:
      # cap reflection when s=-1, swap the original/slack columns.
      mp=[]
      for i,j in enumerate(p):
       mp.append(10+caps.index(j) if j in cc and s==-1 else j)
      for i in caps:
       j=p[i];mp.append(j if s==-1 else 10+caps.index(j))
      st.append(tuple(mp))
   assert not (orbit&seen);seen|=orbit
   reps.append((caps,e,tuple(st),len(orbit)))
 print('CAPS',k,'pointed',len(seen),'orbits',len(reps),[(i,c,''.join('+' if x==1 else '-' for x in e),len(st),n) for i,(c,e,st,n) in enumerate(reps)],flush=True)
 return reps

if __name__=='__main__':
 k=int(sys.argv[1]);reps=classify(k)
 if len(sys.argv)>2:
  i=int(sys.argv[2]);c,e,st,n=reps[i];m=CapModel(c,e,st);s=Cert(m);m.traverse(int(sys.argv[3]) if len(sys.argv)>3 else None,s.oncell);print('CAP CERT END',i,s.ncell,'simplices',s.nsimplex,'PSD',s.npsd,'walls',s.nwall,'monotonicity',s.nmono,flush=True)
