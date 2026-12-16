#!/usr/bin/env python3
"""Independent Python exact-integer replay of the Ripà strong-transition census."""
from itertools import product
from math import gcd

GRID = tuple(product(range(4), repeat=3))

def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))

def cross(a, b):
    return (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0])

def dot(a, b):
    return sum(x*y for x, y in zip(a, b))

def inside(p):
    return all(0 <= x < 4 for x in p)

def index(p):
    return 16*p[0]+4*p[1]+p[2]

def build_states():
    states=[]
    for a in GRID:
        for b in GRID:
            if a == b:
                continue
            raw=sub(b,a)
            scale=gcd(gcd(abs(raw[0]),abs(raw[1])),abs(raw[2]))
            d=tuple(x//scale for x in raw)
            mask=0
            for t in range(scale+1):
                p=tuple(a[i]+t*d[i] for i in range(3))
                assert inside(p)
                mask |= 1 << index(p)
            before=inside(tuple(a[i]-d[i] for i in range(3)))
            after=inside(tuple(b[i]+d[i] for i in range(3)))
            states.append((a,b,d,mask,before,after))
    return states

def count_transitions(states):
    count=0
    for a in states:
        for b in states:
            if (a[3] & ~b[3]).bit_count() < 2 or (b[3] & ~a[3]).bit_count() < 2:
                continue
            normal=cross(a[2],b[2])
            if normal == (0,0,0):
                continue
            displacement=sub(b[0],a[1])
            if dot(displacement,normal) != 0:
                continue
            axis=next(i for i,x in enumerate(normal) if x)
            alpha=cross(displacement,b[2])[axis]
            beta=cross(a[2],displacement)[axis]
            denominator=normal[axis]
            if denominator < 0:
                alpha,beta,denominator=-alpha,-beta,-denominator
            if alpha < 0 or beta < 0:
                continue
            if a[5] and alpha >= denominator:
                continue
            if b[4] and beta >= denominator:
                continue
            count += 1
    return count

if __name__ == '__main__':
    states=build_states()
    assert len(states)==4032
    transitions=count_transitions(states)
    print(f'independent_python_states={len(states)} directed_transitions={transitions}')
    assert transitions==54624
    print('PASS: independent exact-integer transition census')
