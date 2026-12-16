#!/usr/bin/env python3
"""Integer-only replay for two-weight heavy-class refinements."""
from verify_anchor11 import *
@lru_cache(None)
def counts(pp):
 c=[1]+[0]*len(pp)
 for s in pp:
  for k in range(len(pp),0,-1):c[k]+=s*c[k-1]
 return c

def heavy(u,h,q,z,anchor=False,marked=False):
 assert 1<=q<=u and len(z)==5 and all(type(x)==int for x in z) and z[4]<=0
 m=u+2*h;ws=(1,)*u+(2,)*h;F=[f for k,c,f in factors(m,ws)];best=None
 HP=partitions(h)
 for pp in partitions(u-q if anchor else u):
  if len(pp)>q:continue
  if anchor:
   assert not marked
   X=(0,1,0,0);H=(1,2,0,0);T=(0,2,1,0)
   base=dot(z[:4],mul(yp(m-q),power(H,q)))+z[4]*edge(pp)
   C=counts(pp);V={}
   for K in range(h+1):
    for k in range(len(C)):
     if K==k==0:continue
     v=min(dot(z[:4],mul(mul(mul(yp(m-2*K-k-t),power(X,k)),power(H,t)),power(T,K)))+(z[4]*t if K==0 and k==1 else 0) for t in range(q-k+1))
     V[K,k]=min(v,0) if K and k else v
   val=min(base+sum(a*b*V[K,k] for K,a in enumerate(counts(p)) for k,b in enumerate(C) if K or k) for p in HP)
  else:
   S=subs(pp);base=dot(z[:4],mul(F[0],unit(u,pp)))+z[4]*(edge(pp)-comb(q,2))
   V=[{s:dot(z[:4],mul(f,unit(u,s))) for s in S} for f in F]
   if not marked:
    M=[min(v.values()) for v in V];val=min(base+sum(c*M[k] for k,c in enumerate(counts(p)) if k) for p in HP)
   else:
    val=None
    for T in S:
     tc=Counter(T);O=tuple(sorted((Counter(pp)-tc).elements()));ins=subs(T);outs=subs(O)
     # All possible (S, S intersection T) pairs, via independent inside/outside submultisets.
     pairs=[(tuple(sorted(a+b)),a) for a in ins for b in outs]
     for p in HP:
      b=p[-1];C=counts(p[:-1]);v=base+b*V[1][T]+sum(c*min(V[k][s]+b*V[k+1][a] for s,a in pairs) for k,c in enumerate(C) if k)
      val=v if val is None else min(val,v)
  best=val if best is None else min(best,val)
 assert best is not None
 return best

def verify_heavy(path,open_cases=None):
 D=json.load(open(path));M=D['m'];rows=D['rows'];covered=[];worst=None
 for u,h,q,kind,z in rows:
  assert u+2*h==M and kind in ['heavy','anchor','marked']
  key=((1,)*u+(2,)*h,q);assert key not in covered;covered.append(key)
  v=heavy(u,h,q,z,kind=='anchor',kind=='marked');assert v>0,(key,v);worst=v if worst is None else min(v,worst)
  print('PASS heavy',u,h,q,kind,v,flush=True)
 if open_cases is not None:assert set(covered)==set(open_cases),(covered,open_cases)
 print('PASS refinement',len(rows),'minimum margin',worst,flush=True)
if __name__=='__main__':
 if len(sys.argv)>2:verify_heavy(sys.argv[1],verify(sys.argv[2]))
 else:verify_heavy(sys.argv[1])
