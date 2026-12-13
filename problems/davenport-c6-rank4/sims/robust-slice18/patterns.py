"""Normalize every four-point transverse projection in the A41 classification."""
import itertools
from functools import reduce
from operator import xor
G=range(4,16); n=12
D=[sum(1<<i for i,t in enumerate(G) if (t&w).bit_count()%2) for w in range(16)]
S=D[5]; assert S==1445 and S&1 and S.bit_count()==6
x=[int(bool(S>>i&1)) for i in range(n)]
T0=[i for i in range(4) if not x[i]]
C=[m for m in range(1<<n) if reduce(xor,(t for i,t in enumerate(G) if m>>i&1),0)==0]
assert len(C)==256
assert {m&S for m in C}=={m for m in range(4096) if m&S==m and m.bit_count()%2==0}
K=[m for m in C if m&S==0]; A=[]; orbit=set()
for b in itertools.product(range(1,16),repeat=4):
 im=[reduce(xor,(b[i] for i in range(4) if t>>i&1),0) for t in range(16)]
 if len(set(im))!=16 or im[4]!=4 or any(im[t]>=4 for t in range(4)):continue
 perm=[im[t]-4 for t in G]
 orbit.add(sum(1<<i for i in range(n) if x[perm[i]]))
 if any(x[i]!=x[perm[i]] for i in range(n)):continue
 A.append(perm)
assert orbit=={w for w in D if w&1 and w.bit_count()==6}
assert T0==[1,3] and len(A)==8 and len(K)==8
patterns=[]
def add(support,mag,parity=None,paritysupport=None):
 for signs in itertools.product([1,-1],repeat=len(support)):
  if parity is not None and reduce(lambda a,b:a*b,(signs[j] for j,i in enumerate(support) if i in paritysupport),1)!=parity:continue
  y=[0]*n
  for i,s,m in zip(support,signs,mag):y[i]=s*m
  if any(y[i]==0 for i in T0):continue
  patterns.append(tuple(y))
for J in itertools.combinations(range(1,n),3):add(J,[2]*3)
for w in D:
 if w.bit_count()!=6 or w&1:continue
 I=[i for i in range(n) if w>>i&1]
 add(I,[1]*6,1,I)
 for j in range(6):
  mag=[1]*6;mag[j]=3;add(I,mag,-1,I)
 for j in range(1,n):
  if j not in I:add(I+[j],[1]*6+[2],-1,I)
assert len(patterns)==len(set(patterns))==1416
# Weight-eight support omitting g is two complete other rows; it misses both T0.
assert all(not any(w>>i&1 for i in T0) for w in D if w.bit_count()==8 and not w&1)
def canonical(y):
 return min(tuple(s*y[p[i]]*(-1 if mask>>p[i]&1 else 1) for i in range(n))
            for p in A for mask in K for s in (1,-1))
canon=sorted(set(map(canonical,patterns)))
assert len(canon)==22
for y in canon:
 assert {sum(y[i]*(-1 if m>>i&1 else 1) for i in range(n)) for m in C}=={-6,-2,2,6}
open('proj_patterns.txt','w').write('\n'.join(' '.join(map(str,y)) for y in canon)+'\n')
print('22 projected patterns from 1416 signed configurations; S=1445')
