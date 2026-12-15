#!/usr/bin/env python3
"""Independent exact regression for four-digit MSTD construction/obstruction."""
from itertools import product
from math import isqrt


def maskset(b, m):
    left, right, misses = {0}, {0}, set()
    for z in range(m):
        d0, d1, d2, d3 = [(z // b**i) % b for i in range(4)]
        if (d2 == d3 == 0) or (d0 == d1 == 0):
            left.add(z)
        if (d1 == d2 == 0) or (d0 == d3 == 0):
            right.add(z)
        if all((d0,d1,d2,d3)):
            misses.add(z)
    return left, right, misses


def sumset(a,b):
    return {x+y for x in a for y in b}


def bitset(a):
    return sum(1 << x for x in a)


def bit_convolution(a,b):
    bits = bitset(b)
    out = 0
    for x in a:
        out |= bits << x
    return out


def verify_cut(b,m):
    l,r,p = maskset(b,m)
    assert sumset(l,l).intersection(range(m)) == set(range(m))
    assert sumset(r,r).intersection(range(m)) == set(range(m))
    assert set(range(m))-sumset(l,r) == p
    h = 2*m-len(l)-len(r)
    assert 0 <= h-2*len(p) <= 8*b*(b-1)**2
    return h,len(p)


def construction(h):
    b=2
    while 2*(b*b-1)**2 < h:
        b+=1
    # Binary search last feasible cutoff, using literal digit membership.
    lo,hi=1,b**4
    while lo<hi:
        m=(lo+hi+1)//2
        l,r,_=maskset(b,m)
        if 2*m-len(l)-len(r)<=h:
            lo=m
        else:
            hi=m-1
    m=lo
    l,r,p=maskset(b,m)
    base_h=2*m-len(l)-len(r)
    pad=h-base_h
    assert pad in (0,1) and m<h
    return b,m,l,r,p,pad


def verify_literal(h):
    b,m,l,r,p,pad=construction(h)
    n=4*h
    holes=(set(range(m))-l)|({2*m} if pad else set())
    holes|={n-1-z for z in set(range(m))-r}
    a=set(range(n))-holes
    assert len(holes)==h and 0 in a and n-1 in a
    assert bit_convolution(a,a)==(1<<(2*n-1))-1
    reflected={n-1-z for z in a}
    diff=bit_convolution(a,reflected)
    assert diff.bit_count()==2*n-1-2*len(p)
    assert h-2*len(p)<=8*b*(b-1)**2+1
    return b,m,len(p),pad


def verify_obstruction(n,h,holes):
    a=set(range(n))-set(holes)
    span=min(a),max(a)
    a={z-span[0] for z in a}
    length=span[1]-span[0]+1
    assert length>=4*(length-len(a))
    diff={x-y for x in a for y in a}
    sums=sumset(a,a)
    p={length-1-d for d in range(1,length) if d not in diff}
    c=len(p)
    delta=h-(len(sums)-len(diff))
    if not p:
        assert delta>=h
        return
    z=max(p); g=z+1-c
    l=a.intersection(range(z+1)); r={length-1-x for x in a}.intersection(range(z+1))
    assert set(range(z+1))-sumset(l,r)==p
    common=len(l&r)
    u=h-2*c; s=2*length-1-len(sums)
    assert delta==u+s and 0<=u and 0<=s and g<=common+u
    k=z//2
    x=(l-r).intersection(range(k+1)); y=(r-l).intersection(range(k+1))
    aa=max(0,(c-g+1)//2-s)
    assert len(sumset(x,x))>=aa and len(sumset(y,y))>=aa
    assert len(sumset(x,y))<=g
    assert g**4>=aa**3
    if h>=20: assert (20**3)*(delta+common)**4>=h**3


def main():
    cuts=0
    for b in range(2,9):
        full=verify_cut(b,b**4)
        assert full==(2*(b*b-1)**2,(b-1)**4)
        # Full cut plus every cutoff for b <= 4, sampled cuts otherwise.
        for m in (range(1,b**4+1) if b<=4 else range(1,b**4+1,max(1,b**4//47))):
            verify_cut(b,m); cuts+=1
    literal=0
    for h in list(range(128,260))+[450,451,452,799,800,801,1151,1152,1153,1600,2400]:
        verify_literal(h); literal+=1
    # Independent exhaustive tiny dense literal sets, including missing endpoints.
    from itertools import combinations
    cases=0
    for h in range(1,5):
        n=4*h
        for holes in combinations(range(n),h):
            verify_obstruction(n,h,holes); cases+=1
    # Larger random sets and structured four-digit constructions.
    import random
    rng=random.Random(6021)
    for h in [20,32,64,128]:
        for _ in range(15):
            verify_obstruction(4*h,h,rng.sample(range(4*h),h)); cases+=1
    for h in [128,129,130,200,256,450,451]:
        _,m,l,r,p,pad=construction(h); n=4*h
        holes=(set(range(m))-l)|({2*m} if pad else set())|{n-1-z for z in set(range(m))-r}
        verify_obstruction(n,h,holes); cases+=1
    print(f'PASS: {cuts} cutoff cases; 7 full digit boxes; {literal} literal constructions; {cases} independent obstruction checks')
    for h in (128,450,1152,2400):
        b,m,c,pad=verify_literal(h)
        print(f'h={h}, base={b}, cutoff={m}, E={2*c}, deficit={h-2*c}, pad={pad}')

if __name__=='__main__': main()
