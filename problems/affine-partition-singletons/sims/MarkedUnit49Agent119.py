from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache
from pathlib import Path
@lru_cache(None)
def profiles(total,slots=18,k=7):
 if total<0 or slots<0:return ()
 if k==1:return ((total,),) if total<=slots else ()
 return tuple(p+(n,) for n in range(min(total//k,slots)+1) for p in profiles(total-n*k,slots-n,k-1))
def read(n):return {tuple(map(int,l.split()[1:8])) for l in Path(n+'.out').read_text().splitlines() if l.startswith('P ')}
T=[(i,1) for i in range(2,7)]+[(i,2) for i in range(4,7)]
M=[m for j in range(4) for m in combinations_with_replacement(T,j) if sum(a for i,a in m)<=3]
U={k:read('unit'+str(k)) for k in range(10,14)}
assert [len(U[k]) for k in range(10,14)]==[12,97,556,1161]
P=U[13]|{p for p in profiles(30) if sum(p)==18}
assert len(P)==1219 and len(M)==74
A=Counter();B=Counter();C=Counter();D=Counter()
for p in P:
 for m in M:
  a=Counter(i for i,j in m)
  if any(a[i]>p[i-1] for i in a):continue
  q=sum(j for i,j in m);u=tuple(p[i-1]-a[i]+sum(i==w-j for w,j in m) for i in range(1,8));assert sum(u)==sum(p)
  assert sum((i+1)*v for i,v in enumerate(u))==30-q
  A[q]+=1
  if sum(p)==18 or u in U[13-q]:
   B[q]+=1
   if sum(p)==18:C[q]+=1
   if any(j==2 for i,j in m):D[q]+=1
assert [A[q] for q in range(4)]==[1219,3657,8118,12908]
assert [B[q] for q in range(4)]==[1219,2194,1144,433]
assert [C[q] for q in range(4)]==[58,139,251,310]
assert [D[q] for q in range(4)]==[0,0,247,165]
print('before',dict(sorted(A.items())),'after',dict(sorted(B.items())),'full',dict(sorted(C.items())),'double-mark',dict(sorted(D.items())))
