#!/usr/bin/env python3
"""Exact standalone checks for Agent13's restricted P6 and W7 count barriers."""
from itertools import product
from collections import Counter

A = range(8)
def E(b):
    return (b + 4) % 8 if b != 4 else 2
def S(a,c):
    return next(b for b in [(c+1)%8,(c+2)%8] if b != a and E(b) != a)
def M(b,d):
    return next((c for c in [(d+k)%8 for k in (1,2,3)]
                 if (b-c)%8 not in (0,1,2)), (d+1)%8)

def check_p6():
    for b in A:
        assert E(b) in A and E(b) not in (0,b)
    for a,c in product(A,repeat=2):
        assert S(a,c) in A and S(a,c) not in (a,c)
        assert M(a,c) in A and M(a,c) not in (a,c)
    N=F=0
    for a,b,c,d,z,f in product(A,repeat=6):
        if a==0 or f==0 or a==b or b==c or c==d or d==z or z==f:
            continue
        N+=1
        F+=not any([a==E(b),b==S(a,c),c==M(b,d),
                    d==M(z,c),z==S(f,d),f==E(z)])
    assert (N,F)==(102942,28614)
    print("P6",N,F)

ROWS = [
    "6564633665770770131407751217077063676376447707001512221512122231",
    "1215323345553333676707064247070462652206666632041515313310140104",
    "3557332273673373336733732010011255563115606004405554344542640422",
    "2265525634407344344553432266222672711721346633441475175424451251",
    "6461142562652625473773336261162150555055220070714050105560611331",
    "4466277655662206555537704400110023722776441111004471117455052200",
    "4411145460066776701177767056677665553326744677764011145040013330",
]
def check_w7():
    rules = [list(map(int,row)) for row in ROWS]
    assert len(rules)==7 and all(len(row)==64 for row in rules)
    for i in range(7):
        for a,b in product(A,repeat=2):
            assert rules[i][8*a+b] in A and rules[i][8*a+b] not in (a,b)
    N,F=Counter(),Counter()
    for c in product(A,repeat=7):
        if any(c[i]==c[(i+1)%7] for i in range(7)):
            continue
        k=len(set(c))
        N[k]+=1
        F[k]+=all(c[i]!=rules[i][8*c[(i-1)%7]+c[(i+1)%7]] for i in range(7))
    assert [N[k] for k in range(3,8)]==[7056,117600,376320,282240,40320]
    assert [F[k] for k in range(3,8)]==[1135,22922,76597,57919,8273]
    assert sum(F.values())==166846
    for k in range(3,8):
        assert (9-k)*F[k]<N[k]
        print("W7",k,N[k],F[k],N[k]//(9-k))

if __name__=="__main__":
    check_p6()
    check_w7()
