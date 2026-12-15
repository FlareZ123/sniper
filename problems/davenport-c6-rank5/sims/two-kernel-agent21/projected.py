from itertools import product,combinations,combinations_with_replacement
from collections import Counter
import sys
pts=list(product(range(3),repeat=2))
code={p:i for i,p in enumerate(pts)}
perms=[]
for a,b,c,d in product(range(3),repeat=4):
 if (a*d-b*c)%3==0: continue
 for u,v in pts:
  pp=[code[((a*x+b*y+u)%3,(c*x+d*y+v)%3)] for x,y in pts]
  perms.append(tuple(pp+[9+i for i in pp]))
assert len(set(perms))==432
q=[((1 if j<9 else 2), *((s*x%3) for x in pts[j%9])) for j in range(18) for s in [1 if j<9 else 2]]
def det(a,b,c):
 return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%3
seen=set();count=Counter();dist=Counter()
for m2 in [0,3,6]:
 for x in combinations_with_replacement(range(9),7-m2):
  for y in combinations_with_replacement(range(9,18),m2):
   t=x+y
   if t in seen: continue
   seen|={tuple(sorted(p[j] for j in t)) for p in perms}
   if not any(det(*[q[t[j]] for j in idx]) for idx in combinations(range(7),3)):continue
   masks=[]
   for m in range(1,128):
    z=[sum(q[t[j]][k] for j in range(7) if m>>j&1)%3 for k in range(3)]
    if z==[0,0,0]:masks.append(m)
   if any(not (a&b or a&c or b&c) for a,b,c in combinations(masks,3)):
    count['triple']+=1; continue
   double=sum(not(a&b) for a,b in combinations(masks,2))
   count['candidate']+=1
   dist[(m2,bool(double))]+=1
   basis=next(idx for idx in combinations(range(7),3) if det(*[q[t[j]] for j in idx]))
   print(*(sum(k*3**i for i,k in enumerate(q[j])) for j in t),*basis,len(masks),double)
assert len(seen)==115137 and count==Counter(triple=5,candidate=351),(len(seen),count)
print('seen',len(seen),'counts',count,'dist',dist,file=sys.stderr)
