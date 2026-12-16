"""Exact canonical RF degree check for the seven-label W and known L,R."""
from collections import Counter
from itertools import product

def degrees(words, n):
    def rf(s, t):
        return not any((w & s) == s and not (w & t) for w in words)
    out = Counter()
    for assignment in product(range(3), repeat=n):
        s = sum(1 << i for i,v in enumerate(assignment) if v == 1)
        t = sum(1 << i for i,v in enumerate(assignment) if v == 2)
        if not rf(s,t):
            continue
        if any(rf(s ^ (1<<i),t) for i in range(n) if (s>>i)&1):
            continue
        if any(rf(s,t ^ (1<<i)) for i in range(n) if (t>>i)&1):
            continue
        out[(s|t).bit_count()] += 1
    return dict(sorted(out.items()))

def mask(s):
    return sum(1 << (int(i)-1) for i in s)

# alpha_1,alpha_2,alpha_3,a1,a2,a3,a4, in that bit order.
W = [0,1,2,4,7,24,96,25,26,98,100,50,58,114]
L = list(map(mask, ["2345","123","134","145","13","14","23","34","45","3","4",""]))
R = list(map(mask, ["123","126","156","234","345","456","12","16","23","34","45","56",""]))
for name, words, n, expected in [
    ("W",W,7,{2:7,3:16}), ("L",L,5,{2:2,3:6}), ("R",R,6,{2:3,3:14})]:
    actual = degrees(words,n)
    assert actual == expected, (name,actual,expected)
    print(name, actual)
print("PASS")
