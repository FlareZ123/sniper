#!/usr/bin/env python3
"""Exact replay of the 32-hole theorem; standard library only."""
from collections import defaultdict, Counter
from itertools import product
from math import gcd

K, H = 8, 32
CAP = 2**K + H - 1
# (four low weights, positive high offsets): integer tight face coefficients.
FACES = {
 ((1,4,6,8),(5,5)):(1,0,0,0,-1,-3),
 ((2,5,8,12),(5,)):(2,1,0,0,-3),
 ((1,4,6,8),(7,7)):(1,0,0,0,-1,-3),
 ((1,6,8,12),(7,)):(1,0,0,0,-1),
 ((2,7,8,12),(7,)):(2,1,0,0,-3),
 ((1,4,6,8),(9,9)):(1,0,0,0,-1,-3),
 ((2,5,8,12),(5,5)):(2,1,0,0,-3,-7),
 ((1,4,6,8),(5,5,10)):(1,0,0,0,-1,-3,-6),
 ((3,4,8,10),(7,7)):(1,0,0,0,-1,-3),
 ((1,8,10,12),(9,)):(1,0,0,0,-1),
 ((2,8,9,12),(9,)):(2,0,1,0,-3),
 ((1,2,8,12),(9,9)):(1,2,0,0,-3,-7),
 ((1,4,6,8),(11,11)):(1,0,0,0,-1,-3),
 ((1,4,8,10),(9,9)):(1,0,0,0,-1,-3),
 ((1,6,8,12),(7,7)):(1,0,0,0,-1,-3),
 ((1,8,10,12),(11,)):(1,0,0,0,-1),
 ((2,5,8,12),(5,10)):(2,1,0,0,-3,-6),
 ((2,7,8,12),(7,7)):(2,1,0,0,-3,-7),
 ((2,8,11,12),(11,)):(2,0,1,0,-3),
 ((1,2,8,12),(11,11)):(1,2,0,0,-1,-5),
 ((1,4,6,8),(4,9,13)):(1,0,0,0,0,-1,-3),
 ((1,4,6,8),(13,13)):(1,0,0,0,-1,-3),
 ((1,4,8,10),(9,13)):(1,0,0,0,-1,-3),
 ((1,4,8,10),(11,11)):(1,0,0,0,-1,-3),
 ((1,6,8,12),(6,13)):(1,0,0,0,0,-1),
 ((1,4,6,8),(5,9,14)):(1,0,0,0,-1,-3,-6),
 ((1,4,6,8),(7,7,14)):(1,0,0,0,-1,-3,-6),
 ((1,6,8,12),(7,13)):(1,0,0,0,-1,-3),
 ((2,5,8,12),(5,5,10)):(2,1,0,0,-3,-7,-14),
 ((3,4,8,10),(11,11)):(1,0,0,0,-1,-3),
}
TRIPLE = ((2,3,8,12),(11,11))
EXOTIC = (1,2,4,16,25,33,66,132)


def masks(w):
    B, U = 1, 1
    mask = (1 << (H+1))-1
    for a in w:
        if a <= H:
            B = (B | B << a | B << (2*a)) & mask
            for j in range(a,H+1):
                if U >> (j-a) & 1:
                    U |= 1 << j
    return B,U


def bases():
    nodes = [0]*(K+1)
    def dfs(w,s,A):
        i = len(w)
        nodes[i]+=1
        if i==K:
            yield w,s+1-2**K
            return
        r=K-i
        hi=(CAP-s-r*(r-1)//2)//r
        for a in range((w[-1]+1) if w else 1,hi+1):
            shifted=A<<a
            if not A&shifted:
                yield from dfs(w+(a,),s+a,A|shifted)
    yield from dfs((),0,1)
    print('base nodes',nodes)
    assert nodes[-1]==4541


def patterns():
    result=set(); mask_pairs=set(); transitions=set()
    for w,h in bases():
        assert 0<=h<=H
        B,U=masks(w);mask_pairs.add((B,U))
        o=min(2,sum(a%2 for a in w))
        def go(h,o,pre,gap,post):
            # A symbolic block of any positive number of zero increments.
            if not gap and (h==0 or not(B>>(h-1)&1)):
                go(h,o,pre,True,())
            for d in range(1,H-h+1):
                t=h-d-1
                if t>=0 and B>>t&1:
                    continue
                o2=min(2,o+d%2)
                p2=pre+(d,) if not gap else pre
                s2=post+(d,) if gap else ()
                if t>=0 and U>>t&1 and o2!=1:
                    result.add((w,p2,gap,s2,h+d))
                    transitions.add((B,U,h,o,d,t))
                go(h+d,o2,p2,gap,s2)
        go(h,o,(),False,())
    print('mask pairs',len(mask_pairs),'terminal states',len(transitions),'raw patterns',len(result))
    assert len(mask_pairs)==221 and len(transitions)==30 and len(result)==92
    normalized=set(); exotic=set()
    for w,pre,gap,post,h in result:
        if w==EXOTIC:
            assert (pre,gap,post,h)==((8,),False,(),32)
            exotic.add(w+(264,))
            continue
        d0=tuple(w[i]-(1<<i) for i in range(4,8))
        nz=tuple(x for x in d0 if x)
        assert all(x>0 for x in nz)
        assert d0==(0,)*(4-len(nz))+nz
        assert not gap or (not nz and not pre)
        key=(w[:4],nz+pre+post)
        assert h==sum(key[0])-15+sum(key[1])
        normalized.add(key)
    assert exotic=={EXOTIC+(264,)}
    assert normalized==set(FACES)|{TRIPLE}
    print('normalized families',len(normalized),'exotic',len(exotic))


def face_check(core,ds,c):
    r=len(ds); h=sum(core)-15+sum(ds)
    assert len(c)==4+r and any(c) and min(c[:4])>=0
    assert h<=H and 2**(9-r)>=64
    buckets=defaultdict(list)
    for u in product(*(range(16//gcd(a,16)) for a in core)):
        s=sum(a*x for a,x in zip(core,u))
        buckets[s%16].append((u,s))
    total=0
    for b in product(*(range(2**(r-j)+1) for j in range(r))):
        q=sum(2**j*x for j,x in enumerate(b))
        if q>2**r:continue
        R=h-1-sum(a*x for a,x in zip(ds,b))
        for u,s in buckets[R%16]:
            if q==2**r and s>R:continue
            assert sum(a*(x-1) for a,x in zip(c,u+b))>=0,(core,ds,c,u,b)
            total+=1
    return total


def short_representations():
    # Affine in T, with middle weights (16,32,...,T/2).
    # Row 1: middle digits all 0; row 2: 0 at 16, 1 elsewhere;
    # row 3: 3 at 16, 2 elsewhere. Their average is the center.
    rows=((3,1,0,0,0,2),(0,2,0,2,3,0),(0,0,3,1,0,1))
    assert tuple(map(sum,zip(*rows)))==(3,)*6
    # Each row's affine mass: (T coefficient, constant).
    pairs=((0,2),(0,3),(0,8),(0,12),(1,11),(2,11))
    mid=((0,0),(1,-32),(2,-16))
    for row,(a,b) in zip(rows,mid):
        assert (a+sum(x*p[0] for x,p in zip(row,pairs)),b+sum(x*p[1] for x,p in zip(row,pairs)))==(4,31)
    assert (0+0+3,0+1+2)==(3,3)
    # Five-point representation on the exotic proper subpartition.
    w=EXOTIC[:6]
    ys=((0,1,1,0,3,0),(0,0,0,3,0,1),(1,3,0,1,1,1),(3,0,1,1,1,1),(1,1,3,0,0,2))
    assert len(set(ys))==5 and all(y!=(1,)*6 for y in ys)
    assert all(sum(a*x for a,x in zip(w,y))==sum(w) for y in ys)
    assert tuple(map(sum,zip(*ys)))==(5,)*6
    print('two explicit short representations PASS')


if __name__=='__main__':
    patterns()
    n=sum(face_check(*key,c) for key,c in FACES.items())
    print('face certificates',len(FACES),'exact residue points',n)
    short_representations()
    print('32-hole theorem PASS')
