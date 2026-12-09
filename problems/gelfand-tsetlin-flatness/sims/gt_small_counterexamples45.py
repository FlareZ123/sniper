#!/usr/bin/env python3
"""Exact certificates for three small graded-corner rank defects (stdlib)."""
from collections import Counter
from itertools import permutations
from math import prod

WORDS = {
    (3,13): (0,1,2,0,1,2,0,1,0,2,1,0,1),
    (5,15): (0,4,3,2,1,0,2,3,4,1,0,4,3,2,3),
    (3,16): (0,1,2,0,1,2,0,1,0,2,0,1,2,0,1,0),
}
DUAL = [
    [-1,1,0,1,-1,0,0,0,0,0,0,0],
    [-1,0,1,1,0,-1,0,0,0,0,0,0],
    [0,-2,2,0,0,0,1,1,-2,0,0,0],
    [0,0,0,0,0,0,-1,1,0,1,-1,0],
    [0,-2,2,0,0,0,-1,1,0,2,0,-2],
]
MONOMIALS = [(2,9),(2,10),(6,9),(6,10),(7,9)]


def addable(shape):
    for i, length in enumerate(shape + (0,)):
        if i == 0 or shape[i-1] > length:
            yield i, length


def removable(shape):
    for i, length in enumerate(shape):
        if i+1 == len(shape) or length > shape[i+1]:
            yield i, length-1


def paths(p, word):
    states = [((), (), 0)]
    counts = [1]
    for r in word:
        new = []
        for sh, b, d in states:
            for i,j in addable(sh):
                c = j-i
                if c % p != r:
                    continue
                s = sh+(1,) if i == len(sh) else sh[:i]+(sh[i]+1,)+sh[i+1:]
                inc = sum(a>i and (b0-a-c)%p==0 for a,b0 in addable(s))
                inc -= sum(a>i and (b0-a-c)%p==0 for a,b0 in removable(s))
                new.append((s,b+((c-r)//p,),d+inc))
        states = new
        counts.append(len(states))
    return states, counts


def corner(states):
    return Counter(d+e for sh,_,d in states for th,_,e in states if sh==th)


def det(M):
    return sum((-1)**sum(s[i]>s[j] for i in range(len(s)) for j in range(i+1,len(s)))
               *prod(M[i][j] for i,j in enumerate(s)) for s in permutations(range(len(M))))


def main():
    for (p,n),word in WORDS.items():
        states,counts = paths(p,word)
        H = corner(states)
        assert len(word)==n and len({b for _,b,_ in states})==len(states)
        assert tuple((-r)%p for r in word)!=word
        print(f'p={p}, n={n}: prefix counts {counts}, tableaux {len(states)}, corner {dict(sorted(H.items()))}')
        if n==15:
            assert Counter((s,d) for s,_,d in states)==Counter({
                ((6,5,2,2),1):1, ((5,5,3,2),0):1,
                ((4,2,2,2,2,1,1,1),1):1, ((4,2,2,2,1,1,1,1,1),0):1})
            assert H=={0:2,2:2}
        elif n==16:
            assert len(states)==2 and all(s==(4,3,3,2,2,1,1) and d==0 for s,_,d in states)
            assert H=={0:4}
        else:
            assert len(states)==12 and H=={-2:4,0:24,2:24,4:4}
            pts=[b for _,b,_ in states]
            for l in DUAL:
                assert sum(l)==0 and all(sum(a*b[i] for a,b in zip(l,pts))==0 for i in range(n))
            M=[[sum(a*b[i]*b[j] for a,b in zip(l,pts)) for i,j in MONOMIALS] for l in DUAL]
            assert M==[[-2,0,2,0,4],[-3,-2,3,2,6],[-2,-4,2,4,2],[0,0,0,-4,0],[-2,-4,-2,-8,2]]
            assert det(M)==128 and det(M)%p==2
            print('five duals annihilate affine functions; quadratic determinant',det(M))
    print('All exact finite checks passed.')


if __name__=='__main__':
    main()
