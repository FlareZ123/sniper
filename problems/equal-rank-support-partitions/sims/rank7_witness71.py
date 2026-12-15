#!/usr/bin/env python3
"""Exact rank-seven real binary matrix, no literal cap-five split even over F2.
All 128 joint-space extensions in both orientations; no external packages.
"""
from functools import lru_cache

M = (
    '01001110000011',
    '01011010000110',
    '01000110001110',
    '11000110000000',
    '00111001000001',
    '00011011010111',
    '00100101001001',
    '00000111011111',
    '00000000111111',
    '10000111010001',
    '10000000110001',
    '10010011010100',
    '11111000100001',
    '11110000101100',
)
N = 14
RANK = 7
CAP = 5
I = (0,1,2,3,4,5,8)
DEPS = {
    6: (0,-1,1,0,1,0,0), 7: (0,-1,1,0,0,1,0),
    9: (0,-1,0,1,0,1,0), 10: (0,0,-1,1,0,0,1),
    11: (-1,0,0,1,0,1,0), 12: (0,1,-1,1,1,-1,1),
    13: (-1,1,0,1,1,-1,1),
}

def encode(bits):
    return sum(int(x) << j for j,x in enumerate(bits))

def extend(W,x):
    return W if x in W else tuple(sorted(W+tuple(y^x for y in W)))

def span(xs):
    W=(0,)
    for x in xs:
        W=extend(W,x)
    return W

def rank_check():
    base=[tuple(map(int,M[i])) for i in I]
    for i,coeff in DEPS.items():
        assert tuple(sum(a*b for a,b in zip(coeff,col)) for col in zip(*base))==tuple(map(int,M[i]))
    assert len(span(map(encode,M)))==128
    assert len(span(map(encode,zip(*M))))==128
    assert len(span(encode(M[i][j] for j in I) for i in I))==128

def exclude(vectors):
    W=span(vectors)
    seen=set()
    count=states=0
    for rep in range(1<<N):
        if rep in seen:
            continue
        seen.update(rep^x for x in W)
        H=extend(W,rep)
        # Every admissible x is a literal submask of column c and lies in H.
        options=[(c,tuple(x for x in H if x&c==x)) for c in vectors]
        options.sort(key=lambda t:len(t[1]))
        @lru_cache(None)
        def possible(i,A,B):
            if i==N:
                return True
            c,opts=options[i]
            for x in opts:
                AA=extend(A,x)
                BB=extend(B,c^x)
                if len(AA)<=1<<CAP and len(BB)<=1<<CAP and possible(i+1,AA,BB):
                    return True
            return False
        assert not possible(0,(0,),(0,))
        states+=possible.cache_info().currsize
        possible.cache_clear()
        count+=1
    assert count==128 and len(seen)==1<<N
    return count,states

if __name__=='__main__':
    rank_check()
    # Sylvester: at least one of the joint row/column spaces has dimension <=8.
    for name,v in [('columns',tuple(map(encode,zip(*M)))),('rows',tuple(map(encode,M)))]:
        n,states=exclude(v)
        print(f'{name}: all {n} ambient extensions; {states} states; no cap-five split',flush=True)
    print('PASS: real rank seven, no cap-five split over F2')
