#!/usr/bin/env python3
"""Exhaustive contiguous partial-product charge replay, no dependencies."""
import itertools,sys
from full_product_strip5 import compat,maximal_cliques

def heads(h):
    def visit(a,b,covered):
        x=next((x for x in range(h) if x not in covered),None)
        if x is None:
            if len(covered)==max(covered)+1 and max(covered)>=h:
                yield tuple(sorted(a)),tuple(sorted(b))
            return
        for left in (True,False):
            new={x+y for y in (b if left else a)}
            if new&covered:continue
            yield from visit(a|{x} if left else a,b if left else b|{x},covered|new)
    yield from visit({0},{0},{0})

def charge(a,b,h,v,p):
    rep={x+y:(x,y) for x in a for y in b}
    i,j=p
    if i in rep and j in rep:
        c=rep[i][0]+rep[j][1]
        assert c in rep and c>=h
        return c,'R'
    x,y=rep[v-i-j]
    if i not in rep:
        assert j in rep
        c=i+y
        assert c not in rep
        return c,'X'
    assert j not in rep
    c=j+x
    assert c not in rep
    return c,'Y'

def audit(max_h):
    cases=cliques=mixed=interior=0
    for h in range(3,max_h+1):
        for a,b in heads(h):
            low=[(x,y) for x in a for y in b if x+y<h]
            pin={abs(x-y) for x in b for y in b}-{0}; pout={abs(x-y) for x in a for y in a}
            assert not pin&pout
            for v in range(h,2*h):
                free=sorted(set(range(1,v+1))-pin-pout)
                points=[(i,s-i) for s in range(h+1,v+1) for i in range(s+1)]
                for mask in range(1<<len(free)):
                    cut=pin|{x for k,x in enumerate(free) if mask>>k&1}
                    assert all(compat(p,q,cut) for p,q in itertools.combinations(low,2))
                    usable=[p for p in points if all(compat(p,q,cut) for q in low)]
                    pc={p:charge(a,b,h,v,p) for p in usable}
                    cases+=1
                    for t in maximal_cliques(usable,cut):
                        cliques+=1
                        vals=[pc[p][0] for p in t]; kinds={pc[p][1] for p in t}
                        assert len(vals)==len(set(vals)) and all(h<=c<=v for c in vals)
                        mixed+=len(kinds)>1;interior+='R' in kinds
        print(f'h={h}: cuts={cases} cliques={cliques} mixed={mixed} represented={interior}',flush=True)
    return cases,cliques,mixed,interior
if __name__=='__main__':audit(int(sys.argv[1]) if len(sys.argv)>1 else 7)
