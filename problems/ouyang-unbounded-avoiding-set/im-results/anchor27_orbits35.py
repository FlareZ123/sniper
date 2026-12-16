#!/usr/bin/env python3
"""Complete affine representatives for the new order27 anchor necessity test."""
from itertools import product,combinations
import json,pathlib

CENTRAL=tuple(v for v in product(range(3),repeat=4) if sum(v)==4)
BAD={(0,1,3,8),(0,1,3,10),(0,1,3,11)}

def classify(factors):
    def add(x,y):
        z=0;base=1
        for d in factors:
            z+=((x%d+y%d)%d)*base;x//=d;y//=d;base*=d
        return z
    table=[[add(x,y) for y in range(27)] for x in range(27)]
    neg=[next(y for y in range(27) if table[x][y]==0) for x in range(27)]
    def mul(x,k):
        z=0
        for _ in range(k):z=table[z][x]
        return z
    def dot(v,S):
        z=0
        for a,s in zip(v,S):z=table[z][mul(s,a)]
        return z
    sets=[]
    for T in combinations(range(1,27),3):
        S=(0,)+T
        if len({dot(v,S) for v in CENTRAL})==19:sets.append(S)
    if factors==(27,):
        autos=[[u*x%27 for x in range(27)] for u in range(27) if u%3]
    elif factors==(3,9):
        autos=[[(a*(x%3)+b*(x//3))%3+3*((3*c*(x%3)+d*(x//3))%9)
                for x in range(27)]
               for a in (1,2) for b in range(3) for c in range(3)
               for d in range(9) if d%3]
    else:
        # A central-injective four-set spans at least19 elements. In F3^3
        # its three translated generators therefore have rank3, hence form
        # an affine basis. Verify that basis criterion directly for each set.
        assert factors==(3,3,3)
        for S in sets:
            assert len({dot(v,S[1:]) for v in product(range(3),repeat=3)})==27
        assert len(sets)==1872
        return dict(factors=factors,anchored_central_sets=len(sets),
                    representatives=[dict(targets=[0,1,3,9],anchored_orbit_size=len(sets),
                                          positive_surplus_previously_excluded=False)])
    seen=set();reps=[]
    for S in sets:
        if S in seen:continue
        orbit={tuple(sorted(phi[table[x][neg[z]]] for x in S))
               for phi in autos for z in S}
        assert not (orbit&seen)
        seen.update(orbit)
        reps.append(dict(targets=S,anchored_orbit_size=len(orbit),
                         positive_surplus_previously_excluded=(factors==(27,) and S in BAD)))
    assert seen==set(sets)
    return dict(factors=factors,anchored_central_sets=len(sets),representatives=reps)

if __name__=='__main__':
    result=[classify(f) for f in [(27,),(3,9),(3,3,3)]]
    assert [len(r['representatives']) for r in result]==[9,5,1]
    pathlib.Path(__file__).with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
