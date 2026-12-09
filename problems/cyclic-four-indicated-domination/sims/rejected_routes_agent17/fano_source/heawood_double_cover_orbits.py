import json,itertools

def parity(x):return x.bit_count()&1
E=[(p-1,6+l) for p in range(1,8) for l in range(1,8) if not parity(p&l)]
EM={tuple(sorted(e)):i for i,e in enumerate(E)}
seen={0};tree=[]
while len(seen)<14:
 for e,(a,b) in enumerate(E):
  if (a in seen)!=(b in seen):tree.append(e);seen.update((a,b))
chords=[e for e in range(21) if e not in tree]
assert len(chords)==8

def normalize(vec, with_potential=False):
 potential={0:0}
 while len(potential)<14:
  for e in tree:
   a,b=E[e]
   if a in potential and b not in potential:potential[b]=potential[a]^vec[e]
   if b in potential and a not in potential:potential[a]=potential[b]^vec[e]
 code=sum((vec[e]^potential[E[e][0]]^potential[E[e][1]])<<j for j,e in enumerate(chords))
 return (code,potential) if with_potential else code

def vector(code):
 v=[0]*21
 for j,e in enumerate(chords):v[e]=code>>j&1
 return v
AUT=[]
for columns in itertools.permutations(range(1,8),3):
 image=lambda p: (columns[0] if p&1 else 0)^(columns[1] if p&2 else 0)^(columns[2] if p&4 else 0)
 if len({image(p) for p in range(8)})<8:continue
 perm=[image(p)-1 for p in range(1,8)]
 for l in range(1,8):
  nl=next(t for t in range(1,8) if all(parity(t&columns[j])==((l>>j)&1) for j in range(3)))
  perm.append(6+nl)
 AUT.append(perm)
 AUT.append([(v+7)%14 for v in perm])
assert len(AUT)==336
EP=[[EM[tuple(sorted((p[a],p[b])))] for a,b in E] for p in AUT]

def image(vec,ep):
 trans=[0]*21
 for e in range(21):trans[ep[e]]=vec[e]
 return trans

def lift_edges(vec):return [(a+14*s,b+14*(s^vec[e])) for e,(a,b) in enumerate(E) for s in range(2)]

def cyclic_connectivity(edges):
 adj=[0]*28
 for a,b in edges:adj[a]|=1<<b;adj[b]|=1<<a
 def components(neigh):
  unseen=(1<<28)-1;out=[]
  while unseen:
   C=0;fringe=unseen&-unseen
   while fringe:
    C|=fringe;unseen&=~fringe;reach=0
    F=fringe
    while F:
     bit=F&-F;F-=bit;reach|=neigh[bit.bit_length()-1]
    fringe=reach&unseen
   out.append(C)
  return out
 if len(components(adj))>1:return {'connected':False,'cyclic_edge_connectivity_at_most':0}
 for k in range(1,4):
  for inds in itertools.combinations(range(42),k):
   neigh=adj.copy()
   for e in inds:
    a,b=edges[e];neigh[a]^=1<<b;neigh[b]^=1<<a
   comps=components(neigh)
   if len(comps)==1:continue
   cyclic=[]
   for C in comps:
    degree=sum((neigh[v]&C).bit_count() for v in range(28) if C>>v&1)
    if degree>=2*C.bit_count():cyclic.append(C)
   if len(cyclic)>=2:return {'connected':True,'cyclic_edge_connectivity_at_most':k,'cut_edges':list(inds),'cyclic_component_sizes':[C.bit_count() for C in cyclic]}
 return {'connected':True,'cyclically_four_edge_connected':True}

unused=set(range(256));rows=[]
while unused:
 m=min(unused);vec=vector(m);images=set();LA=[]
 for p,ep in zip(AUT,EP):
  code,potential=normalize(image(vec,ep),True);images.add(code)
  if code==m:
   for deck in range(2):LA.append([p[v]+14*(s^potential[p[v]]^deck) for s in range(2) for v in range(14)])
 unseen=set(range(28));v_orbits=[]
 while unseen:
  x=min(unseen);orb=sorted({p[x] for p in LA});v_orbits.append(orb);unseen-=set(orb)
 row={'pattern':m,'voltage_orbit':sorted(images),'voltage_orbit_size':len(images),'lifted_automorphisms':len(LA),'vertex_orbits':v_orbits,'edges':lift_edges(vec)}
 row.update(cyclic_connectivity(row['edges']));rows.append(row);unused-=images
 print(json.dumps({k:v for k,v in row.items() if k not in ['voltage_orbit','edges','vertex_orbits']}),flush=True)
with open('fano_source/heawood_double_cover_orbits.json','w') as f:json.dump({'base_edges':E,'tree':tree,'chords':chords,'orbits':rows},f,indent=2)
