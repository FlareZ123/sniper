from itertools import product
from collections import Counter

adj=[(3,9),(4,9),(5,9),(0,6,10),(1,7,10),(2,8,10),(3,11,12),(4,11,12),(5,11,12),(0,1,2),(3,4,5),(6,7,8),(6,7,8)]
D={}
for s in range(1<<13):
    p=s&7
    demand=[1+((s>>v)&1)-sum((s>>w)&1 for w in adj[v]) for v in range(13)]
    if max(demand[3:])>0: continue
    for e in range(8):
        if all(demand[v]<=((e>>v)&1) for v in range(3)):
            D[p,e]=min(D.get((p,e),99),s.bit_count())

def penalty(p,e):
    return min(2*d-p.bit_count()+e.bit_count()-15 for (p1,e1),d in D.items() if e==e1 and p&p1==p)

rows={}
for p,e in product(range(8),repeat=2):
    counts=tuple(sum(((p>>v)&1,(e>>v)&1)==t for v in range(3)) for t in [(1,1),(1,0),(0,1),(0,0)])
    k=penalty(p,e)
    assert rows.setdefault(counts,k)==k
    assert k>=0
    i,j,k0,l=counts
    colors=(i,j+k0,l)
    if sorted(colors)==[1,1,1]: assert k==0
    elif sorted(colors)==[0,1,2]: assert k==1+(j+k0==1)
    if (p,e) in D: assert 2*D[p,e]-p.bit_count()+e.bit_count()>=15
print('64 boundary patterns; 20 symmetry classes; all six nonmonochromatic defect types verified')
for row,k in sorted(rows.items()): print(row,k)
