# Independent literal audit of the geometric lemmas (not the general proof).
from itertools import product
for g in range(2,12):
 n=g*(g-1)+1;D={a*g+b for a in range(g-1) for b in range(1,g-a)}
 def val(p):return (p[0]*g+p[1])%n
 def tr(k):return [(a,b,k-1-a-b) for a in range(k) for b in range(k-a)]
 assert len(D)*2==n-1 and not D&{(-d)%n for d in D}
 for k in range(1,g):
  P=tr(k);assert len(set(map(val,P)))==len(P)
  for x in P:
   for y in P:
    a,b,c=(v-u for u,v in zip(x,y))
    exp=(a>=0 and b>0)or(a>0 and c>=0)or(c>0 and b>=0)
    assert ((val(y)-val(x))%n in D)==exp
 # Full overlap lemma for two lifted triangles through origin; all possible relative translations.
 ts=[]
 for k in range(1,g):
  for p in tr(k):
   a=tuple(-x for x in p);ts.append((a,k,{val(tuple(x+y for x,y in zip(a,z))) for z in tr(k)}))
 L=[(i+j*(g-1),-i*g+j,i*(g-1)-j*g) for i in range(-2,3) for j in range(-2,3)]
 for (a,s,A),(b,t,B) in product(ts,repeat=2):
  parts=[]
  for l in L:
   p=tuple(max(x,y+z) for x,y,z in zip(a,b,l));k=1-sum(p)
   if k>0:parts.append((k,{val(tuple(x+y for x,y in zip(p,z))) for z in tr(k)}))
  assert 1<=len(parts)<=3
  assert set().union(*(S for _,S in parts))==A&B
  assert sum(len(S) for _,S in parts)==len(A&B)
  if len(parts)>1:assert sum(k for k,_ in parts)<=s+t-g
 # Test necessary triangle capacity by consecutive transitive blockers.
 for k in range(1,g):
  assert all((val(y)+j)%n in D for y in tr(k) for j in range(1,g-k+1))
 print('g=',g,'all geometric checks passed',flush=True)
