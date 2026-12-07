import itertools as I
from collections import Counter
C={tuple(sorted((i,(i+1)%4))) for i in range(4)}
D=[p for p in I.permutations(range(4)) if {tuple(sorted((p[i],p[j]))) for i,j in C}==C]
base=C|{(i+4,j+4) for i,j in C}
def es(m):return base|{(i,4+j) for i in range(4) for j in range(4) if (m>>(4*i+j))&1}
def good(m):
 e=es(m);a=[set() for _ in range(8)]
 for i,j in e:a[i].add(j);a[j].add(i)
 for i in range(8):
  b=a[i]; deg=[len(a[j]&b) for j in b]
  if sorted(deg)!=[1,1]+[2]*(len(b)-2):return False
  seen={min(b)};st=list(seen)
  while st:
   for v in (a[st.pop()]&b)-seen:seen.add(v);st.append(v)
  if seen!=b:return False
 return all(len(a[i]&a[j])==1 for i,j in base)
def perm(m,p,q):return sum(1<<(4*p[i]+q[j]) for i in range(4) for j in range(4) if (m>>(4*i+j))&1)
valid=[m for m in range(65536) if m.bit_count()==8 and good(m)]
print('valid',len(valid))
# pointed marked edge 0--1; fixing endpoint individually gives identity on first cycle.
inner=sorted({min(perm(m,tuple(range(4)),q) for q in D) for m in valid})
print('oriented marked reps',len(inner),[hex(m) for m in inner])
flip=(1,0,3,2)
f={m:min(perm(m,flip,q) for q in D) for m in inner}
print('fixed by endpoint reversal',sum(m==f[m] for m in inner))
print('ordered annulus orbits',len({min(perm(m,p,q) for p in D for q in D) for m in valid}))
# pair of pointed oriented blocks; swapping blocks and reversing BOTH marked endpoints
pairs={min((a,b),(b,a),(f[a],f[b]),(f[b],f[a])) for a in inner for b in inner}
print('pair orbits',len(pairs))
print('annulus oriented reps degree patterns',Counter(tuple(sum((m>>(4*i+j))&1 for j in range(4)) for i in range(4)) for m in inner))
