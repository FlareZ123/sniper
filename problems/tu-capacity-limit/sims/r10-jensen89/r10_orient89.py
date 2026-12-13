"""Classify pointed orientations of R10; run exact certificates."""
import itertools as I, sys, time
from r10_chambers89 import A, BASES, Model, checktu, dot, automorphisms
from r10_poly89 import Cert

def circuits():
 out=set()
 for T,inv in BASES:
  for e,a in enumerate(A):
   if e in T:continue
   c=[0]*10;c[e]=1
   for j,f in zip(T,inv):c[j]=-dot(f,a)
   assert all(abs(v)<=1 for v in c)
   assert all(sum(x*a[i] for x,a in zip(c,A))==0 for i in range(5))
   if next(x for x in c if x)!=1:c=[-x for x in c]
   out.add(tuple(c))
 return sorted(out)

def pointed(eps,cs):
 for c in cs:
  d=[x*y for x,y in zip(c,eps) if x]
  if min(d)>0 or max(d)<0:return False
 return True

def orientations(perms):
 cs=circuits();print('CIRCUITS',len(cs),'sizes', {k:sum(sum(x!=0 for x in c)==k for c in cs) for k in range(2,7)},flush=True)
 pts={e for e in I.product((1,-1),repeat=10) if pointed(e,cs)}
 print('POINTED',len(pts),flush=True)
 def image(e,p):
  out=[0]*10
  for i,j in enumerate(p):out[j]=e[i]
  return tuple(out)
 seen=set();reps=[]
 for e in sorted(pts,reverse=True):
  if e in seen:continue
  orbit={tuple(s*x for x in image(e,p)) for p in perms for s in (1,-1)}
  assert orbit<=pts and not (seen&orbit);seen|=orbit
  st=[p for p in perms if image(e,p)==e]
  # The -I equivalence maps eps to -eps. A permutation mapping eps to -eps
  # followed by -I also stabilizes the orientation, same basis permutation.
  st += [p for p in perms if image(e,p)==tuple(-x for x in e)]
  reps.append((e,st,len(orbit)))
 assert seen==pts
 print('ORIENTATIONS',len(reps),[(i,''.join('+' if x==1 else '-' for x in e),len(st),n) for i,(e,st,n) in enumerate(reps)],flush=True)
 return reps

if __name__=='__main__':
 checktu();perms=automorphisms();reps=orientations(perms)
 if len(sys.argv)>1:
  i=int(sys.argv[1]);e,st,n=reps[i];print('ORBIT',i,'eps',e,'stabilizer',len(st),'size',n,flush=True)
  m=Model(e,st);s=Cert(m);m.traverse(None,s.oncell);print('CERT END',i,s.ncell,'simplices',s.nsimplex,'PSD',s.npsd,'walls',s.nwall,'monotonicity',s.nmono,flush=True)
