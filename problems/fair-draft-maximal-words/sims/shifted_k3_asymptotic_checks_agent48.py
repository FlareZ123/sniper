#!/usr/bin/env python3
"""Bounded exact diagnostics for the two-stage asymptotic construction.

The defect comparisons use the separate arbitrary-score three-chain DP.
No numerical optimizer is part of this verification.
"""
from fractions import Fraction
from itertools import permutations
import json
from general_score_dp_agent48 import max_defect

ARCS=((1,2),(1,3),(2,1),(2,3),(3,1),(3,2))


def predicted(a,b):
    assert a>=1 and b>=2
    return (2*b-3,2*b-3,2*a-b-2,2*b-5,2*a-b-2,2*a-b-2)


def pair_round(x,y,p):
    d=e=0
    for k,z in enumerate(reversed(p),1):
        if z==1:
            d-=k;e+=k;x=max(x-1,0);y+=1
        elif z==2:
            d+=k;e-=k;x+=1;y=max(y-1,0)
        else:
            d+=x;e+=y
    return (x,y),(d,e)


def main():
    formula_words=arc_checks=round_cases=0
    for a in range(1,9):
        for b in range(2,9):
            word=(1,2,3)*a+(3,2,1)*b
            m=len(word)
            got=tuple(max_defect(word,i,j,tuple(range(m,0,-1))) for i,j in ARCS)
            assert got==predicted(a,b),(a,b,got,predicted(a,b))
            formula_words+=1;arc_checks+=6
    for x in range(4):
        for y in range(1,4):
            for p in permutations((1,2,3)):
                final,delta=pair_round(x,y,p)
                if p.index(1)<p.index(2):
                    assert final==(x,y)
                    assert delta==(x-1,y+1)
                    assert 2*delta[0]+3*delta[1]>=4
                elif x>=1:
                    assert final==(x,y)
                    assert delta==(x+1,y-1)
                    assert 2*delta[0]+3*delta[1]>=4
                else:
                    assert final==(1,y)
                    assert delta[0] in (1,2) and delta[1]==y-1
                    assert 2*delta[0]+3*delta[1]>=2
                round_cases+=1
    initial=[]
    for p in permutations((1,2,3)):
        word=(1,2,3)+p
        d=max_defect(word,1,2,(6,5,4,3,2,1))
        e=max_defect(word,2,1,(6,5,4,3,2,1))
        initial.append(int(2*d+3*e))
    assert min(initial)==-12
    boundary=[]
    for t in (1,2,3):
        word=(1,2,3)*(3*t)+(3,2,1)*(2*t)
        m=len(word);cut=Fraction(4*t-2)
        at=tuple(max_defect(word,i,j,tuple(Fraction(k)+cut for k in range(m,0,-1)))
                 for i,j in ARCS)
        below=max_defect(word,2,1,tuple(Fraction(k)+cut-Fraction(1,2) for k in range(m,0,-1)))
        assert max(at)==0 and below==Fraction(1,2)
        boundary.append({'t':t,'length':m,'exact_beta_threshold':str(cut),
                         'defects_at_threshold':list(map(str,at)),
                         'arc_2_to_1_half_below':str(below)})
    print(json.dumps({'formula_words_checked':formula_words,'exact_arc_checks':arc_checks,
                      'pair_round_cases':round_cases,'two_round_initial_weight_min':min(initial),
                      'boundary_checks':boundary},indent=2,sort_keys=True))


if __name__=='__main__':
    main()
