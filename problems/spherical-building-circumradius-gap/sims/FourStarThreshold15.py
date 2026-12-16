"""Exact bracket for the uniform four-star finite apex threshold.
Run next to the original FourStarApexBarrier15.py, Python 3 without -O.
The original module supplies the coordinate crossing and cone membership test.
This file supplies a new outer ray list and the explicit inner construction DAG.
"""
from itertools import permutations
from math import gcd
import base64,struct,zlib
import FourStarApexBarrier15 as m

OUTER = (
    ((0, 0, 0, 0), (5987, 2000, 2000, 2000)),
    ((0, 0, 0, 4), (50000, 21709, 26101, 0)),
    ((0, 0, 0, 4), (100000, 43231, 52354, 0)),
    ((0, 0, 0, 4), (100000, 43387, 52228, 0)),
    ((0, 0, 1, 4), (20000, 13035, 4718, 0)),
    ((0, 0, 1, 4), (50000, 34407, 10210, 0)),
    ((0, 0, 1, 4), (50000, 36223, 8408, 0)),
    ((0, 0, 1, 4), (100000, 69029, 20232, 0)),
    ((0, 0, 1, 4), (100000, 71483, 17779, 0)),
    ((0, 0, 1, 4), (100000, 72499, 16756, 0)),
    ((0, 0, 3, 4), (25000, 16897, 6068, 0)),
    ((0, 0, 3, 4), (50000, 28072, 17619, 0)),
    ((0, 0, 3, 4), (100000, 43419, 45466, 0)),
    ((0, 0, 3, 4), (100000, 64329, 27931, 0)),
    ((0, 0, 3, 4), (100000, 67502, 24377, 0)),
    ((0, 0, 3, 4), (100000, 67517, 24360, 0)),
    ((0, 0, 4, 4), (100000, 87097, 0, 0)),
    ((0, 2, 3, 4), (25000, 6983, 14007, 0)),
    ((0, 2, 3, 4), (50000, 22610, 20067, 0)),
    ((0, 2, 3, 4), (100000, 38757, 46597, 0)),
    ((0, 2, 3, 4), (100000, 46597, 38756, 0)),
    ((0, 2, 3, 4), (100000, 46703, 38635, 0)),
    ((0, 2, 3, 4), (100000, 54332, 29879, 0)),
    ((0, 2, 4, 2), (10000, 2941, 0, 5672)),
    ((0, 2, 4, 2), (100000, 25425, 0, 59923)),
    ((0, 2, 4, 2), (100000, 29878, 0, 56343)),
    ((0, 2, 4, 2), (100000, 29971, 0, 56267)),
    ((0, 2, 4, 4), (25000, 20089, 0, 0)),
    ((0, 4, 4, 4), (1, 0, 0, 0)),
)

# Each inner DAG record is little-endian <HHBBB: two earlier node indices,
# permutation of second parent, cancelled coordinate, output permutation.
# The two initial nodes are anchor and designated axis. The final crossing
# is stored explicitly after the compressed 1450 rounded crossing records.
DAG_B64 = (
    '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'
)

def outer():
    m.REPS = OUTER
    m.RAYS = tuple(sorted({m.permute(ray,p) for ray in OUTER for p in permutations(range(4))}))
    m.compatible.cache_clear()
    assert all(any(v) and all((z==4)==(a==0) and a>=0 for z,a in zip(b,v)) for b,v in m.RAYS)
    assert all(any(b[i]==i and v[i]>0 for i in range(4)) for b,v in m.RAYS)
    assert ((0,0,0,0),(5987,2000,2000,2000)) in m.RAYS
    assert ((0,4,4,4),(1,0,0,0)) in m.RAYS
    assert all(2*sum(v[i] for i in range(4) if b[i]==i)>sum(v) for b,v in m.RAYS if 4 in b)
    total=0; shapes=set()
    for x in OUTER:
        for y in m.RAYS:
            for k in range(4):
                if x[0][k]==y[0][k] or not x[1][k] or not y[1][k]: continue
                b,v=m.crossing(x,y,k)
                assert any(v) and m.member(b,v), (x,y,k,b,v)
                total+=1; shapes.add(b)
    print(f'OUTER PASS: t=5987/2000, {len(OUTER)} reps, {len(m.RAYS)} rays, {total} crossings, {len(shapes)} patterns')


def inner():
    Q=10**6
    perms=list(permutations(range(4)))
    raw=zlib.decompress(base64.b64decode(DAG_B64,validate=True))
    assert len(raw)==1450*7
    nodes=[((0,0,0,0),(2993,1000,1000,1000)),((0,4,4,4),(1,0,0,0))]
    for a,b,p,k,q in struct.iter_unpack('<HHBBB',raw):
        assert a<len(nodes) and b<len(nodes) and p<24 and q<24 and k<4
        x=nodes[a]; y=m.permute(nodes[b],perms[p])
        labels,radii=m.crossing(x,y,k)
        pos=[i for i in range(4) if labels[i]==i and radii[i]>0]
        assert len(pos)==1
        P=radii[pos[0]]
        # Scale the sole designated radius to Q, then cancel fractional
        # remainders on other branches using the known designated axes.
        rr=tuple(r*Q//P for r in radii)
        assert rr[pos[0]]==Q
        assert all(rr[i]*P<=radii[i]*Q for i in range(4))
        bb=tuple(labels[i] if rr[i] else 4 for i in range(4))
        g=gcd(*rr); assert g>0
        nodes.append(m.permute((bb,tuple(r//g for r in rr)),perms[q]))
    assert len(nodes)==1452
    final=m.crossing(nodes[1451],m.permute(nodes[1451],perms[6]),0)
    assert final==((4,0,4,4),(0,375677969,0,0))
    # Final point lies only on a nondesignated branch; its opposite
    # designated axis of the same radius cancels it to the apex.
    print(f'INNER PASS: t=2993/1000, {len(nodes)+1} nodes, final {final}')

if __name__=='__main__':
    inner(); outer()
