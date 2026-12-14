#!/usr/bin/env python3
"""Independent exact finite obstruction checks for three four-label C27 sets.

Every dense matching can be reduced to exactly 28 occupied vertices.
After swapping/negating sides, |A|<=14; translate a zero-label edge to
(0,0). The complete binary search below uses only degree<=1 propagation,
cardinality, and disjoint at-most-one groups of free neighbors.
"""
from collections import Counter
from time import perf_counter
import json
N=27; ALL=(1<<N)-1; NEED=28

def indices(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask-=bit

def check(labels, cap=None):
    labels=tuple(labels)
    neighbors=tuple(tuple(sum(1<<((x+(-1 if side==0 else 1)*s)%N) for s in labels) for x in range(N)) for side in range(2))
    stats=Counter(); started=perf_counter()
    def search(one,zero):
        stats['nodes']+=1
        if cap is not None and stats['nodes']>cap:raise RuntimeError('node cap; no exclusion')
        one=list(one);zero=list(zero)
        while True:
            old=tuple(one+zero)
            if any(one[t]&zero[t] for t in (0,1)):
                stats['conflict']+=1;return False
            for t in (0,1):
                for x in indices(ALL^zero[t]):
                    paired=neighbors[t][x]&one[1-t]
                    if paired.bit_count()>1:
                        if one[t]>>x&1:stats['degree']+=1;return False
                        zero[t]|=1<<x
                    elif paired and one[t]>>x&1:
                        forced=neighbors[t][x]^paired
                        if forced&one[1-t]:stats['degree']+=1;return False
                        zero[1-t]|=forced
            n1=one[0].bit_count()+one[1].bit_count()
            n0=zero[0].bit_count()+zero[1].bit_count()
            if n1>NEED or 2*N-n0<NEED or one[0].bit_count()>14:
                stats['cardinality']+=1;return False
            if n1==NEED:
                zero=[ALL^one[t] for t in (0,1)]
            if 2*N-n0==NEED:
                one=[ALL^zero[t] for t in (0,1)]
            if one[0].bit_count()==14:zero[0]=ALL^one[0]
            # Necessary edge existence for each omitted label.
            for s in labels:
                possible=[(x,(x-s)%N) for x in indices(ALL^zero[0]) if not zero[1]>>((x-s)%N)&1]
                if not possible:stats['missing_label']+=1;return False
                if len(possible)==1:
                    x,y=possible[0];one[0]|=1<<x;one[1]|=1<<y
            if tuple(one+zero)==old:break
        free=[ALL^(one[t]|zero[t]) for t in (0,1)]
        if not (free[0]|free[1]):
            assert sum(x.bit_count() for x in one)==NEED
            assert all((neighbors[t][x]&one[1-t]).bit_count()<=1 for t in (0,1) for x in indices(one[t]))
            print('SAT',one);return True
        slots=[[],[]];active=[0,0]
        for t in (0,1):
            for y in indices(one[1-t]):
                group=neighbors[1-t][y]&free[t]
                if group:
                    assert not (active[t]&group)
                    active[t]|=group;slots[t].append(group)
            slots[t].extend(1<<x for x in indices(free[t]^active[t]))
        if sum(x.bit_count() for x in one)+len(slots[0])+len(slots[1])<NEED:
            stats['slots']+=1;return False
        # All choices for every vertex are searched, one then zero.
        t,x=max(((t,x) for t in (0,1) for x in indices(free[t])),key=lambda tx: 20*(neighbors[tx[0]][tx[1]]&one[1-tx[0]]).bit_count()+5*(neighbors[tx[0]][tx[1]]&free[1-tx[0]]).bit_count())
        child=one.copy();child[t]|=1<<x
        if search(child,zero):return True
        child=zero.copy();child[t]|=1<<x
        return search(one,child)
    sat=search((1,1),(0,0))
    result={'labels':labels,'result':'SAT' if sat else 'UNSAT','statistics':dict(stats),'seconds':round(perf_counter()-started,6)}
    print(json.dumps(result),flush=True)
    return result

if __name__=='__main__':
    results=[check(s) for s in [(0,1,3,8),(0,1,3,10),(0,1,3,11)]]
    assert all(r['result']=='UNSAT' for r in results)
