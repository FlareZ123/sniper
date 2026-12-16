#!/usr/bin/env python3
"""Extend exact field-uniform small-direction exclusion to 5 and 6 colors.
Only the aligned six-distinct-label all-double pattern survives.
Uses the checked equations and arithmetic from verify_small_directions44.py.
"""
from verify_small_directions44 import *

def madd(a,b):
 c=a.copy()
 for e,v in b.items():
  c[e]=eadd(c.get(e,Z),v)
  if c[e]==Z:del c[e]
 return c

def msub(a,b):return madd(a,{e:(-v[0],-v[1]) for e,v in b.items()})
def mmul(a,b):
 c={}
 for e,v in a.items():
  for f,w in b.items():
   z=e+f;c[z]=eadd(c.get(z,Z),emul(v,w))
 return {e:v for e,v in c.items() if v!=Z}
def mprimitive(row):
 support=[e for a in row for e in a]
 if not support:return row
 m=min(support);q=unit_part(reduce(gcd,(abs(x) for a in row for v in a.values() for x in v),0))
 return [{e-m:(v[0]//q,v[1]//q) for e,v in a.items()} for a in row]
def mcomplex(a):return (len(a),sum(abs(e)+norm(v) for e,v in a.items()))
def mixed_check(term,fixed,unknown,M,d,res):
 assert d==2
 i=next(i for i in range(d) if any(r[i] for r in res));j=1-i
 assert all(r[j]==0 and r[i]%3==0 for r in res) and any(abs(r[i])==3 for r in res)
 counts=Counter()
 for k in range(3):
  def mon(e):
   v=transform(e,M,d);return {v[j]:OMEGA[(k*v[i])%3]}
  A=build_rows(term,fixed,unknown,mon,lambda x:{0:(x,0)},{},madd,msub)
  ws=elimination(A,len(unknown),{},mmul,msub,mprimitive,mcomplex)
  W=[{e-min(w):v for e,v in w.items()} for w in ws]
  unit=[norm(next(iter(w.values()))) for w in W if len(w)==1]
  g=reduce(gcd,unit,0)
  assert g and g==unit_part(g),(M,k,g,W)
  counts[g]+=1
 return counts

def witnesses(term,fixed,unknown,M,d):
 mon=lambda e:{transform(e,M,d):1}
 A=build_rows(term,fixed,unknown,mon,lambda x:{(0,)*d:x},{},ladd,lsub)
 return [lshift(w,d) for w in elimination(A,len(unknown),{},lmul,lsub,lambda r:lprimitive(r,d),lcomplex)]

SPECIAL={
 (0,0,1,1,0,0,2,2,3,3,4,5):'specialize-one',
 (0,0,1,1,0,2,3,3,4,4,5,5):'specialize-one',
 (0,0,1,1,2,2,3,3,4,4,5,5):'aligned-all-double',
 (0,0,1,2,0,1,3,3,4,4,5,2):'polynomial-combination',
 (0,0,1,2,1,3,4,4,5,5,2,3):'polynomial-combination',
 (0,0,1,2,1,3,4,5,2,5,3,4):'monomial',
 (0,1,2,3,0,1,3,2,2,0,4,5):'difference',
 (0,1,2,3,0,2,4,5,3,5,4,1):'monomial',
}

def check_special(pat):
 n,term,fixed,rels,unk=setup(pat,6);d,M,res=torus(rels,n)
 W=witnesses(term,fixed,unk,M,d)
 def need(w):
  assert w in W or {e:-v for e,v in w.items()} in W, (pat,w)
  return w
 if pat in ((0,0,1,1,0,0,2,2,3,3,4,5),(0,0,1,1,0,2,3,3,4,4,5,5)):
  assert d==1
  need({(0,):-1,(1,):1})
  A=build_rows(term,fixed,unk,lambda e:ONE,lambda x:(x,0),Z,eadd,esub)
  ws=elimination(A,len(unk),Z,emul,esub,eprimitive,norm)
  g=reduce(gcd,map(norm,ws),0)
  assert g and g==unit_part(g),(pat,g)
  return 'specialize-one'
 if pat==(0,0,1,2,0,1,3,3,4,4,5,2):
  a=need({(0,0,0):1,(0,0,1):-1,(0,1,0):-1})
  b=need({(0,0,0):1,(0,0,1):-1,(1,0,0):-1})
  c=need({(0,0,0):-1,(1,0,0):1,(1,1,0):-1})
  e=need({(0,0,0):-1,(0,0,1):1,(2,0,1):-1})
  x={(1,0,0):1};assert ladd(ladd(e,b),lmul(x,lsub(c,lmul(x,a))))=={(1,0,0):-2}
  return 'polynomial-combination'
 if pat==(0,0,1,2,1,3,4,4,5,5,2,3):
  a=need({(0,0,0):-1,(1,0,0):1,(1,0,1):-1})
  b=need({(0,0,0):1,(0,1,0):-1,(1,0,0):-1})
  c=need({(0,1,0):1,(2,0,1):-1,(2,0,2):1})
  xz={(1,0,1):1};assert lsub(ladd(c,lmul(xz,a)),ladd(a,b))=={(0,1,0):2}
  return 'polynomial-combination'
 if pat==(0,0,1,1,2,2,3,3,4,4,5,5):return 'aligned-all-double'
 # Deliberately discard the residual scalar relations in the other 3 cases.
 return free_check(term,fixed,unk,M,d)

def main():
 check_symmetries()
 for q,total,nr in ((5,971568,1973),(6,1084761,2195)):
  reps=representatives(q,total);assert len(reps)==nr
  tor=Counter();fr=Counter();mix=Counter();special=Counter();ss=set()
  for pat in reps:
   if q==6 and pat in SPECIAL:
    r=check_special(pat);assert r==SPECIAL[pat]
    special[r]+=1;ss.add(pat);continue
   n,term,fixed,rels,unk=setup(pat,q);d,M,res=torus(rels,n)
   if res:
    if d==1:
     assert all(r[0]%3==0 for r in res) and any(abs(r[0])==3 for r in res)
     tor.update(torsion_check(term,fixed,unk,M,d))
    else:mix.update(mixed_check(term,fixed,unk,M,d,res))
   else:fr[free_check(term,fixed,unk,M,d)]+=1
  print('directions',q,'patterns',total,'reps',nr,'torsion norms',dict(tor),
        'free',dict(fr),'mixed norms',dict(mix),'special',dict(special),flush=True)
  assert (sum(tor.values())+sum(mix.values()))//3+sum(fr.values())+sum(special.values())==nr
  if q==6:
   assert ss==set(SPECIAL) and special['aligned-all-double']==1
  else:assert not special
 print('PASS: no <=5 directions; 6 directions only in the aligned all-double orbit')
if __name__=='__main__':main()
