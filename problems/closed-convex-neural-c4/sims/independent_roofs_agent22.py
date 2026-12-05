#!/usr/bin/env python3
"""Exact rational diagnostics for independent concave radii.
Uses the arrangement enumerator in weighted_thickening_agent22.py.
"""
from fractions import Fraction as Q
from itertools import product
import json
from weighted_thickening_agent22 import pt,hull,inside,turn,arrangement_labels


def box(x0,x1,y0,y1):
    return hull([pt(x,y) for x,y in product([x0,x1],[y0,y1])])


def strict_inside(p,H):
    return len(H)>=3 and all(turn(a,b,p)>0 for a,b in zip(H,H[1:]+H[:1]))


fields={
 'a':hull([pt(1,Q(-3,2)),pt(1,0)]),
 'b':hull([pt(0,0),pt(2,0),pt(-2,2)]),
 'c':hull([pt(0,0),pt(-1,2),pt(-1,-2)]),
 'd':hull([pt(0,0),pt(1,-2)]),
 'e':hull([pt(1,Q(-5,2)),pt(1,Q(-2,5))]),
 'f':box(Q(9,10),Q(11,10),Q(-5,2),Q(-3,2)),
 'k':box(Q(1,2),Q(3,2),Q(-1,2),Q(0)),
}
EXPECTED=set('abk ae aef aek ak b bc bcd bk c d def df ef f k'.split())|{''}


def weighted(eps):
    # All radii zero except r_b(x,y)=x+2y, nonnegative affine on b.
    return dict(fields,b=hull([(x+sx*eps*(x+2*y),y+sy*eps*(x+2*y))
        for x,y in fields['b'] for sx,sy in product([-1,1],repeat=2)]))


def main():
    origin=pt(0,0); target=pt(1,0); interior=pt(Q(-1,2),Q(3,4))
    assert all(strict_inside(interior,fields[i]) for i in 'bc')
    assert all(origin in fields[i] for i in 'bcd')
    assert strict_inside(origin,hull(fields['b']+fields['c']))
    assert {i for i in fields if inside(target,fields[i])}==set('abk')
    assert min(x+2*y for x,y in fields['b'])==0
    assert all((x+2*y)==0 if (x,y)==origin else (x+2*y)>0 for x,y in fields['b'])
    actual=[]
    for eps in (Q(0),Q(1,10),Q(1,100),Q(1,1000),Q(1,10000)):
        vs=weighted(eps); labels,nlines,nsamples=arrangement_labels(vs)
        assert labels==EXPECTED, (eps,labels-EXPECTED,EXPECTED-labels)
        assert all(inside(pt(1+sx*eps,sy*eps),vs['b']) for sx,sy in product([-1,1],repeat=2))
        actual.append(dict(eps=str(eps),lines=nlines,representatives=nsamples,labels=len(labels)))
    # Exact combinatorial hole/seed certificate.
    present_single={next(iter(w)) for w in EXPECTED if len(w)==1}
    triples=[set(w) for w in EXPECTED if len(w)==3]
    holes={tuple(sorted(s)):next(iter(t-s)) for t in triples for s in map(set,__import__('itertools').combinations(t,2))
           if ''.join(sorted(s)) not in EXPECTED and s<=present_single}
    assert holes=={('b','d'):'c',('c','d'):'b'}, holes
    assert set(fields)-present_single=={'a','e'}
    assert all(set(w) & {'a'}==set() or len(w)>1 for w in EXPECTED)
    assert {'ae','ak','aef','aek'}<=EXPECTED
    print(json.dumps({'status':'PASS','labels':sorted(EXPECTED),'runs':actual,
                      'holes':{'-'.join(k):v for k,v in holes.items()},
                      'common_interior':list(map(str,interior)),
                      'target':list(map(str,target))},indent=2))

if __name__=='__main__': main()
