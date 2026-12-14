from itertools import product
from collections import Counter
from functools import lru_cache
B=tuple(product(range(2),repeat=3))
U=tuple(v for v in product(range(3),repeat=3) if sum(v)>=2 and sum(x>0 for x in v)>=2)

def group_fams(rem,lo=0):
 if not any(rem): yield (); return
 for j in range(lo,len(U)):
  v=U[j]
  if all(v[i]<=rem[i] for i in range(3)):
   for tail in group_fams(tuple(rem[i]-v[i] for i in range(3)),j):
    yield (v,)+tail

def cred(f,i):return sum(min(v[i],sum(v)-v[i]) for v in f)

def active_ub(f,ps,i):
 return sum(v[i] for v in f if sum(v)>=3)+len({next(j for j in range(3) if j!=i and v[j]) for v,p in zip(f,ps) if sum(v)==2 and p==0 and v[i]==1})

@lru_cache(None)
def sup(f,ps):
 S={(0,0,0)}
 for v,p in zip(f,ps):
  T=[r for r in product(*(range(x+1) for x in v)) if sum(r)%2==p]
  S={tuple((a[i]+b[i])%4 for i in range(3)) for a in S for b in T}
 return S

# All marks low, or sole articulation high. All-low includes the triangular prism.
F=list(f for f in group_fams((2,2,2)) if all(cred(f,i)>=2 for i in range(3)))
for i in range(3):
 j,k=[v for v in range(3) if v!=i]
 f=tuple(sorted(tuple(2 if t in (i,s) else 0 for t in range(3)) for s in (j,k)))
 F.append(f)
assert len(F)==9
print('families',len(F), F)
Q=[]
for f in F:
 for ps in product(range(2),repeat=len(f)):
  if all(active_ub(f,ps,i)>=2 for i in range(3)):
   Q.append((f,ps,sup(f,ps)))
assert len(Q)==25
print('signed profiles',len(Q),'supports',len({frozenset(s) for _,_,s in Q}), 'sizes', Counter(len(s) for _,_,s in Q))

# Represent local type by arbitrary p, g (baseline high offset), d (flipped).
def local(p,g,d):
 X=[x for x in B if sum(x)%2 != sum(p)%2]
 rows=[{} for _ in range(3)]
 options={}
 for x in X:
  L=[]
  for y in B:
   r=[x[j]+y[j]+y[(j+1)%3] for j in range(3)]
   f=tuple(r[j]%2^p[j] for j in range(3))
   assert sum(f)%2==1
   q=tuple((r[j]//2)%2 ^ (d[j] if f[j] else g[j]) for j in range(3))
   if any(f[i]!=f[j] and q[i]!=q[j] for i in range(3) for j in range(i)):continue
   L.append((f,q))
   if sum(f)==1:
    i=f.index(1)
    rows[i].setdefault(x,set()).add(q[i])
  options[x]=L
 return rows, options

def good(p,g,d):
 rows,options=local(p,g,d)
 easy=any(len(a)>=3 or any(len(v)==2 for v in a.values()) for a in rows)
 if easy:return None
 assert all(len(a)==1 for a in rows)
 return {x:{qB for qB in B if any(all(not f[i] or q[i]==qB[i] for i in range(3)) for f,q in L)} for x,L in options.items()}

bad=[];checked=0; residual=0
for p,g,d in product(B,repeat=3):
 goodx=good(p,g,d)
 if goodx is None:continue
 residual+=1
 for f,ps,S in Q:
  for t,eta in product(B,repeat=2):
   if (sum(p)+sum(t)+sum(ps))%2!=1:continue
   checked+=1
   yes=False
   for r in S:
    x=tuple(t[i]^(r[i]%2) for i in range(3))
    qB=tuple(((r[i]+x[i])//2)%2^eta[i] for i in range(3))
    if qB in goodx[x]:yes=True;break
   if not yes:bad.append((p,g,d,f,ps,t,eta))
print('residual',residual,'checked',checked,'bad',len(bad))
print(bad[:5])
assert (residual, checked, len(bad)) == (72, 57600, 0)
