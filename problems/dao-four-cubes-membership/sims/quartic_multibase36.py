#!/usr/bin/env python3
"""Exact scalar checks for ordinary multi-point weighted basepoints.
The inherited arbitrary-contact fine enumeration is a separate dependency.
"""
from itertools import product, combinations_with_replacement
from quartic_resolution36 import choose2


def main():
    minl = [16,17,16,12,13,10,8,7,3,1]+[0]*7
    lanes=[]
    for d,l,h in product(range(17), repeat=3):
        if h>=max(d,1) or l+2*d>25+h or (25+h-l-2*d)%3:
            continue
        if 16+2*((h+1)//2)>l+2*d:
            continue
        if 2*max(0,16-l-4*(h//2))>choose2(d-h):
            continue
        if d==0 and l!=16:
            continue
        assert minl[d]<=l
        lanes.append((d,l,h))
    assert len(lanes)==293
    feasible=[]
    for tr in combinations_with_replacement(lanes,3):
        if sum(x[0] for x in tr)<=16 and sum(x[1] for x in tr)<=24:
            assert sum(x[0] for x in tr)==16
            feasible.append(tr)
    assert len(feasible)==5 and min(sum(x[1] for x in tr) for tr in feasible)==22
    for a,b,c in product(range(17), repeat=3):
        if a+b+c<=15:
            assert minl[a]+minl[b]+minl[c]>24
    count=0
    for d,e,c,q in product(range(17),(1,3),range(1,26),range(17)):
        if e*((34-2*d)*c+4*q)>6 or (e==1 and q==0 and c%3):
            continue
        assert d==16 and (e,c,q) in [(3,1,0),(1,3,0),(1,1,1)]
        assert 25*c+6//e>=27*c
        count+=1
    assert count==3
    for t,q in product(range(33),range(17)):
        if 3*t+6*q<=96:
            assert 3*(9*t+45*q)-(3*t+75*q)-6*(t+q)==18*t+54*q
    assert 27*90+32*16+54>2976
    print('PASS: 293 transverse lanes, 5 feasible triples all excess 16, 3 simple-curve types, multi-point Euler and BMY credits')


if __name__=='__main__':
    main()
