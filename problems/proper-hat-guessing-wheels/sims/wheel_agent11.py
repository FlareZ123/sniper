"""Exact independent verifier for the W4 seven-color strategy."""
from itertools import product

T = [[[2,5,4,6,6,5],[4,1,1,3,1,3],[4,1,4,6,1,1],[6,6,6,6,6,5],[6,6,4,6,6,3],[2,5,1,2,2,2]],[[5,4,5,5,6,5],[3,3,1,3,3,5],[6,4,6,1,6,5],[2,6,6,6,6,2],[3,6,6,3,2,1],[2,1,1,2,2,2]],[[5,6,6,2,3,2],[3,4,5,3,3,1],[5,5,6,5,6,5],[5,1,2,3,3,3],[2,4,6,2,3,2],[2,1,1,2,4,1]],[[4,3,4,2,6,4],[5,4,1,3,4,4],[5,5,2,1,4,1],[5,5,2,5,2,2],[4,1,2,1,3,2],[3,3,2,3,3,1]]]

def guess(i, x, u, v):
    return (x + T[i][(u-x)%7-1][(v-x)%7-1]) % 7

def rim_wins(x,a,b,c,d):
    return (guess(0,x,b,d)==a, guess(1,x,a,c)==b,
            guess(2,x,b,d)==c, guess(3,x,a,c)==d)

for mat in T:
    for u,v in product(range(1,7), repeat=2):
        assert mat[u-1][v-1] in set(range(1,7))-{u,v}
total=normal=pair_checks=0
for a,b,c,d in product(range(7),repeat=4):
    if not (a!=b and b!=c and c!=d and d!=a):
        continue
    allowed=set(range(7))-{a,b,c,d}
    safe=[x for x in allowed if not any(rim_wins(x,a,b,c,d))]
    assert len(safe)<=1
    hub=safe[0] if safe else min(allowed)
    pair_checks+=len(allowed)*(len(allowed)-1)//2
    for x in allowed:
        assert any(rim_wins(x,a,b,c,d)) or hub==x
        total+=1
        normal+=a==0
assert (total,normal,pair_checks)==(4410,630,5460)
print("PASS",total,"proper colorings;",normal,"normalized;",pair_checks,"center pairs")
