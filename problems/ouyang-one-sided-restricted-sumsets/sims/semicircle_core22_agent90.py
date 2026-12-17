#!/usr/bin/env python3
"""Independent cap22 rational-core certificate. Input model14.txt from the
pinned A97 archive with the three substitutions in patch_core22_agent90.py."""
import math,sys
from collections import Counter,defaultdict
from itertools import combinations
from semicircle_core_agent90 import fourier_check,add,sub,primitive,Dset,dirs,volume

def planar(U):
    D=Dset(U);r=(len(D)-1)//2;V=volume(D)
    assert 19<=r<=22 and 0<V<=18
    # If r=22, every modular difference is a core difference.
    # Core-incidence generators are in 3D, the one outlier-pair
    # generator in 4D. Pair determinants <=12V.
    if r==22:
        assert 12*V<257
        return r,V,0,0,0,0
    assert 15*V<257
    # Otherwise all rank-two exceptions with a nonrational cross-core
    # incidence are excluded by the 3D/5D determinant bound.
    c=Counter(add(u,d) for u in U for d in D)
    cand=sorted(x for x,q in c.items() if x not in U and q>=14-2*(22-r))
    F0=dirs(D)
    F={x:{primitive(sub(sub(x,u),d)) for u in U for d in D
          if sub(x,u)!=d} for x in cand}
    largest=ndirs=pairs=0
    for x,y in combinations(cand,2):
        pairs+=1
        T=Dset(U+[x,y])
        remaining=dirs(T)-F0-F[x]-F[y]-{primitive(v) for v in T if v!=(0,0)}
        largest=max(largest,volume(remaining))
        ndirs=max(ndirs,len(remaining))
    assert largest<257
    return r,V,len(cand),pairs,ndirs,largest

def main(path):
    fourier_check()
    counts=Counter();span=defaultdict(int);stats=defaultdict(list)
    for line in open(path):
        a=list(map(int,line.split()))
        assert len(a)==43 and a[0] in (1,2)
        U=list(zip(a[1::3],a[2::3]))
        assert len(set(U))==14 and all(z==0 for z in a[3::3])
        d=a[0]
        if d==1:
            L=[x for x,y in U]
            assert all(y==0 for x,y in U) and min(L)==0 and math.gcd(*L)==1
            r=len({abs(x-y) for x,y in combinations(L,2)})
            span[r]=max(span[r],max(L))
        else:
            r,V,nc,np,nd,dm=planar(U)
            stats[r].append((V,nc,np,nd,dm))
        assert 13<=r<=22
        counts[d,r]+=1
    assert [counts[1,r] for r in range(13,23)]==[1,8,58,304,1334,5021,16838,51333,144697,382015]
    assert [span[r] for r in range(13,23)]==[13,15,17,19,21,23,26,30,34,38]
    assert [counts[2,r] for r in range(13,23)]==[0,0,0,0,0,0,1,1,12,49]
    assert stats[19]==[(12,12,66,14,68)]
    assert stats[20]==[(12,10,45,10,68)]
    assert sum(a[2] for a in stats[21])==97
    assert max(a[4] for a in stats[21])==60
    assert max(a[0] for a in stats[22])==18
    assert 2*3*max(span.values())<257
    assert 2*6*max(span[r] for r in range(13,16))<257
    for r,rows in sorted(stats.items()):
        print("PLANAR",r,"models",len(rows),"max volume",max(a[0] for a in rows),
              "candidate pairs",sum(a[2] for a in rows),"max remaining determinant",max(a[4] for a in rows))
    print("CORE22 PASS 601609 line models, 63 planar models, 208 outlier pairs, max determinant 68")

if __name__=="__main__":
    assert len(sys.argv)==2
    main(sys.argv[1])
