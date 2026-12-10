"""Exact projective slope census for r=10 middle split units in F17."""
from collections import Counter
from itertools import combinations
P=17
hist=Counter(); exceptional=0
for X in combinations(range(2,P),10):
    weights=[]
    for x in X:
        d=1
        for y in X:
            if y!=x: d=d*(x-y)%P
        weights.append(pow(d,-1,P))
    h=Counter(w*w%P for w in weights)
    n=max(h.values());hist[n]+=1
    if n>=8:
        exceptional+=1
        assert n==8 and len(h)==2
        unit=next(k for k,v in h.items() if v==8)
        heavy=next(k for k,v in h.items() if v==2)
        assert heavy*pow(unit,-1,P)%P==13
        assert {a for a in range(P) if a*a%P==13}=={8,9}
assert hist=={2:1176,3:1344,4:462,8:21}
assert sum(hist.values())==3003 and exceptional==21
print('3003 slope sets; histogram',dict(sorted(hist.items())),
      '; 21 exceptional, heavy/unit square ratio 13 PASS')
