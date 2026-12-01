from itertools import combinations
from collections import Counter
from functools import reduce
from operator import xor
from math import factorial
# Use the full rank-five search output, not merely a known witness.
rows=[line.split() for line in open("min-r5.txt") if line.strip()]
assert len(rows)==1043 and {int(row[1]) for row in rows}==set(range(1043))
assert all(int(row[0])==5 and int(row[2])>=258 for row in rows)
assert [int(row[1]) for row in rows if int(row[2])==258]==[337]
BASIS=(16385,6,16506,1944,6568)
assert tuple(map(int,open("codes-r5.txt").readlines()[337].split()))==BASIS
w=[0]
for b in BASIS: w += [a^b for a in w]
assert len(set(w))==32 and all(a.bit_count()%2==0 for a in w)
verts=[x for x in range(32768) if x.bit_count()%2==0]
mask=[]
for b in w:
 mask.append(sum(1<<i for i,x in enumerate(verts) if x!=b and (x^b).bit_count()!=8))
full=(1<<len(verts))-1
optimal=[]; counts=Counter(); tested=0
for p in combinations(range(32),5):
 s=reduce(xor,p); f=full
 for a in p:f&=mask[a]
 for x in range(p[-1]+1,32):
  y=s^x
  if y<=x:continue
  q=p+(x,y);span={0}
  for a in q:span|={v^a for v in span}
  if len(span)!=32:continue
  tested+=1;c=(f&mask[x]&mask[y]).bit_count();assert c>=258
  if c==258: optimal.append(q)
assert (tested,len(optimal))==(83328,96)
print('all zero-sum full-rank tuples',tested,'optimal',len(optimal))
# Enumerate all affine self maps of the pattern multiset, using only exact literal tests.
mult=Counter(sum(((b>>j)&1)<<i for i,b in enumerate(BASIS)) for j in range(16))
p=[];span=[]
for x in sorted(mult):
 if x not in span:
  p.append(x)
  if not span:span=[x]
  else:span += [z^x^p[0] for z in span]
assert len(p)==6 and len(span)==32
maps=set(); affine=0
def dfs(images):
 global affine
 if len(images)==32:
  affine+=1;f=dict(zip(span,images));d=[f[1<<i]^f[0] for i in range(5)]
  maps.add(tuple(sum(((a&di).bit_count()%2)<<i for i,di in enumerate(d)) for a in range(32)))
  return
 if not images:
  for y in mult:
   if mult[y]==mult[p[0]]:dfs([y])
 else:
  k=len(images); x=p[k.bit_length()]
  for y in mult:
   if y in images or mult[y]!=mult[x]:continue
   img2=[z^y^images[0] for z in images]
   if all(mult[u]==mult[v] for u,v in zip(span[k:2*k],img2)):dfs(images+img2)
dfs([])
assert affine==len(maps)==192
print('affine maps',affine,'induced maps',len(maps),'coordinate stabilizer',affine*reduce(lambda a,b:a*factorial(b),mult.values(),1))
remaining=set(optimal);orbits=[]
while remaining:
 q=min(remaining);o={tuple(sorted(g[x] for x in q)) for g in maps};assert o<=set(optimal);remaining-=o;orbits.append((q,len(o),tuple(w[i] for i in q)))
assert len(orbits)==1 and orbits[0][1]==96
print('optimal orbits:',orbits)
for q,l,b in orbits:
 print('pair distance multiset',Counter(min((a^b).bit_count(),16-(a^b).bit_count()) for a,b in combinations(b,2)))
 print('zero parity relation supports',[(s, sum(w[q[i]].bit_count()//2 for i in range(7) if s>>i&1)%2) for s in range(1,128) if s.bit_count()%2==0 and reduce(xor,(q[i] for i in range(7) if s>>i&1),0)==0])
numW=factorial(16)//(affine*reduce(lambda a,b:a*factorial(b),mult.values(),1))
print('number of W',numW,'global zero-sum optimal sets',numW*len(optimal),'all translations',numW*len(optimal)*16384)
