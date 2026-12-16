"""Literal independent fixed-hub count, no heuristic or solver."""
from itertools import product
ROWS = [
    "5354533625652210010011201022125652263466431001003",
    "3366663254224533403402040240101666013163132512215",
    "2244542366434416655612255522160036132003421200011",
    "6655611443432444343346655221601001160106114434034",
    "5552262400433310611631061160555222210011605552223",
]
def counts(q):
    c = {3:0,4:0,5:0}
    for w in product(range(q),repeat=5):
        if all(w[i]!=w[(i+1)%5] for i in range(5)):
            if q==8 or all(int(ROWS[i][7*w[i-1]+w[(i+1)%5]])!=w[i] for i in range(5)):
                c[len(set(w))]+=1
    return c
assert all(len(row)==49 for row in ROWS)
assert all(0<=int(ROWS[i][7*a+b])<7 and int(ROWS[i][7*a+b]) not in (a,b)
           for i in range(5) for a,b in product(range(7),repeat=2))
assert counts(7)=={3:190,4:973,5:525}
assert counts(8)=={3:1680,4:8400,5:6720}
assert all(8*counts(7)[s]<counts(8)[s] for s in (3,4,5))
print("PASS: fixed-hub misses 190,973,525; visible views 1680,8400,6720")
