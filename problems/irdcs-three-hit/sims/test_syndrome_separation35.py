"""Independent literal 18-point strict-separation certificate."""
from itertools import product
N=18
starts={5:[1,2,3],2:[1,2],4:[1,2]}
rows={d:[list(range(a,N+1,d)) for a in aa] for d,aa in starts.items()}
assert all(len(set(map(len,rr)))==1 for rr in rows.values())
U={3,8}
assert {d:{len(U.intersection(r))%2 for r in rr} for d,rr in rows.items()}=={5:{0},2:{1},4:{0}}
assert len(U)%2==0
assert all(len(set().union(*map(set,rr)))<N for rr in product(*rows.values()))
ordinal={5:[3,7,11,16],2:[2,4,6,8,10,12,14,15,18],4:[1,5,9,13,17]}
assert sorted(sum(ordinal.values(),[]))==list(range(1,N+1))
for d,xx in ordinal.items():
    assert all(any(r[j]==x for r in rows[d]) for j,x in enumerate(xx))
matchings=[
 [('u5',3),(12,7),('u2',2),('v5',16),(8,10),(6,4),(9,5),(17,15),('u4',1),(13,11),(18,14)],
 [(13,5),('v5',17),(16,4),('u4',9),('u5',1),(14,6),(2,18),(8,12),('u2',10),(7,11),(3,15)],
 [(2,4),('u2',18),(12,7),(6,8),(11,9),(15,13),(14,10),('v5',3),(5,1),('u5',16),('u4',17)]
]
for mode,M in enumerate(matchings):
    edges=set()
    for d,rr in rows.items():
        for r in rr:
            k=len(r)
            first=k-1 if mode==2 else (k//2 if mode==1 and k%2 else 0)
            used={first};pairs=[('u'+str(d),r[first])]
            if k%2==0:
                second=0 if mode==2 else k-1
                used.add(second);pairs.append(('v'+str(d),r[second]))
            rem=[x for j,x in enumerate(r) if j not in used]
            if mode==1:pairs.extend(zip(rem[:len(rem)//2],reversed(rem[len(rem)//2:])))
            else:pairs.extend(zip(rem[::2],rem[1::2]))
            edges.update(map(frozenset,pairs))
    assert all(frozenset(e) in edges for e in M),(mode,M)
    verts=[x for e in M for x in e]
    assert len(verts)==len(set(verts))==22
    assert set(verts)==set(range(1,19))|{'u5','v5','u2','u4'}
print("PASS explicit parity obstruction, both ordinal matchings, all three paired-marker matchings")
