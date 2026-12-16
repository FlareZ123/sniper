#!/usr/bin/env python3
"""Exhaustive PGL2 orbit coverage for the FourValueEight10.cpp representatives."""
import itertools
p=17;inf=17
gens=[[((x+1)%p if x<p else inf) for x in range(18)],
      [(3*x%p if x<p else inf) for x in range(18)],
      [(pow(x,-1,p) if 0<x<p else 0 if x==inf else inf) for x in range(18)]]
expected=[(2,3,4,5,7),(2,3,5,6,7),(2,3,4,5,6),(2,3,4,6,7),
          (3,4,5,6,8),(2,3,5,6,8),(2,4,5,6,8),(2,3,4,5,8),
          (2,3,5,8,10),(2,3,5,6,9),(3,4,5,7,8),(2,3,4,7,8),
          (3,4,5,6,9),(2,3,5,7,8),(2,3,4,6,10),(2,4,6,7,8),
          (2,5,6,8,9)]
sets={sum(1<<x for x in c) for c in itertools.combinations(range(18),8)}
assert len(sets)==43758
reps=[];sizes=[]
while sets:
    x=min(sets);sets.remove(x);Q=[x];n=0
    while n<len(Q):
        y=Q[n];n+=1
        for g in gens:
            z=sum(1<<g[i] for i in range(18) if y>>i&1)
            if z in sets:sets.remove(z);Q.append(z)
    z=min(y for y in Q if (y&3)==3 and (y>>17)&1)
    rep=tuple(i for i in range(18) if z>>i&1);reps.append(rep[2:-1]);sizes.append(len(Q))
    print(len(Q),rep)
assert reps==expected and len(reps)==17 and sum(sizes)==43758
print("PASS: 17 orbits cover all 43758 time sets")
