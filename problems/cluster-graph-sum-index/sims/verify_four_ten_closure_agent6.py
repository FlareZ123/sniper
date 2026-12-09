"""Independent small checks for the four-ten closure (not the full census)."""
from itertools import combinations
from math import gcd
from collections import Counter

def palette(a):
    return {x+y for x,y in combinations(a,2)}

witness = (
    (4,10,14,20,24,26,30,36,40,46),
    (2,12,16,18,22,28,32,38,44,48),
    (5,9,15,19,25,29,31,35,41,51),
    (7,11,13,17,23,27,33,37,43,49),
)
assert len(set().union(*map(set,witness))) == 40
ps = list(map(palette,witness))
assert list(map(len,ps)) == [23,26,25,26]
assert len(set.union(*ps)) == 27
t=10
total=eligible=0
hist=Counter()
for inner in combinations(range(1,2*t-1),t-1):
    a=(0,*inner)
    b=tuple(x for x in range(2*t) if x not in a)
    total+=1
    ea=a[-1]-a[0]
    eb=b[-1]-b[0]
    if ea not in (2*t-3,2*t-2) or eb not in (2*t-3,2*t-2): continue
    if gcd(*(x-a[0] for x in a)) != 1 or gcd(*(x-b[0] for x in b)) != 1: continue
    eligible+=1
    p,q=palette(a),palette(b)
    if len(p)>=t-2+ea and len(q)>=t-2+eb:
        hist[len(p|q)]+=1
assert (total,eligible,sum(hist.values()),min(hist)) == (48620,29171,26947,27)
print("PASS", total,eligible,sum(hist.values()),sorted(hist.items()))
