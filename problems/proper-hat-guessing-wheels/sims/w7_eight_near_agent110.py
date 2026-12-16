#!/usr/bin/env python3
"""A nonwinning near-strategy for proper W7, q=8. Exact enumeration."""
from itertools import product, combinations

ROWS = (
    "6666636666765455472526677233664723444472346646234",
    "6666742666364375257526665622634374453437436665652",
    "6656325644544166561557612121637333374777456666343",
    "6766632716771161166117117711611161177777356166642",
    "7455354645631174527116161111616111177277726366636",
    "4322333511531141124115115311411241153222224322333",
    "5555444511113141111413363331212223221233313422232",
)
assert all(len(row) == 49 for row in ROWS)
T = {(i,a,b): int(ROWS[i][7*(a-1)+b-1])
     for i,a,b in product(range(7),range(1,8),range(1,8))}
assert all(x in set(range(1,8))-{a,b} for (i,a,b),x in T.items())

def miss(w,h):
    return all((T[i,w[i-1]^h,w[(i+1)%7]^h]^h)!=w[i] for i in range(7))

def proper_words(palette):
    for w in product(palette,repeat=7):
        if all(w[i]!=w[(i+1)%7] for i in range(7)):
            yield w

def main():
    bad=[];n=0
    for d in range(1,8):
        for w in proper_words(set(range(1,8))-{d}):
            n+=1
            if miss(w,0) and miss(w,d):
                bad.append((d,w))
    assert n==546840
    expected=[
        (4,(1,2,6,2,5,2,3)),
        (4,(1,2,6,2,5,6,3)),
        (4,(5,6,2,6,1,2,7)),
        (4,(5,6,2,6,1,6,7)),
    ]
    assert bad==expected, bad
    representatives=[(d,w) for d,w in bad if w<tuple(x^d for x in w)]
    assert len(representatives)==2
    # Undo translation and quotient the unordered hub pairs.
    all_bad={(tuple(sorted((h,h^d))),tuple(x^h for x in w))
             for d,w in bad for h in range(8)}
    assert len(all_bad)==16
    print("directed normalized proper words",n,"bad",len(bad))
    print("unordered normalized words",n//2,"bad",len(representatives))
    print("literal bad hub-pair worlds",len(all_bad))
    for d,w in representatives:print(d,w)
    print("NOT WINNING: this is an exact near-witness only.")

if __name__=="__main__":
    main()
