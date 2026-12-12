#!/usr/bin/env python3
"""Exact scalar residual frontier after the p=24 certificates."""
from math import factorial as f
from idle_exception_scalar68 import layout,catalogue
expected={
 4:{3:range(15,80),4:range(15,28),5:range(15,21),6:range(15,19),
    7:range(15,19),8:range(15,19),9:range(15,19),10:range(15,19),
    11:range(15,20),12:[17,20]},
 6:{4:[16],7:[16],8:[16],9:[16,17],10:range(16,19),
    11:range(16,20),12:range(16,21),13:range(17,21),14:[20,21]}}
total=0
for e in (4,6):
    bad=set();checks=0
    for t in range((23+e)//2+2,12*(3+1)**2):
        for K in range(e+1-3,t+1):
            checks+=1
            L=layout(e-1,3+K-(e-1))*f(min(t-3,t-K))
            A=catalogue(t,3,K)
            if min(L,A)>f(t-e//2):bad.add((t,K))
    assert bad=={(t,K) for K,ts in expected[e].items() for t in ts}
    print('e',e,'checks',checks,'residual',len(bad),'max t',max(t for t,K in bad))
    total+=len(bad)
assert total==134
