"""Independent exact enumeration of A115's 26-column, 16-row gadget.
No external libraries. Every incidence coordinate is an exact integer.
"""
from itertools import combinations
E=[(i,) for i in range(12)]+[(4,12),(8,13),(11,14),(10,15),(12,13),(14,15),(0,1,2),(3,4,5),(6,7,8),(9,10,11),(3,1,12),(9,2,13),(6,5,14),(7,0,15)]
assert len(E)==26 and len(set(map(frozenset,E)))==26
assert all(e and len(set(e))==len(e) and set(e)<=set(range(16)) for e in E)
rows=[tuple(i for i,e in enumerate(E) if v in e) for v in range(16)]
assert all(len(row)==3 for row in rows) and len(set(rows))==16
vectors={}
for k in (1,2,3):
    seen={}
    for subset in combinations(range(26),k):
        sums=tuple(sum(i in E[j] for j in subset) for i in range(16))
        assert sums not in seen,(subset,seen.get(sums))
        seen[sums]=subset
    vectors[k]=seen
    print(f'{k}-column sums: {len(seen)} distinct')
assert not vectors[1].keys() & vectors[2].keys()
print(f'Combined 1/2-column sums: {len(vectors[1])+len(vectors[2])} distinct')
print('Landmarks (0-based):',rows)
# Connected components of the incidence hypergraph (vertices linked by shared column).
remaining=set(range(16)); comps=[]
while remaining:
    seen={min(remaining)}
    while True:
        expanded=seen|set().union(*(set(e) for e in E if seen.intersection(e)))
        if expanded==seen: break
        seen=expanded
    remaining-=seen
    comps.append(seen)
print('Row components:',[sorted(c) for c in comps])
