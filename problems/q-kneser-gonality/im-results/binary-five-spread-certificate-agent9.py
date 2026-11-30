"""Exact certificate of mu(2,5)=9 and the spread-plus-one witness."""
G = [
    (1,2,4,8,16),
    (2,4,3,16,24),
    (4,20,30,25,11),
    (8,3,27,13,9),
    (16,15,12,10,7),
]

def L(x, a):
    y = 0
    for i in range(5):
        if (x >> i) & 1:
            for j in range(5):
                if (a >> j) & 1:
                    y ^= G[i][j]
    return y

for x in range(1,32):
    assert set(L(x,a) for a in range(32)) == set(range(32))
for x in range(1,4):
    assert set(L(x,a) for a in range(8)) == set(range(8))

spread = [{x | (L(x,a)<<5) for x in range(1,32)} for a in range(32)]
spread.append({a<<5 for a in range(1,32)})
assert len(spread)==33 and all(len(U)==31 for U in spread)
assert len(set.union(*spread))==1023
W = {x | (a<<5) for x in range(4) for a in range(8)}-{0}
assert len(W)==31
assert W not in spread
sizes=[len(W & U) for U in spread]
assert sizes == [3]*8 + [0]*24 + [7]
assert sum(x>0 for x in sizes)==9
print("mu(2,5)=9 witness; cut",34*(2**25-33)+2*9)
