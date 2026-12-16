#!/usr/bin/env python3
"""Bounded exact diagnostics for general-n two-block and round formulas."""
from itertools import permutations
import json
from general_score_dp_agent48 import max_defect


def predicted(n,a,b,i,j):
    if i<j:
        return (n-3)*a+(n-1)*b-n-2*i+2
    return (n-1)*a-b-(n-1)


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
    rows=[]
    for n in range(3,7):
        words=arcs=round_cases=0
        for a in range(1,4):
            for b in range(2,5):
                word=tuple(range(1,n+1))*a+tuple(range(n,0,-1))*b
                m=len(word)
                values=[]
                for i in range(1,n+1):
                    for j in range(1,n+1):
                        if i==j:
                            continue
                        got=max_defect(word,i,j,tuple(range(m,0,-1)))
                        want=predicted(n,a,b,i,j)
                        assert got==want,(n,a,b,i,j,got,want)
                        values.append(got)
                        arcs+=1
                assert max(values)==max((n-3)*a+(n-1)*b-n,(n-1)*a-b-(n-1))
                words+=1
        C=(n-2)*(n+1)
        for x in range(3):
            for y in range(1,3):
                for p in permutations(range(1,n+1)):
                    final,delta=pair_round(x,y,p)
                    if p.index(1)<p.index(2):
                        assert final==(x,y)
                        assert delta==((n-2)*x-1,(n-2)*y+1)
                        assert 2*delta[0]+n*delta[1]>=C
                    elif x>=1:
                        assert final==(x,y)
                        assert delta==((n-2)*x+1,(n-2)*y-1)
                        assert 2*delta[0]+n*delta[1]>=C
                    else:
                        assert final==(1,y)
                        assert delta==(p.index(1),(n-2)*y-1)
                        assert 2*delta[0]+n*delta[1]>=C-2*(n-2)
                    round_cases+=1
        initial=min(2*(-c1-1)+n*(-c2+1)
                    for c1 in range(1,n+1) for c2 in range(1,n+1) if c1!=c2)
        assert initial==-n*(n+1)
        rows.append({'n':n,'words':words,'arc_checks':arcs,'round_cases':round_cases,
                     'round_cost':C,'initial_weighted_min':initial})
    print(json.dumps({'checks':rows,'total_words':sum(r['words'] for r in rows),
                      'total_arcs':sum(r['arc_checks'] for r in rows),
                      'total_round_cases':sum(r['round_cases'] for r in rows)},indent=2,sort_keys=True))


if __name__=='__main__':
    main()
