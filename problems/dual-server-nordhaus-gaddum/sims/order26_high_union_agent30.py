#!/usr/bin/env python3
"""Exact scalar certificate for the new n26,b7,t3 high-union boundary.

Only the self-contained Agent30 canonical arithmetic module is imported.
The graph constructions and terminal incidence arguments are in
order26-seven-server-high-frontier-agent30.md.
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter
import json
import order27_high_agent30 as B

def cap(d,l):
    return max(y for y in range(24-l)
               if B.cost(23,7,4,(d,l,1),3,(2,1),3,3,l,0,0,y)<=7-l)

def main():
    counts=Counter();failures=[];total=0
    # Sorting the three pair-bin sizes loses no cases: singleton counts
    # are still enumerated in all orders relative to those sorted bins.
    for ys in combinations_with_replacement(range(1,10),3):
        S=11-sum(ys)
        if S<0:continue
        for Is in B.comps(S,3):
            total+=1;best=100
            for i,j in combinations(range(3),2):
                r,s=ys[i],ys[j]
                x,y=S-Is[i],S-Is[j]
                repair=B.cost(23,7,4,(11,4,1),3,(2,1),1,1,r,s,x,y)
                best=min(best,r+s+2+repair)
            counts[best]+=1
            if best>10:failures.append((ys,Is,best))
    assert total==386 and not failures,(total,failures)
    caps={(d,l):cap(d,l) for d,l in ((8,2),(10,5),(11,4),(11,5))}
    assert caps=={(8,2):16,(10,5):2,(11,4):6,(11,5):3}
    # Terminal incidence constants in the two five-point seed arguments.
    assert 18*1 == 3*(10-5+1)
    assert 3*(11-5+1)>18
    assert 5+2*(18-7-3)==3*(11-5+1)
    assert (23-5-3)//5==3 and (23-5-4)//5==2
    print(json.dumps(dict(status='PASS',scope='n26-b7-t3-high-boundary',
                          scalar_cases=total,best_total_counts=dict(counts),
                          failures=failures,
                          monochromatic_caps={str(k):v for k,v in caps.items()}),
                     sort_keys=True))

if __name__=='__main__':main()
