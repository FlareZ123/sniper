"""Fast enumeration; every floating-discovered rejection is exact-certified."""
from six_gate import *
import numpy as np
import pickle, sys

# Shared structural cache ignores labels (the physical matrix does not depend on them).
@lru_cache(maxsize=100000)
def diag_fail(d,ds,E,rs,edges,rem,factors):
 n=len(ds);e=len(E);R=F(2,3)-F(1,d);c=1/R;x0=R*(1-R)
 hs=[H(r) for r in rs];D=[c+hs[i]+hs[j] for i,j in E]
 s=[rem[i]*factors[i]*hs[i] for i in range(n)];S=sum(s)+(T-e)*c*6/(c+6)
 g0=[aff_g(d,r,1,3,1)[0] for r in rs]
 def mat(conv):
  M=[[conv(ds[i]*hs[i]) if i==j else conv(0) for j in range(n)] for i in range(n)]
  for (i,j),a in zip(E,D):
   for u,v in [(i,i),(i,j),(j,i),(j,j)]:M[u][v]-=conv(hs[u]*hs[v]/a)
  for i,j,k in edges:
   h=conv(k*H(rs[i],rs[j]));M[i][i]+=h;M[j][j]+=h;M[i][j]-=h;M[j][i]-=h
  if S:
   for i in range(n):
    M[i][i]+=conv(s[i])
    for j in range(n):M[i][j]-=conv(s[i]*s[j]/S)
  return M
 # Use approximate inverse only to propose exact Cauchy witness vectors.
 try:V=np.linalg.inv(np.array(mat(float)))
 except np.linalg.LinAlgError:return False
 trials=[]
 for i in range(n):
  if V[i,i]>=float(g0[i])-1e-12:trials.append((i,None,V[:,i]))
 for a,(i,j) in enumerate(E):
  h,k=float(hs[i]),float(hs[j]);dd=float(D[a]);v=h*V[:,i]+k*V[:,j]
  if 1/dd+(h*v[i]+k*v[j])/dd**2>=float(x0)-1e-12:trials.append((a,(i,j),v))
 if not trials:return False
 M=mat(F)
 for i,j,v in trials:
  scale=max(abs(v));
  if not np.isfinite(scale) or scale==0:continue
  w=[int(round(float(a/scale)*10**7)) for a in v]
  if not any(w):continue
  energy=sum(w[i]*M[i][j]*w[j] for i in range(n) for j in range(n))
  assert energy>0
  if j is None:
   if w[i]*w[i]>=g0[i]*energy:return True
  else:
   a,b=j;f=hs[a]*w[a]+hs[b]*w[b]
   if 1/D[i]+f*f/(D[i]**2*energy)>=x0:return True
 return False


@lru_cache(None)
def per_stub(d,r,s,a,k):
 # A-grounded hidden Schur complement after deleting z,w's other hidden neighbors.
 # At least s-a-k incidences of w reach hidden vertices other than z.
 h=H(r,s)
 D=a*H(s)+k*h+(s-a-k)*max(ff(s,u) for u in range(3,d))
 assert D>0
 return h-k*h*h/D

@lru_cache(None)
def deep_cap(d,r,rem):
 return max(per_stub(d,r,s,0,k) for s in range(3,d) for k in range(1,min(rem,s)+1))

def refined_caps(d,ds,E,rs,net,rem,choices):
 # For a complete J, any not-yet-exposed neighbor has zero A incidences.
 # Known direct bundles use exact multiplicity; undecided cross neighbors are
 # allowed their best per-incidence cap, with their actual capacity.
 if len(E)!=T:return True
 n=len(ds);R=F(2,3)-F(1,d);threshold=F(T-1)/(T*(1-R)-1)
 sums=[a*H(r) for a,r in zip(ds,rs)]
 for i,j,k in net:
  sums[i]+=k*per_stub(d,rs[i],rs[j],ds[j],k)
  sums[j]+=k*per_stub(d,rs[j],rs[i],ds[i],k)
 cand=[([deep_cap(d,r,a)]*a if a else []) for r,a in zip(rs,rem)]
 for i,j,ks in choices:
  kmax=min(rem[i],rem[j],max(ks))
  if not kmax:continue
  poss=[k for k in ks if k<=kmax]
  if not poss:continue
  cand[i]+=[max(per_stub(d,rs[i],rs[j],ds[j],k) for k in poss)]*kmax
  cand[j]+=[max(per_stub(d,rs[j],rs[i],ds[i],k) for k in poss)]*kmax
 caps=[]
 for i,r in enumerate(rs):
  v=sums[i]+sum(sorted(cand[i],reverse=True)[:rem[i]])
  caps.append(H(r)-H(r)**2/v)
 return all(caps[i]+caps[j]>threshold for i,j in E)

@lru_cache(maxsize=20000)
def structural_leaves(d,ds,E,rs,base,rem0,choices):
 """All multiplicity configurations surviving exact-certified diagonal shorting.
 No labels, epsilon assumptions or heuristic rejection enter this cache."""
 n=len(ds);res=list(rem0);out=[]
 pairs=[(i,j,ks) for i,j,ks in choices]
 def rec(j,ed,depth):
  while j<len(pairs) and (not res[pairs[j][0]] or not res[pairs[j][1]]):j+=1
  if j==len(pairs) or depth%3==0:
   fac=[1]*n
   for i,k,ks in pairs[j:]:
    if res[i] and res[k]:fac[i]=fac[k]=2
   net=tuple(sorted(base+tuple(ed)))
   if not refined_caps(d,ds,E,rs,net,tuple(res),tuple(pairs[j:])):return
   if diag_fail(d,ds,E,rs,net,tuple(res),tuple(fac)):return
  if j==len(pairs):out.append((tuple(ed),tuple(res)));return
  i,k,ks=pairs[j]
  rec(j+1,ed,depth+1)
  for c in ks:
   if c>res[i] or c>res[k]:continue
   res[i]-=c;res[k]-=c;ed.append((i,k,c))
   rec(j+1,ed,depth+1)
   ed.pop();res[i]+=c;res[k]+=c
 rec(0,[],0)
 return tuple(out)


def fast_gen(d,comp,res,opts,B,baseedges=()):
 ds,E,labs,g,mu=comp;rs=tuple(r for r,l in labs)
 pairs=sorted((p for p,x in opts.items() if x),key=lambda p:(-max(x[0] for x in opts[p]),p))
 choices=tuple((i,j,tuple(sorted({x[0] for x in opts[i,j]}))) for i,j in pairs)
 base=tuple(sorted((i,j,k) for i,j,k,l in baseedges))
 for E0,rem in structural_leaves(d,ds,E,rs,base,tuple(res),choices):
  def assign(j,ed,b):
   if j==len(E0):yield tuple(ed),rem,b;return
   i,k,c=E0[j]
   for cc,ell,lo,hi in opts[i,k]:
    if cc!=c:continue
    bb=Bounds(max(b.lo,lo),min(b.hi,hi))
    if not bb.ok:continue
    ed.append((i,k,c,ell));yield from assign(j+1,ed,bb);ed.pop()
  yield from assign(0,[],B)


def local(d):
 survivors=[]
 for e in range(1,T+1):
  ct=[0]*4;start=time.time();local=[]
  for comp in types_for(d,e):
   ct[0]+=1
   B,known,info=init(d,comp)
   if not B.ok:continue
   ct[1]+=1
   res,opts=direct_options(d,comp,B,known)
   for ed,rem,b in fast_gen(d,comp,res,opts,B):
    ct[2]+=1
    gg=gate(d,comp,ed,rem,b,known,info)
    if gg is None:continue
    B2,known2,G=gg;ct[3]+=1;local.append((comp,ed,rem,B2.lo,B2.hi))
  print('d,e',d,e,'counts',ct,'sec',round(time.time()-start,2),'cache',diag_fail.cache_info(),flush=True)
  survivors.extend(local)
  with open(f'fast{d}-e{e}.pkl','wb') as f:pickle.dump(local,f)
 with open(f'fast{d}.pkl','wb') as f:pickle.dump(survivors,f)


def global_gate(d):
 from combine_gate import combine_survivors,flatten_surv
 out=[];ct=[0]*4;start=time.time();s=pickle.load(open(f'fast{d}.pkl','rb'))
 for cs,lo,hi in combine_survivors(s):
  ct[0]+=1
  if ct[0]%100==0:print("global progress",d,ct,"sec",round(time.time()-start,2),flush=True)
  z=flatten_surv(cs)
  if z is None:continue
  comp,ed,rem,groups=z
  B,known,info=init(d,comp)
  if not B.ok:continue
  B=Bounds(max(B.lo,lo),min(B.hi,hi))
  if not B.restrict_m(d):continue
  ct[1]+=1
  _,opts=direct_options(d,comp,B,known)
  opts={k:v for k,v in opts.items() if groups[k[0]]!=groups[k[1]]}
  for ed0,rem0,b in fast_gen(d,comp,rem,opts,B,ed):
   ct[2]+=1
   gg=gate(d,comp,ed+ed0,rem0,b,known,info)
   if gg is None:continue
   B2,known2,G=gg;ct[3]+=1;out.append((comp,ed+ed0,rem0,B2.lo,B2.hi))
  if ct[0]%500==0:print('global progress',d,ct,'sec',round(time.time()-start,2),flush=True)
 print('global',d,ct,'sec',round(time.time()-start,2),flush=True)
 assert not out, (d, out)
 with open(f'fastfull{d}.pkl','wb') as f:pickle.dump(out,f)

if __name__=='__main__':
 for d in (map(int,sys.argv[1:]) if len(sys.argv)>1 else range(12,16)):
  local(d);global_gate(d)
