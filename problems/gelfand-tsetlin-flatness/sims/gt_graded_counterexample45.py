#!/usr/bin/env python3
"""Exact finite certificate for the S_25 characteristic-five JM rank drop.
Only the Python standard library is needed; no group-algebra computation.
Tableau degree is Hu--Mathas's addable-minus-removable-below recursion.
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, product
from math import prod

P = 5
WORD = (0,1,2,4,0,3,3,1,4,4,0,1,2,3,1,0,2,1,2,3,4,0,0,1,3)
TAIL = (
    (0,0,0,1,1,1,2,-1,2,0),
    (0,0,0,1,1,1,-1,2,2,0),
    (0,0,0,1,0,0,1,-1,1,1),
    (0,0,0,1,0,0,-1,1,1,1),
    (0,0,0,-1,0,-1,0,-1,-1,-1),
    (0,0,0,-1,0,-1,-1,0,-1,-1),
    (-1,-1,-1,0,0,-2,0,-1,0,-2),
    (-1,-1,-1,0,0,-2,-1,0,0,-2),
)
DUAL = ((2,-2,-3,3,0,0,0,0), (1,-1,0,0,-3,3,0,0),
        (1,-1,0,0,0,0,-3,3))


def addable_cells(shape):
    for i, length in enumerate(shape + (0,)):
        if i == 0 or shape[i-1] > length:
            yield i, length


def removable_cells(shape):
    for i, length in enumerate(shape):
        if i+1 == len(shape) or length > shape[i+1]:
            yield i, length-1


def enumerate_paths(word):
    states = [((), (), 0)]  # shape, normalized contents, degree
    counts = [1]
    for residue in word:
        more = []
        for shape, b, d in states:
            for i,j in addable_cells(shape):
                c = j-i
                if c % P != residue:
                    continue
                if i == len(shape):
                    new_shape = shape + (1,)
                else:
                    new_shape = shape[:i]+(shape[i]+1,)+shape[i+1:]
                inc = sum(r>i and (s-r-c)%P==0 for r,s in addable_cells(new_shape))
                inc -= sum(r>i and (s-r-c)%P==0 for r,s in removable_cells(new_shape))
                more.append((new_shape,b+((c-residue)//P,),d+inc))
        states = more
        counts.append(len(states))
    return states, counts


def main():
    states,counts = enumerate_paths(WORD)
    expected = [(0,0,0,-1,0,x,-1-x,0,y,-1-y,1,1,-1,-1,-1)+t
                for x,y,t in product((0,-1),(0,-1),TAIL)]
    assert len(states) == 32
    assert [b for _,b,_ in states] == expected
    assert len(set(expected)) == 32
    h = defaultdict(Counter)
    for sh,b,d in states:
        h[sh][d] += 1
    assert h == {
        (7,5,4,2,2,2,2,1): Counter({-3:1,-1:3,1:3,3:1}),
        (7,5,4,4,3,2): Counter({-2:1,0:3,2:3,4:1}),
        (9,8,4,2,1,1): Counter({-3:1,-1:3,1:3,3:1}),
        (12,5,4,2,1,1): Counter({-2:1,0:3,2:3,4:1}),
    }
    corner = Counter()
    for sh, ds in h.items():
        for d1,d2 in product(ds,repeat=2):
            corner[d1+d2] += ds[d1]*ds[d2]
    assert corner == Counter({-6:2,-4:14,-2:42,0:70,2:70,4:42,6:14,8:2})
    for L in DUAL:
        assert sum(L) == 0
        assert all(sum(a*t[i] for a,t in zip(L,TAIL)) == 0 for i in range(10))
    # Full tensor-product duals, in the exact enumeration order.
    weights = [tuple(a*b*c for a,b,c in product((1,-1),(1,-1),L)) for L in DUAL]
    def evaluate(indices):
        vals = [prod(b[i] for i in indices) for b in expected]
        return [sum(w*v for w,v in zip(L,vals)) for L in weights]
    # In addition to the affine test, directly check every monomial of degree <=3.
    checked = 0
    for d in range(4):
        for inds in combinations_with_replacement(range(len(WORD)),d):
            assert evaluate(inds) == [0,0,0]
            checked += 1
    cols = [evaluate((5,8,i,21)) for i in (15,18,19)]
    M = tuple(zip(*cols))
    assert M == ((0,0,6),(0,6,3),(3,3,3))
    (a,b,c),(d,e,f),(g,h,i)=M
    det=a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
    assert det == -108 and det%P != 0
    involutions=[1,1]
    for n in range(2,len(WORD)+1):
        involutions.append(involutions[-1]+(n-1)*involutions[-2])
    print('prefix path counts:', counts)
    print('tableaux:', len(states), 'corner graded dimensions:', sorted(corner.items()))
    print('low-degree monomials checked:',checked)
    print('quartic pairing matrix:', M, 'determinant:',det,'mod 5:',det%5)
    print('I_25 =',involutions[-1],'; modular dimension at most',involutions[-1]-1)
    print('PASS: all exact finite checks')


if __name__ == '__main__':
    main()
