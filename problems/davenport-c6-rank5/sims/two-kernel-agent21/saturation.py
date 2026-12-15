from collections import Counter
from itertools import combinations
from pathlib import Path
N=243
A=[[sum(p*((x//p+y//p)%3) for p in (1,3,9,27,81)) for y in range(N)] for x in range(N)]
neg=[A[x][x] for x in range(N)]
rows=[list(map(int,l.split())) for l in Path('/tmp/a21/canon.txt').read_text().splitlines()]
assert len(rows)==496 and len(set(map(tuple,rows)))==496
sizes=Counter(); counts=Counter(); packing=Counter(); private_all=Counter(); private_best=Counter(); satkeys=set(); linekeys=set()
for cid,*a in rows:
 assert len(a)==9 and a[:2]==[1,3] and len(set(a))==9
 sums=[0]*512
 for m in range(1,512):sums[m]=A[sums[m&(m-1)]][a[(m&-m).bit_length()-1]]
 assert 0 not in sums[1:]
 q=[0]*N
 for m,s in enumerate(sums):q[s]=(q[s]+(-1)**m.bit_count())%3
 assert all(q[x]==(1+x//9%3)%3 for x in range(N))
 H=set(range(N))-{neg[x] for x in sums}
 assert all(x//9%3==1 for x in H)
 z=[m for m in range(1,512) if not m&3 and sums[m]//9==0]
 dis=[(u,v) for u,v in combinations(z,2) if not u&v]
 assert not any(not(u&v or v&w or u&w) for u,v,w in combinations(z,3))
 if dis:
  packing['orbits']+=1
  R={511^(3|u|v) for u,v in dis}
  packing['residual_sets']+=len(R)
  for u,v in dis:
   assert {sums[m | (u if i&1 else 0) | (v if i&2 else 0)] for m in range(4) for i in range(4)}==set(range(9))
  HQ=tuple(sorted({x//9 for x in H}))
  satkeys.add((cid,HQ))
 for i,t in enumerate(a):
  masks=[m for m in range(1,512) if not m>>i&1 and sums[m]==t]
  if t//9%3 in (0,2):assert masks
  if not masks:continue
  assert all(u&v for u,v in combinations(masks,2))
  private_all[t//9%3]+=1
  if i<2:
   counts['kernel_indices']+=1
   for m in masks:
    sizes[m.bit_count()]+=1
    assert m.bit_count()>=3
    rm=m|(1<<i)
    R=tuple(a[j] for j in range(9) if not rm>>j&1)
    project=(lambda x:x//3) if i==0 else (lambda x:x%3+3*(x//9))
    pH=tuple(sorted(set(map(project,H))))
    pR=tuple(sorted(map(project,R)))
    linekeys.add((pR,pH))
    assert len(R)==8-m.bit_count()
   private_best[min(m.bit_count() for m in masks)]+=1
assert counts['kernel_indices']==992 and packing['orbits']==46 and len(satkeys)==20 and packing['residual_sets']==55
assert sizes==Counter({3:664,4:204,5:467,6:84,7:56}),sizes
assert private_best==Counter({3:606,4:57,5:295,6:2,7:32})
assert private_all==Counter({0:992,1:700,2:1509})
assert len(linekeys)==887
print('kernel mask sizes',sorted(sizes.items()),'best',sorted(private_best.items()))
print('private positions by beta',sorted(private_all.items()))
print('plane saturation',packing,'keys',len(satkeys))
print('distinct raw line quotient keys',len(linekeys))
