from itertools import permutations, combinations
import json
pairs=list(combinations(range(4),2)); matchings=[{(0,1),(2,3)},{(0,2),(1,3)},{(0,3),(1,2)}]
E=[]
for i,(a,b) in enumerate(pairs):E.extend([(a,i+4),(b,i+4)])
for p,M in enumerate(matchings):E.extend((10+p,4+pairs.index(e)) for e in sorted(M))
seen={0};tree=[]
while len(seen)<13:
 for e,(a,b) in enumerate(E):
  if (a in seen)!=(b in seen):tree.append(e);seen.update((a,b))
chords=[e for e in range(18) if e not in tree]
assert len(chords)==6
EM={tuple(sorted(e)):i for i,e in enumerate(E)}
def normalize(vec):
 potential={0:0}
 while len(potential)<13:
  for e in tree:
   a,b=E[e]
   if a in potential and b not in potential:potential[b]=potential[a]^vec[e]
   if b in potential and a not in potential:potential[a]=potential[b]^vec[e]
 return sum((vec[e]^potential[E[e][0]]^potential[E[e][1]])<<j for j,e in enumerate(chords))
transform=[]
for p in permutations(range(4)):
 v=list(p)+[4+pairs.index(tuple(sorted((p[a],p[b])))) for a,b in pairs]
 for M in matchings:
  NM={tuple(sorted((p[a],p[b]))) for a,b in M}
  v.append(10+matchings.index(NM))
 transform.append([EM[tuple(sorted((v[a],v[b])))] for a,b in E])
orb=[];unused=set(range(64))
while unused:
 m=min(unused);vec=[0]*18
 for j,e in enumerate(chords):vec[e]=m>>j&1
 images=set()
 for perm in transform:
  trans=[0]*18
  for e in range(18):trans[perm[e]]=vec[e]
  images.add(normalize(trans))
 unused-=images;orb.append({'representative':m,'orbit':sorted(images),'size':len(images)})
print(json.dumps({'edges':E,'tree':tree,'chords':chords,'orbits':orb},indent=2))
