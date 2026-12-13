"""Bounded-offset branch for all five remaining equal-weight patterns."""
from tangent_spectral import *
from itertools import product

def residue_masks(w,H,beta,ns,vs):
 r=len(w);assert r==7 and tuple(w)==tuple([F(7,3)]*5+[F(14,3),F(7)]) and beta==F(3,4)
 # Derive the projected moment and singleton congruence directly.
 sing=next(i for i,X in enumerate(ns)if X[6]);ok,y,R,b=system(w,H,beta,[ns[sing]]);assert all(x%7==0 for x in R[0]) and b[0]%7==0
 assert R[1][-1]==-88
 a=[(x//7-93*y)%132 for x,y in zip(R[0],R[1])];z=(b[0]//7-93*b[1])%132
 assert all(x%11==0 for x in a)and z%11==0
 a=[x//11 for x in a];z//=11;assert a[5:]==[8,0,0,0] and sum(a[:5])==8
 hw=[sum(w[b if a==i else a]for a,b in H if i in(a,b))for i in range(r)];adj=[F(3,7)**2*w[i]*(hw[i]+w[i])for i in range(r)];assert all(x.denominator==1 for x in adj)and adj[5:]==[6,9]
 target=(z-sum(x*y for x,y in zip(a,adj))-12)%12;target=int(target)
 n=len(ns);ms=[sum(x<<i for i,x in enumerate(v))for v in ns];vm=[sum(1<<i for i,p in enumerate(v)if p)for v in vs]
 trip=[(i,tuple(a for a in range(5)if X[a]))for i,X in enumerate(ns)if not X[5] and not X[6]];pair=[(i,next(a for a in range(5)if X[a]))for i,X in enumerate(ns)if X[5]];assert len(trip)==10 and len(pair)==5
 # All z_C can be translated to zero; z_B remains even. One A coefficient is 1.
 j=a[:5].index(1);ix=[i for i in range(5)if i!=j];allowed=set();raw=0;feasible=set()
 # Restrict only actual graph automorphism transpositions among labels 0..4.
 E=set(H);twins=[(i,k)for i,k in combinations(range(5),2)if all((tuple(sorted((i,x)))in E)==(tuple(sorted((k,x)))in E)for x in range(7)if x not in(i,k))]
 for zs in product(range(12),repeat=4):
  q=sum(a[i]*v for i,v in zip(ix,zs));zz=[0]*5
  for i,v in zip(ix,zs):zz[i]=v
  for zB in range(0,12,2):
   zz[j]=(target-q-2*zB)%12
   if any(zz[i]>zz[k]for i,k in twins):continue
   raw+=1;m=1<<sing
   for i,t in trip:
    if sum(zz[k]for k in t)%12==0:m|=1<<i
   for i,k in pair:
    if (zz[k]+zB)%12==0:m|=1<<i
   if m in allowed:continue
   allowed.add(m)
   vv=[v for v,mask in zip(vs,vm)if mask&m==mask]
   if vv:feasible.add(m)
 cnt=Counter();rem=[]
 for m in sorted(feasible):
  vv=[v for v,mask in zip(vs,vm)if mask&m==mask];good=[i for i in range(n)if any(v[i]for v in vv)];nn=[ns[i]for i in good];vv=[tuple(v[i]for i in good)for v in vv]
  status=check_restricted(w,beta,H,nn,vv);cnt[status]+=1
  if status=='survivor':rem.append((m,[ns[i]for i in range(n)if m>>i&1]))
 return raw,len(allowed),len(feasible),cnt,rem

