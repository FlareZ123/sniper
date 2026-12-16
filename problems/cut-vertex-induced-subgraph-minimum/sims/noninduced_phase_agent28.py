#!/usr/bin/env python3
"""Exact lower-envelope check for the non-induced connected-subgraph split objective.
No external dependencies. The finite range r<=37 is an exhaustive proof certificate;
checks beyond r=37 are diagnostics for the accompanying analytic theorem.
"""
from fractions import Fraction as Q


def A(a):
    return 2**a if a <= 4 else (a*a+3*a+4)//2


def D(a):
    return a if a <= 4 else a*(a+1)//2


def line(r, a):
    b = r-a
    s = A(a)+A(b)
    return s, A(a)*A(b)+D(a)+D(b)-s


def at(r, a, c):
    s,i = line(r,a)
    return s*c+i


def envelope(r):
    # Independently construct exact lower hull of lines sorted by decreasing slope.
    raw = sorted(((-s, i, a) for a in range(1,r//2+1)
                  for s,i in [line(r,a)]))
    h=[]
    for negs,i,a in raw:
        s=-negs
        if h and s == h[-1][1]:
            assert i > h[-1][2], (r,a,'duplicate line')
            continue
        while h:
            t=Q(i-h[-1][2],h[-1][1]-s)
            if len(h)==1 or t>=h[-1][3]:
                break
            h.pop()
        h.append((a,s,i,t if h else None))
    return [(a,t) for a,s,i,t in h]


# Small exact hull; transitions are real c, then restrict c to positive integers.
SMALL={
    2: [(1,None)], 3: [(1,None)],
    4: [(1,None),(2,Q(1))], 5: [(1,None),(2,Q(1))],
    6: [(1,None),(3,Q(9,4))],
    7: [(1,None),(2,Q(6)),(3,Q(16))],
    8: [(1,None),(2,Q(7)),(3,Q(58,3))],
    9: [(1,None),(2,Q(8)),(3,Q(41,2))],
}
FIRST=[
(5,188,1),(5,90,1),(6,131,2),(6,179,3),(7,737,13),(7,966,17),
(8,634,11),(8,536,9),(9,680,11),(9,840,13),(10,3113,46),
(10,3765,53),(9,1416,19),(8,78,1),(8,2526,31),(8,5696,67),
(7,5399,61),(7,5976,65),(7,2194,23),(7,7217,73),(7,7881,77),
(7,2858,27),(7,9296,85),(7,10047,89),(7,3609,31),(7,11636,97),
(7,12474,101),(7,4447,35),
]


def tau(r,a):
    return Q((a+2)*r-a*(a+1),2)


def predicted(r):
    if r<10: return SMALL[r]
    if r<38:
        a0,num,den=FIRST[r-10]; t=Q(num,den)
    else:
        a0=6;t=Q(7*r-9,2)+Q(56,r-10)
    return [(1,None),(2,Q(r-1)),(3,Q(2*r)+Q(10,r-5)),(a0,t)]+[
        (a+1,tau(r,a)) for a in range(a0,r//2)]


def certificate(r):
    h=predicted(r)
    assert h==envelope(r), (r,h,envelope(r))
    # Direct comparison at every breakpoint: exactly two incident lines tie,
    # every other feasible line is strictly higher. Linear interpolation and
    # end-slope comparison certify the entire real lower envelope.
    if r<=37:
        for (a0,_),(a1,t) in zip(h,h[1:]):
            e=at(r,a0,t)
            assert at(r,a1,t)==e
            assert all(at(r,a,t)>e for a in range(1,r//2+1)
                       if a not in (a0,a1)), (r,t,a0,a1)
        first,last=h[0][0],h[-1][0]
        slopes=[line(r,a)[0] for a in range(1,r//2+1)]
        assert line(r,first)[0]==max(slopes)
        assert line(r,last)[0]==min(slopes)


if __name__=='__main__':
    for r in range(2,1025): certificate(r)
    # Director's first-order calculation; independent exact scalar replay.
    for r in range(10,70):
        assert min(at(r,a,70-r) for a in range(5,r//2+1)) > min(at(r,a,70-r) for a in range(1,5))
    assert min((at(14,a,57),a) for a in range(1,8))==(5569,7)
    # All mixed/double integer ties for r>=38, checked over a wide range.
    assert [r for r in range(38,100001) if (Q(7*r-9,2)+Q(56,r-10)).denominator==1]==[122]
    print('PASS: all real-envelope certificates r=2..37; exact hull diagnostics r=38..1024; first order and integer tie checks')
