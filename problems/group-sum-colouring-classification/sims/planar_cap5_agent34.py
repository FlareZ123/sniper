#!/usr/bin/env python3
"""Exact degree-five planar detector construction certificate (Agent 34).
Standard library only; finite arithmetic, not an exhaustive graph search.
See the accompanying manuscript for the all-prime proof and small-order exclusions.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd, isqrt

BLOCKS = {
    '3': {
        'j': 3,
        'x': 7,
        'y': 10,
        'F': ((0, 1, 4), (0, 1, 5), (0, 2, 4), (0, 2, 6), (0, 5, 6), (1, 3, 4), (1, 3, 5), (2, 3, 4), (2, 3, 5), (2, 5, 6)),
        'D': (),
        'order': (5, 2, 3, 1, 4, 0, 6),
        'C': 846465,
    },
    '4': {
        'j': 4,
        'x': 8,
        'y': 12,
        'F': ((0, 3, 5), (0, 3, 6), (0, 4, 6), (0, 4, 7), (0, 5, 7), (1, 2, 3), (1, 2, 4), (1, 3, 5), (1, 4, 7), (1, 5, 7), (2, 3, 6), (2, 4, 6)),
        'D': (),
        'order': (4, 2, 6, 1, 3, 0, 7, 5),
        'C': 17988825,
    },
    '5': {
        'j': 5,
        'x': 9,
        'y': 14,
        'F': ((0, 2, 4), (0, 2, 7), (0, 4, 5), (0, 5, 8), (0, 7, 8), (1, 3, 5), (1, 3, 6), (1, 5, 8), (1, 6, 8), (2, 3, 4), (2, 3, 6), (2, 6, 7), (3, 4, 5), (6, 7, 8)),
        'D': (),
        'order': (1, 3, 8, 5, 6, 2, 7, 0, 4),
        'C': 363821957,
    },
    '8': {
        'j': 8,
        'x': 12,
        'y': 20,
        'F': ((0, 1, 5), (0, 1, 8), (0, 5, 11), (0, 7, 8), (0, 7, 11), (1, 2, 6), (1, 2, 8), (1, 5, 6), (2, 3, 6), (2, 3, 9), (2, 8, 9), (3, 4, 6), (3, 4, 10), (3, 9, 10), (4, 5, 6), (4, 5, 11), (4, 10, 11), (7, 8, 9), (7, 9, 10), (7, 10, 11)),
        'D': (),
        'order': (2, 4, 3, 6, 9, 10, 1, 5, 11, 7, 0, 8),
        'C': 3204816170363,
        'A': 1754460984151,
        'A2': 712909487363,
        'mark2': (0, 1),
        'Aprime': 6613649078823708554597383,
        'Cprime': 14323583209464311191024427,
    },
    '11': {
        'j': 11,
        'x': 17,
        'y': 28,
        'F': ((0, 1, 3), (0, 1, 14), (0, 2, 6), (0, 2, 14), (0, 3, 8), (0, 6, 8), (1, 3, 10), (1, 4, 10), (1, 4, 14), (2, 4, 13), (2, 4, 14), (2, 6, 13), (3, 8, 16), (3, 10, 16), (4, 10, 15), (4, 13, 15), (5, 7, 12), (5, 7, 16), (5, 8, 11), (5, 8, 16), (5, 11, 12), (6, 8, 11), (6, 9, 11), (6, 9, 13), (7, 10, 15), (7, 10, 16), (7, 12, 15), (9, 11, 12), (9, 12, 15), (9, 13, 15)),
        'D': ((0, 6, 8), (4, 10, 15)),
        'order': (9, 11, 12, 5, 6, 8, 7, 16, 15, 10, 13, 3, 4, 1, 0, 2, 14),
        'C': 555018760295065889,
        'marks': ((0, 0, 305542257088599573), (0, 1, 307556732581220613), (1, 0, 306955852413132957)),
        'gcd': 2,
    },
    '13': {
        'j': 13,
        'x': 20,
        'y': 33,
        'F': ((0, 3, 13), (0, 3, 17), (0, 11, 15), (0, 11, 16), (0, 13, 15), (0, 16, 17), (1, 2, 5), (1, 2, 14), (1, 4, 5), (1, 4, 14), (2, 5, 18), (2, 6, 14), (2, 6, 16), (2, 16, 18), (3, 10, 13), (3, 10, 19), (3, 17, 19), (4, 5, 19), (4, 12, 14), (4, 12, 19), (5, 7, 10), (5, 7, 18), (5, 10, 19), (6, 12, 14), (6, 12, 17), (6, 16, 17), (7, 8, 9), (7, 8, 18), (7, 9, 10), (8, 9, 15), (8, 11, 15), (8, 11, 18), (9, 10, 13), (9, 13, 15), (11, 16, 18), (12, 17, 19)),
        'D': ((0, 16, 17), (2, 5, 18), (5, 10, 19)),
        'order': (8, 9, 18, 7, 11, 15, 0, 16, 13, 10, 5, 3, 19, 17, 2, 6, 12, 4, 14, 1),
        'C': 1056368660700376285239,
        'marks': ((0, 0, 579870620933723927535), (0, 3, 570704617189768804519)),
        'gcd': 6,
    },
    '15': {
        'j': 15,
        'x': 23,
        'y': 38,
        'F': ((0, 1, 15), (0, 1, 20), (0, 2, 4), (0, 2, 20), (0, 4, 15), (1, 9, 20), (1, 9, 22), (1, 15, 22), (2, 4, 14), (2, 7, 14), (2, 7, 20), (3, 8, 16), (3, 8, 22), (3, 9, 18), (3, 9, 22), (3, 10, 16), (3, 10, 18), (4, 14, 17), (4, 15, 17), (5, 6, 10), (5, 6, 12), (5, 10, 16), (5, 12, 21), (5, 16, 21), (6, 10, 18), (6, 12, 19), (6, 18, 19), (7, 9, 13), (7, 9, 20), (7, 13, 14), (8, 11, 21), (8, 11, 22), (8, 16, 21), (9, 13, 18), (11, 12, 19), (11, 12, 21), (11, 17, 19), (11, 17, 22), (13, 14, 17), (13, 17, 19), (13, 18, 19), (15, 17, 22)),
        'D': ((3, 9, 18), (3, 9, 22), (11, 17, 22), (13, 17, 19)),
        'order': (14, 17, 15, 4, 0, 2, 1, 20, 7, 13, 9, 22, 18, 19, 11, 8, 3, 16, 10, 21, 6, 5, 12),
        'C': 1469152209098061474762689,
        'marks': ((0, 0, 802987090217585763386505), (0, 1, 807261235320811662579017)),
        'gcd': 2,
    },
    '17': {
        'j': 17,
        'x': 26,
        'y': 43,
        'F': ((0, 3, 5), (0, 3, 19), (0, 5, 23), (0, 19, 25), (0, 23, 25), (1, 2, 4), (1, 2, 12), (1, 4, 24), (1, 12, 16), (1, 16, 24), (2, 4, 11), (2, 9, 11), (2, 9, 12), (3, 5, 20), (3, 6, 19), (3, 6, 21), (3, 20, 21), (4, 11, 15), (4, 15, 24), (5, 7, 8), (5, 7, 20), (5, 8, 23), (6, 14, 18), (6, 14, 21), (6, 18, 19), (7, 8, 10), (7, 10, 13), (7, 13, 20), (8, 10, 15), (8, 13, 15), (8, 13, 20), (8, 20, 21), (8, 21, 23), (9, 10, 13), (9, 10, 22), (9, 11, 13), (9, 12, 22), (10, 15, 17), (10, 17, 22), (11, 13, 15), (12, 16, 22), (14, 18, 25), (14, 21, 23), (14, 23, 25), (15, 17, 24), (16, 17, 22), (16, 17, 24), (18, 19, 25)),
        'D': ((3, 5, 20), (8, 10, 15), (8, 13, 15), (8, 21, 23), (9, 10, 13)),
        'order': (25, 14, 19, 6, 18, 0, 3, 21, 23, 5, 8, 20, 7, 13, 10, 9, 15, 11, 22, 17, 12, 16, 24, 4, 2, 1),
        'C': 1085130435694684667054323259,
        'marks': ((0, 0, 608172782271690641420217467), (0, 3, 539428138481828727418745715)),
        'gcd': 34,
    },
    '7upper': {
        'j': 7,
        'x': 12,
        'y': 19,
        'F': ((0, 1, 5), (0, 1, 8), (0, 5, 11), (0, 7, 8), (0, 7, 11), (1, 2, 6), (1, 2, 8), (1, 5, 6), (2, 3, 6), (2, 3, 9), (2, 8, 9), (3, 4, 6), (3, 4, 10), (3, 9, 10), (4, 5, 6), (4, 5, 11), (4, 10, 11), (7, 8, 9), (7, 9, 10), (7, 10, 11)),
        'D': ((0, 1, 5),),
        'order': (2, 4, 3, 6, 9, 10, 1, 5, 11, 7, 0, 8),
        'C': 712909487363,
    },
    '9upper': {
        'j': 9,
        'x': 15,
        'y': 24,
        'F': ((0, 6, 8), (0, 6, 14), (0, 7, 8), (0, 7, 14), (1, 3, 4), (1, 3, 8), (1, 4, 6), (1, 6, 8), (2, 3, 8), (2, 3, 13), (2, 5, 7), (2, 5, 10), (2, 7, 8), (2, 10, 13), (3, 4, 13), (4, 6, 14), (4, 12, 13), (4, 12, 14), (5, 7, 11), (5, 9, 10), (5, 9, 11), (7, 11, 14), (9, 10, 12), (9, 11, 12), (10, 12, 13), (11, 12, 14)),
        'D': ((2, 7, 8), (4, 12, 14)),
        'order': (11, 10, 12, 5, 9, 7, 14, 2, 13, 4, 3, 8, 1, 6, 0),
        'C': 1203600429319903,
    },
}

def connected(vertices, edges):
    vertices = set(vertices)
    adj = {v: set() for v in vertices}
    for u,v in edges:
        adj[u].add(v); adj[v].add(u)
    seen = set(); todo = [next(iter(vertices))]
    while todo:
        v = todo.pop()
        if v not in seen:
            seen.add(v); todo.extend(adj[v]-seen)
    return seen == vertices


def check_block(b):
    x,y,j,F,D = (b[k] for k in ('x','y','j','F','D'))
    assert len(set(F)) == len(F) == 2*x-4
    assert all(len(set(f)) == 3 and all(0 <= v < x for v in f) for f in F)
    assert len(set(D)) == len(D) and set(D) <= set(F)
    edges = Counter(tuple(sorted(e)) for f in F for e in combinations(f,2))
    assert len(edges) == 3*x-6 and set(edges.values()) == {2}
    assert connected(range(x),edges)
    for v in range(x):
        link = [tuple(u for u in f if u != v) for f in F if v in f]
        deg = Counter(u for e in link for u in e)
        assert set(deg.values()) == {2} and connected(deg,link)
    # Connected closed simplicial surface, Euler characteristic 2: sphere.
    Q = sorted(set(F)-set(D))
    assert len(Q)==y and y-x==j
    deg = Counter(v for f in Q for v in f)
    assert set(deg)==set(range(x)) and all(3 <= a <= 5 for a in deg.values())
    assert set(b['order'])==set(range(x)) and len(b['order'])==x
    assert connected(range(x+y),[(v,x+i) for i,f in enumerate(Q) for v in f])
    return Q


def canonical(t):
    d={}; return tuple(d.setdefault(c,len(d)) for c in t)


def coefficient(Q,order,deletions=()):
    """Signed colour-equality transfer at z=0 after dividing out the initial z."""
    ff=[tuple(v for v in f if (i,v) not in deletions) for i,f in enumerate(Q)]
    assert all(ff)
    pos={v:i for i,v in enumerate(order)}
    last={v:max([pos[v]]+[pos[u] for f in ff if v in f for u in f]) for v in order}
    end=[[] for _ in order]
    for f in ff: end[max(pos[v] for v in f)].append(f)
    active=[]; dp={():1}
    for i,v in enumerate(order):
        av=active+[v]; ix={w:j for j,w in enumerate(av)}
        ends=[tuple(ix[w] for w in f) for f in end[i]]
        keep=[j for j,w in enumerate(av) if last[w]>i]
        nd=defaultdict(int)
        for s,weight in dp.items():
            if not weight: continue
            r=max(s,default=-1)+1
            for c in range(r+1):
                mult=1 if c<r or i==0 else -r
                if not mult: continue
                t=s+(c,)
                for f in ends: mult *= -len({t[j] for j in f})
                ns=canonical(tuple(t[j] for j in keep))
                nd[ns] += weight*mult
        active=[av[j] for j in keep]; dp=nd
    return dp.get((),0)


def partition_coefficient(Q,x):
    """Independent literal partition sum, feasible for x<=9."""
    from math import factorial
    count=0
    def rec(s,r):
        nonlocal count
        if len(s)==x:
            v=(-1)**(r-1)*factorial(r-1)
            for f in Q: v *= -len({s[i] for i in f})
            count += v; return
        for i in range(r+1):rec(s+[i],max(r,i+1))
    rec([0],1); return count


def prime(p):
    return p>=2 and (p==2 or p%2 and all(p%d for d in range(3,isqrt(p)+1,2)))


def verify():
    Qs={};checks=0
    for tag,b in BLOCKS.items():
        Q=check_block(b);Qs[tag]=Q
        c=coefficient(Q,b['order']); assert c == (-1)**(b['x']+b['y']-1)*b['C'],tag
        # Different variable order independently exercises state forgetting.
        assert coefficient(Q,tuple(reversed(b['order'])))==c,tag
        if b['x']<=9:assert partition_coefficient(Q,b['x'])==c
        checks+=1
    b=BLOCKS['8'];Q=Qs['8'];e=(0,0);f=b['mark2'];A,C=b['A'],b['C']
    assert abs(coefficient(Q,b['order'],(e,)))==A
    assert abs(coefficient(Q,b['order'],(f,)))==A
    assert abs(coefficient(Q,b['order'],(e,f)))==b['A2']
    assert b['Aprime']==b['A2']*(A+C)+A*A
    assert b['Cprime']==A*(A+2*C)
    P=103203587303
    assert prime(17) and prime(P) and A==17*P
    assert gcd(A,C)==gcd(b['Aprime'],A)==1
    assert b['Cprime']%A==0
    marks=0
    for tag in ('11','13','15','17'):
        b0=BLOCKS[tag];B=b0['C'];j=b0['j'];g=0
        for i,v,d in b0['marks']:
            assert abs(coefficient(Qs[tag],b0['order'],((i,v),)))==d
            g=gcd(g,8*A*B-j*(A+C)*d);marks+=1
        assert g==b0['gcd']
    b17=BLOCKS['17']; b15=BLOCKS['15'];D17=b17['marks'][0][2]; D15=b15['marks'][0][2]
    assert b17['C']%17==5
    assert P%16==7 and (16*b17['C']-17*D17)%P==35584697809
    assert D15%P==22267361163
    assert BLOCKS['3']['C']%9==6 and BLOCKS['5']['C']%5==2
    assert BLOCKS['7upper']['C']%49==24 and BLOCKS['9upper']['C']%81==79
    assert all(BLOCKS[t]['gcd']==g for t,g in [('11',2),('13',6),('15',2),('17',34)])
    print(f'PASS {checks} sphere/degree/incidence/transfer blocks, {marks} marked deletion coefficients, double deletion, gcds, prime and exceptional residues')

if __name__=='__main__':verify()
