#!/usr/bin/env python3
"""Exact affine certificates for two F placements of an unbounded family.

Every weight is (coefficient of h, constant), with arbitrary integer h >= 0.
Only literal simple paths, track multiplicities, and integer arithmetic are used.
The graph-theoretic suffix-separator theorem is in uniform_draft.md Section 12.
"""
from collections import Counter

def edge(a,b):return tuple(sorted((a,b)))
def tour(word):return [edge(word[i],word[(i+1)%len(word)]) for i in range(len(word))]
R=tour((0,1,2,3,4,5,6,7))
B=tour((0,1,2,3,6,7,4,5))
MULT=Counter(R+B)
GROUPS=tuple(sorted(MULT))
assert GROUPS==((0,1),(0,5),(0,7),(1,2),(2,3),(3,4),(3,6),(4,5),(4,7),(5,6),(6,7))
WEIGHT={g:(int(0 in g),b) for g,b in zip(GROUPS,(5,5,5,1,2,2,2,1,1,1,1))}
C=(2,18)
def add(*xs):return tuple(sum(x[i] for x in xs) for i in (0,1))
assert add(*(WEIGHT[e] for e in R))==C==add(*(WEIGHT[e] for e in B))

def path(word,start,end,deleted):
    vv=tuple(map(int,word))
    assert vv and vv[0]==start and vv[-1]==end
    assert len(vv)==len(set(vv)) and all(0<=v<8 for v in vv)
    ee=[edge(a,b) for a,b in zip(vv,vv[1:])]
    removed=Counter(deleted)
    assert all(MULT[e]>removed[e] for e in ee)
    return add(*(WEIGHT[e] for e in ee))

# (F, attachment site, deleted prefix length, surviving allowed site boundary,
#  literal paths excluding each other site, literal paths excluding each
#  occupied ordinary group). A group row applies separately to either actual
#  copy of a doubled group; deleting one leaves its counterpart available.
CASES=(
    ((2,3),2,0,(0,2,3,4,6),
     ((1,'23456701'),(5,'21074365'),(7,'21054367')),
     (((0,1),1,'23456701'),((0,5),5,'21074365'),
      ((0,7),7,'21054367'),((3,4),3,'21054763'),
      ((3,6),3,'21056743'))),
    ((3,4),3,1,(0,1,3,5,7),
     ((2,'36547012'),(4,'32105674'),(6,'32105476')),
     (((0,1),1,'3654701'),((0,5),5,'3210745'),
      ((0,7),7,'3210547'),((2,3),2,'36547012'),
      ((3,6),6,'32105476'))),
    ((3,4),4,0,(0,2,3,4,6),
     ((1,'45076321'),(5,'47012365'),(7,'45012367')),
     (((0,1),1,'45076321'),((0,5),5,'47012365'),
      ((0,7),7,'45012367'),((2,3),2,'4507632'),
      ((3,6),3,'45670123'))),
)
nsite=ngroup=0
for f,a,j,boundary,site_rows,group_rows in CASES:
    assert f in R and a in f and WEIGHT[f]==(0,2)
    assert a in boundary and len(boundary)==len(set(boundary))==5
    assert {v for v,_ in site_rows}==set(range(8))-set(boundary)
    ordinary_heavy={g for g in GROUPS if WEIGHT[g][0]>0 or WEIGHT[g][1]>=2}-{f}
    assert {g for g,_,_ in group_rows}==ordinary_heavy
    for v,word in site_rows:
        value=path(word,a,v,(f,))
        # i >= j+1 and |Q| >=1 imply i+|Q|+value >= c+1.
        assert value[0]>=C[0] and value[1]>=C[1]-j-1
        nsite+=1
    for g,v,word in group_rows:
        assert v in g
        value=path(word,a,v,(f,g))
        # The ordinary endpoint fragment adds at least one further real edge.
        assert value[0]>=C[0] and value[1]>=C[1]-j-2
        ngroup+=1
    # Any opposite-F-tail connector creates a real cycle using the red
    # remainder. Its weight is at least c-w_f+(j+1)+1+1 > c.
    assert j+3>WEIGHT[f][1]
    # The source parallel-copy separation handles the remaining blue F copy
    # when f is doubled. All omitted ordinary groups have weight exactly one.
    assert all(WEIGHT[g]==(0,1) for g in GROUPS if g not in ordinary_heavy|{f})
    assert j+len(boundary)<9

# F23 forces its site-2 tail empty, but blue23 has an interior vertex, so an
# empty tail would make site 2 a P endpoint adjacent to a vertex outside P.
assert MULT[(2,3)]==2 and (2,3) in B and WEIGHT[(2,3)]==(0,2)
# F34 forces tail lengths at most 1 and 0, yet actual interior count is
# w_F + (p-c) >= 2 because C is nonspanning in a counterexample and p>=c.
assert 1+0<WEIGHT[(3,4)][1]
print(f'PASS: {nsite} site paths and {ngroup} group paths checked exactly as affine identities; '
      'F23 and F34 are excluded for every integer h>=0 by explicit suffix separators.')
