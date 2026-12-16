#!/usr/bin/env python3
"""Exact small insertion-tree diagnostics. Distinct signs imply distinct labeled tables."""
from bisect import bisect_right
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import factorial


def generic_gap(lo,hi,old):
    p=101
    d=max([1]+[x.denominator for x in old])*p
    while True:
        m=lo*d
        z=m.numerator//m.denominator+1
        if z%p==0:z+=1
        if F(z,d)<hi:return F(z,d)
        d*=p


def gaps(values,old,positive=False):
    vals=sorted(set(values));assert len(vals)==len(values)
    if positive:
        assert all(x>0 for x in vals)
        lo=F(0)
    else:lo=(vals[0]-1 if vals else F(-1))
    for hi in vals:
        yield generic_gap(lo,hi,old);lo=hi
    yield generic_gap(lo,lo+1,old)


def integral_histories(n,old=()):
    if len(old)==n:
        yield old;return
    k=len(old)
    crit=[x+y for x,y in combinations_with_replacement(old,2)]
    crit += [abs(x-y) for i,x in enumerate(old) for y in old[i+1:]]
    crit += [x/2 for x in old]+list(old)
    assert len(crit)==k*k+2*k
    for x in gaps(crit,old,True):
        yield from integral_histories(n,old+(x,))


def typed_histories(schedule,low=(),high=()):
    if not schedule:
        yield low,high;return
    g,h=len(low),len(high)
    if schedule[0]=='L':
        crit=list(low)+[y-x for y in high for x in low]+[y/2 for y in high]
        assert len(crit)+1==(g+1)*(h+1)
    else:
        crit=list(high)+[x+y for x,y in combinations_with_replacement(low,2)]
        assert len(crit)+1==g*(g+1)//2+h+1
    for x in gaps(crit,low+high):
        yield from typed_histories(schedule[1:],low+(x,) if schedule[0]=='L' else low,high+(x,) if schedule[0]=='H' else high)


def table(weights):
    a=sorted(weights)
    assert len(set(a))==len(a) and min(a)>0
    return tuple(bisect_right(a,x+y) for x,y in combinations_with_replacement(a,2))


def labeled(weights):
    a=sorted(weights)
    return tuple(a.index(x) for x in weights),table(weights)


def typed_table(low,high):
    bottom=min([2*min(low)]+list(high))-1
    H=(bottom,)+high
    B=10*(max(abs(x) for x in low+H)+1)
    A=tuple(B+x for x in low); HH=tuple(2*B+y for y in H); top=5*B/2
    weights=A+HH+(top,)
    a=sorted(weights)
    assert max(A)<min(HH) and min(HH)<=2*min(A) and max(HH)<top
    assert max(A)*2<top and min(A)+min(HH)>top
    for x in a:
        for y in a:
            for z in a:
                xy=a[bisect_right(a,x+y)-1]
                assert xy+z>=top
    return (tuple(sorted(low).index(x) for x in low),tuple(sorted(high).index(y) for y in high),table(weights))


if __name__=='__main__':
    for n in range(1,5):
        codes=set();ops=set()
        for a in integral_histories(n):
            c=labeled(a);assert c not in codes;codes.add(c);ops.add(c[1])
        assert len(codes)==factorial(n)**2 and len(ops)>=factorial(n)
        print('IS',n,'histories',len(codes),'distinct sorted',len(ops))
    for m in (1,2):
        codes=set();ops=set()
        for lo,hi in typed_histories('LLH'*m):
            c=typed_table(lo,hi);assert c not in codes;codes.add(c);ops.add(c[2])
        bound=2**m*factorial(m)**2*factorial(m+1)
        assert len(codes)==bound*factorial(2*m)*factorial(m)
        assert len(ops)>=bound
        print('FM',3*m+2,'histories',len(codes),'distinct sorted',len(ops),'lower',bound)
    print('PASS')
