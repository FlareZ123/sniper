#!/usr/bin/env python3
"""Exact rational checks for Agent17's greedy-phase scalar inequality.

The analytic Gram, convexity, calculus and game arguments are in the proof;
this script checks the finite coefficient/endpoint arithmetic, not a graph census.
"""
from fractions import Fraction as F


def require(ok, label):
    if not ok:
        raise ValueError(label)

def mat(v):
    return [sum((F(min(i, j), max(i, j)) + (i == j)) * x
                for j, x in enumerate(v, 1))
            for i in range(1, len(v) + 1)]


def check(v, d, a, b, q, label):
    m = len(v)
    require(min(v) >= 0 and sum(v) == 1, label + ': probability')
    require(sum(j*x for j, x in enumerate(v, 1)) == d, label + ': mean')
    av = mat(v)
    require(av == [a-b*j for j in range(1,m+1)], label + ': gradient')
    require(sum(x*y for x,y in zip(v,av))/2 == q, label + ': Q')
    gap = d/(m+1)-a+b*(m+1)
    slope = b-d/(m+1)**2
    require(gap >= 0 and slope >= 0, label + ': tail')
    return gap, slope


def two(d):
    return ([2-d,d-1],8-9*d/2,F(9,2)-3*d,(3*d*d-9*d+8)/2)


def three(d):
    return ([F(21,16)-23*d/48,F(3,8)-d/24,25*d/48-F(11,16)],
            F(135,32)-157*d/96,F(157,96)-239*d/288,
            (239*d*d-942*d+1215)/576)


def main():
    lo, mid, hi = F(1), F(33,25), F(669,413)
    # v and gradient are affine; the tail gap and slope are affine.
    # Q identities are quadratic, so three distinct evaluations suffice.
    for name, formula, left, right in [('two',two,lo,mid),('three',three,mid,hi)]:
        for d in (left,(left+right)/2,right):
            v,a,b,q = formula(d)
            check(v,d,a,b,q,name+': '+str(d))
    require(mid*two(mid)[3] == F(13893,15625), 'two endpoint')
    require(mid*two(mid)[3] > F(177,200), 'two comparison')
    require(mid < F(4,3), 'two derivative')
    # sqrt(1801) is strictly between 42 and 43; locate both stationary points.
    require(42**2 < 1801 < 43**2, 'sqrt bounds')
    require(F(314-42,239) < mid < F(314+42,239) < F(314+43,239) < hi,
            'three critical points')
    require(F(3,2)*three(F(3,2))[3] == F(453,512) < F(177,200), 'gamma upper')
    # Polynomial expansion at d=(314+sqrt(1801))/239, using Q(sqrt(1801)).
    def add(x,y): return (x[0]+y[0],x[1]+y[1])
    def mul(x,y): return (x[0]*y[0]+1801*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
    def scale(a,x): return (a*x[0],a*x[1])
    d=(F(314,239),F(1,239))
    p=scale(F(1,576),mul(d,add(add(scale(239,mul(d,d)),scale(-942,d)),(1215,0))))
    require(p == (F(14631301,16450848),-F(1801,16450848)), 'gamma identity')
    v,a,b,q=three(F(8,5))
    require(check(v,F(8,5),a,b,q,'fixed3') == (F(41,1440),F(299,1440)), 'fixed3 tail')
    vals=[d*(a-q-b*d) for d in (hi,F(9,5))]
    require(vals == [F(727862411,818731200),F(1421,1600)], 'fixed3 endpoints')
    require(min(vals)>F(177,200), 'fixed3 comparison')
    v=[F(73169,167120),F(22333,83560),F(5799,33424),F(2087,20890),F(1797,83560)]
    a,b,q=F(422851,334240),F(281967,1671200),F(1550321,3342400)
    require(check(v,F(2),a,b,q,'fixed5') == (F(403841,5013600),F(1702103,15040800)), 'fixed5 tail')
    vals=[d*(a-q-b*d) for d in (F(9,5),F(3))]
    require(vals == [F(74839851,83560000),F(2959161,3342400)], 'fixed5 endpoints')
    require(min(vals)>F(177,200), 'fixed5 comparison')
    term=F(1); total=term
    for k in range(1,8):
        term*=F(5,2*k); total+=term
    require(total>12,'exp(5/2)>12')
    print('PASS: exact rational certificates, critical-point location, gamma identity, log bound')


if __name__ == '__main__':
    main()
