#!/usr/bin/env python3
"""Replay exact h=16 HAMP persistence from regenerated rational GFs."""
import hashlib, math
from pathlib import Path
from hamp_gf_agent102 import load, cutoff, coefficients, degree_lead
from fractions import Fraction as Q

EXPECTED={
15:(109891,30091,3128,"ac84e597be3d3a83bfa2c91fb165935a8e00b8014b9344177b48f5dc647c2fcf",(6,Q(1,720),Q(-3,32))),
16:(258693,75274,4111,"e358c56fe687b6322685ad71e3b1677fc3b422affe7b2ef5b57099c38434cd37",(5,Q(41,960),Q(99311,25920))),
17:(600203,176123,10866,"8eea9c2b15723cc707246e93e4c8f88be78312e6f9a7f633c09d973c8bfb4abf",(5,Q(137,480),Q(-8394343,725760))),
}
G={}
for h,(p,l,t,digest,lead) in EXPECTED.items():
    path=Path(f"h{h}.gf.json")
    assert hashlib.sha256(path.read_bytes()).hexdigest()==digest
    with open(f"h{h}.cones") as f:
        rows=[int(line.split()[0]) for line in f]
    assert (sum(rows),len(rows))==(p,l)
    G[h]=load(path)
    assert len(G[h])==t and degree_lead(G[h])==lead
    print("GF PASS",h,p,l,t,digest)
certs=[
(15,87,399646189983265505280000,[445121236954717641693008902169,2430538363322470003789632188580,141855775032425504646466606680,3347536199419319666894895760,39678892845591167922811200,235208434729734385920000,555064152754535424000]),
(17,99,1060960722858074100142080000,[1124123667195146276011770852062871887,67927753994408102100877598875858300,1617045093272666038733816244610400,19039467256212681836428775912000,111128105669940688770513072000,257504008777011734721984000]),
]
for h,N,D,a in certs:
    s,n,P=cutoff(G[16],G[h])
    assert (s,n)==(-1,N)
    assert all(x>0 for x in P)
    assert math.lcm(*(x.denominator for x in P))==D
    assert [int(x*D) for x in P]==a
    print("TAIL PASS",h,N,D,a)
N=max(x[1] for x in certs)
C=[coefficients(G[h],N) for h in (15,16,17)]
actual=[n for n in range(1,N+1) if C[1][n-1]<min(C[0][n-1],C[2][n-1])]
assert actual==list(range(80,N+1)),actual
assert [x[79] for x in C]==[238507023,236482712,591528834]
print("PERSISTENCE PASS h=16, all n>=80, no earlier strict divot")
