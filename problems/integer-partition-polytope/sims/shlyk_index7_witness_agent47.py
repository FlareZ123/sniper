#!/usr/bin/env python3
"""Exact certificate for index seven at totals 254 and 255.
Only standard-library integer and Fraction arithmetic is used.
The facet and dual coefficients are supplied as certificates, not assumed.
"""
from fractions import Fraction as F
from itertools import combinations

CASES = [
    {
        'w': (2,13,14,18,23,63,121),
        'primal_den': 12,
        'primal': [
            (2,(0,0,0,1,5,0,1)), (2,(0,0,5,0,0,1,1)),
            (3,(0,4,0,1,0,1,1)), (1,(1,0,0,0,0,4,0)),
            (2,(1,0,1,3,0,1,1)), (1,(3,0,0,1,2,1,1)),
            (1,(6,0,0,0,0,0,2)),
        ],
        'facets': [
            ((-1200,-1145,-1140,-1120,-1216,-1500),121),
            ((-464,-475,-828,-304,-496,-580),363),
            ((-420,-310,-399,-755,-353,-525),242),
            ((-232,-177,-172,-152,-248,-532),121),
            ((-216,-73,-60,-8,-64,-28),121),
        ],
        'dual': [F(1762,381),F(12595,4572),F(2189,762),F(4597,2286),F(5881,2286),F(643,762),F(-1254,127)],
        'expected': (3100,11,462,263,12,187),
    },
    {
        'w': (5,14,18,22,29,57,110),
        'primal_den': 14,
        'primal': [
            (2,(0,0,0,0,5,0,1)), (3,(0,0,0,4,0,1,1)),
            (2,(0,5,1,0,0,1,1)), (1,(1,0,0,1,0,4,0)),
            (4,(1,0,3,0,1,1,1)), (1,(2,4,0,1,0,1,1)),
            (1,(7,0,0,0,0,0,2)),
        ],
        'facets': [
            ((-225,-212,-260,-330,-315,-255),22),
            ((-255,-263,-181,-374,-698,-289),275),
            ((-45,-16,-8,-22,-19,-7),22),
            ((-15,-16,-22,-78,-21,-3),50),
            ((-15,-9,-43,-22,-21,-17),22),
            ((-5,-4,-4,-6,-7,-11),2),
        ],
        'dual': [F(611,119),F(9144,2975),F(7288,2975),F(12657,2975),F(3259,850),F(909,5950),F(-441,34)],
        'expected': (736,8,28,18,0,10),
    },
]


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def fiber(w):
    n=sum(w); d=len(w); center=(1,)*d
    def rec(i,rem,v):
        if i==d-1:
            if rem%w[i]==0:
                y=v+(rem//w[i],)
                if y!=center:
                    yield y
            return
        for c in range(rem//w[i]+1):
            yield from rec(i+1,rem-c*w[i],v+(c,))
    return list(rec(0,n,()))


def status_six(cols):
    # RREF of Y lambda = 1. Inconsistency, deficient column rank, or
    # unique nonpositive solution. A positive deficient-rank solution
    # can be compressed to <=5 columns by a kernel perturbation.
    a=[[F(x) for x in row]+[F(1)] for row in zip(*cols)]
    r=0;piv=[]
    for j in range(7):
        k=next((k for k in range(r,7) if a[k][j]),None)
        if k is None:continue
        a[r],a[k]=a[k],a[r]
        q=a[r][j];a[r]=[v/q for v in a[r]]
        for k in range(7):
            if k!=r and a[k][j]:
                q=a[k][j];a[k]=[x-q*y for x,y in zip(a[k],a[r])]
        piv.append(j);r+=1
    if 6 in piv:return 'inconsistent'
    if len(piv)<6:return 'rankdef'
    assert piv==list(range(6))
    assert not all(a[i][6]>0 for i in range(6)),(cols,a)
    return 'nonpositive'


def check(case):
    w=case['w'];n=sum(w);Y=fiber(w);center=(1,)*7
    assert len(set(Y))==len(Y)
    assert all(dot(w,y)==n and y!=center and min(y)>=0 for y in Y)
    p=case['primal'];den=case['primal_den']
    assert len(p)==7 and len({y for c,y in p})==7
    assert all(c>0 and y in Y for c,y in p)
    assert sum(c for c,y in p)==den
    assert all(sum(c*y[j] for c,y in p)==den for j in range(7))
    dual=case['dual'];L=sum(dual);assert 5<L<=6
    caps=[F(max(y)) for y in Y]
    for a,b in case['facets']:
        assert b>0
        for i,y in enumerate(Y):
            z=tuple(v-1 for v in y[:-1]);v=dot(a,z)
            assert v<=b
            caps[i]=max(caps[i],F(b-v,b))
    # Every selected coefficient lambda satisfies lambda*c_y <= 1:
    # coordinate nonnegativity or averaging a valid facet inequality.
    # Therefore L = sum lambda*dual.y <= number of terms.
    # In a six-term representation each term >= L-5, hence
    # dual.y/c_y >= L-5 for every selected y.
    survivors=[]
    for y,c in zip(Y,caps):
        a=dot(dual,y);assert a<=c
        if a>=(L-5)*c:survivors.append(y)
    count={'inconsistent':0,'rankdef':0,'nonpositive':0}
    for cols in combinations(survivors,6):count[status_six(cols)]+=1
    result=(len(Y),len(survivors),sum(count.values()),count['inconsistent'],count['rankdef'],count['nonpositive'])
    assert result==case['expected'],result
    print('PASS index=7 total='+str(n),'fiber='+str(len(Y)),'dual='+str(L),'facets='+str(len(case['facets'])),
          'survivors='+str(len(survivors)),'six-subsets='+str(sum(count.values())),count)


if __name__=='__main__':
    for case in CASES:check(case)
