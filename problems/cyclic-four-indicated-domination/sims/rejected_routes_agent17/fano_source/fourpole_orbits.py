import json,itertools
ns={};exec(open('fano_source/lift_voltage_orbits.py').read().replace("print(json.dumps({'edges':E,'tree':tree,'chords':chords,'orbits':orb},indent=2))",''),ns)
E=ns['E'];pairs=ns['pairs'];matchings=ns['matchings'];EM=ns['EM']
AUT=[]
for p in itertools.permutations(range(4)):
 v=list(p)+[4+pairs.index(tuple(sorted((p[a],p[b])))) for a,b in pairs]
 for M in matchings:v.append(10+matchings.index({tuple(sorted((p[a],p[b]))) for a,b in M}))
 AUT.append((v,[EM[tuple(sorted((v[a],v[b])))] for a,b in E],v[10:]))
PAIRS=[(a,b) for a in AUT for b in AUT if a[2]==b[2]]
assert len(PAIRS)==96
unused=set(itertools.product(range(18),repeat=2));rows=[]
while unused:
 i,j=min(unused);images=set();autom=[]
 for (av,ae,ap),(bv,be,bp) in PAIRS:
  images.add((ae[i],be[j]));images.add((be[j],ae[i]))
  if (ae[i],be[j])==(i,j):autom.append(av+[x+13 for x in bv])
  if (be[j],ae[i])==(i,j):autom.append([x+13 for x in av]+bv)
 edges=[e for k,e in enumerate(E) if k!=i]+[(a+13,b+13) for k,(a,b) in enumerate(E) if k!=j]+[(10+p,23+p) for p in range(3)]
 ports=sorted(list(E[i])+[v+13 for v in E[j]])
 row={'id':len(rows),'removed_edges':[i,j],'voltage_not_applicable':True,'orbit_size':len(images),'pairs':[list(x) for x in sorted(images)],'ports':ports,'edges':edges,'automorphisms':autom}
 rows.append(row);unused-=images
 with open('fano_source/fourpole_%d.edges'%row['id'],'w') as f:
  f.write('26 37\n')
  for a,b in edges:f.write('%d %d\n'%(a,b))
 print({k:v for k,v in row.items() if k not in ['pairs','edges','automorphisms']},flush=True)
with open('fano_source/fourpole_orbits.json','w') as f:json.dump({'base_edges':E,'orbits':rows},f,indent=2)
