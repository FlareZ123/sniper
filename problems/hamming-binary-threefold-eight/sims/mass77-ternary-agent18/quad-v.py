from pathlib import Path
from itertools import product
from collections import Counter
from functools import lru_cache
exec(Path('quad-span.py').read_text().split('c=Counter();out=[]')[0])
# The only span-compatible support has 21 points and a single outside point.
# For p<=23, it requires p=23, all singletons on S and two opposite weights outside.
def solve(A,b):
 A=[list(a)+[c] for a,c in zip(A,b)];m=len(A);n=len(A[0])-1;piv=[];i=0
 for j in range(n):
  k=next((k for k in range(i,m) if A[k][j]),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];v=A[i][j];A[i]=[(a*v)%3 for a in A[i]]
  for k in range(m):
   if k!=i and A[k][j]:v=A[k][j];A[k]=[(a-v*c)%3 for a,c in zip(A[k],A[i])]
  piv.append(j);i+=1
 if any(row[-1] for row in A[i:]):return
 F=[j for j in range(n) if j not in piv]
 for vals in product(range(3),repeat=len(F)):
  x=[0]*n
  for j,v in zip(F,vals):x[j]=v
  for j,row in zip(piv,A):x[j]=(row[-1]-sum(row[k]*x[k] for k in F))%3
  if all(x):yield x
stats=Counter();out=set()
for l in Path('rank8quad.out').read_text().splitlines():
 h,a,b=l.split();a=int(a,16);b=int(b,16);S=a|b;m=S.bit_count();r,z,L=test(S)
 if not z and not L:continue
 assert not z and m==21 and len(L)==1
 Y=[x for x in range(64) if S>>x&1]+L
 u=[1 if a>>x&1 else 2 if b>>x&1 else 0 for x in Y]
 for c in [1,2]:
  for v in solve(list(zip(*(rows[x] for x in Y))),[c]+[0]*21):
   stats['v']+=1;w=[]
   for y,uu,vv in zip(Y,u,v):
    z7=y.bit_count()%2 # alpha=+1
    tt=((y^(63 if z7 else 0))<<2)|(z7<<8)
    # z1=z2, two sign fibers; bit values negative=1
    for k,ww in enumerate(((uu+vv)*2%3,(uu-vv)*2%3)):
     if ww:w.append((tt^(3 if k else 0),ww))
   assert len(w)==23 and all(x.bit_count()%2==0 for x,a in w)
   rows0=tuple(sorted(x if ww==1 else x^511 for x,ww in w));out.add(rows0)
print('stats',stats,'distinct',len(out))
D=Path('quad23');D.mkdir(exist_ok=True)
(D/'quad.out').write_text(''.join('W '+' '.join(map(str,w))+'\n' for w in sorted(out)))
