import sys,itertools as it, numpy as np
from collections import Counter
from rank2_basis27 import local_types,normalize,cross,solve
rows=local_types(3); perms=list(it.permutations(range(4)))
# Precompute each ordered row permutation canonicalization, and pair orbits under common L/shifts.
N={(a,p):normalize(tuple(a[i] for i in p),3) for a in rows for p in perms}
rep=[a for a in rows if a==min(N[a,p] for p in perms)]
E=np.eye(4,dtype=np.int16); count=Counter(); pairs=[]
def canon(a,c):
 return min((N[a,p],N[c,tuple(p[i]^p[0]^s for i in range(4))]) for p in perms for s in range(4))
def ell(d,i):return int(i not in (0,d))
def idx(d,s):return 0 if s==0 else next(i for i in (1,2,3) if i!=d)
sp=list(it.combinations_with_replacement(range(3),2))
def bil(a,b):
 z=np.zeros(6,dtype=np.int16)
 for i,j in it.product(range(3),repeat=2):z[sp.index(tuple(sorted((i,j))))]+=a[i]*b[j]
 return z%5
for a in rep:
 stab=[p for p in perms if N[a,p]==a]
 pc=sorted(set(tuple(p[i]^p[0]^c for i in range(4)) for p in stab for c in range(4)))
 cr=[c for c in rows if c==min(N[c,p] for p in pc)]
 for c in cr:
  if canon(c,a)<(a,c):continue
  count['orbit']+=1
  s=cross(np.array(a),E,np.array(c))
  if s is None:continue
  count['cross']+=1
  # G4_B only. local symmetric pair matrices for each B singleton (4*2*6).
  R=[]
  for d,t,k in it.product(range(1,4),range(2),range(4)):
   i=idx(d,t);j=idx(d,1^t^ell(d,k));z=np.zeros(48,dtype=np.int16);z[12*k:12*k+6]=bil(a[i],a[i^d]);z[12*(k^d)+6:12*(k^d)+12]=bil(c[j],c[j^d]);R.append(z)
  if solve(R,[1]*24,48) is None:continue
  count['G4_B']+=1
  pairs.append((a,c,len(s[1])))
with open(sys.argv[1],'w') as f:
 for a,c,d in pairs:f.write(' '.join(map(str,[*np.array(a).reshape(-1),*np.array(c).reshape(-1)]))+'\n')
print(count,'cross free dims',Counter(d for a,c,d in pairs))
