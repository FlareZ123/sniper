#!/usr/bin/env python3
"""Independent finite checks; the general theorem is the accompanying proof."""
from itertools import product
import random


def add(a,b):
    return {x+y for x in a for y in b}


def neg(a):
    return {-x for x in a}


def check_core(a, steps):
    e=a-neg(a)
    u=add(a,a)-add(a,neg(a))
    assert u <= add(e,e)
    for t in steps:
        d=add(a,{0,t})-add(neg(a),{0,t})
        b={x for x in d if x in a and x-t in a}
        singles=d-b
        T={x if x in a else x-t for x in singles}
        assert T <= e
        assert b <= e and {x-t for x in b} <= e
        cover=add(T,e)|{x+y-t for x in b for y in b}
        assert u <= cover|neg(cover), (a,t,u,cover)
        bound=2*len(singles)*len(e)+len(b)*(len(b)+1)
        assert len(u)<=bound<=2*len(d)*len(e)
    return len(steps)


def check_fibers(a, ps):
    # Balanced-base transverse digits in [-2,2] are injective.
    # Horizontal coordinates have absolute value < 32 in this test.
    x=set(a)
    z=set()
    penalties=[]
    for i,p in enumerate(ps):
        h=128*5**i
        x |= {v+h for v in p}|{-v-h for v in p}
        z |= add(p,neg(p))
        penalties.append(len(add(a,p)^add(neg(a),p)))
    dc=len(add(a,a)|z)-len(add(a,neg(a))|z)
    delta=len(add(x,x))-len(add(x,neg(x)))
    assert delta==dc-sum(penalties)
    if delta>0:
        e=len(a-neg(a))
        assert len(x)>=5*len(ps)+1
        r1=sum(len(p)==1 for p in ps)
        r2=sum(len(p)==2 for p in ps)
        assert e>r2+3*r1
    return delta>0


def main():
    line=list(range(-6,7)); count=0
    for mask in range(1,1<<len(line)):
        a={x for i,x in enumerate(line) if mask>>i&1}
        count+=check_core(a,range(1,14))
    grid=[x+64*y for x,y in product(range(-1,2),repeat=2)]
    for mask in range(1,1<<len(grid)):
        a={x for i,x in enumerate(grid) if mask>>i&1}
        count+=check_core(a,[1,64,65,63,2,128])
    rng=random.Random(106); hits=0
    for _ in range(2000):
        a=set(rng.sample(range(-12,13),rng.randint(1,20)))
        ps=[set(rng.sample(range(-8,9),rng.randint(1,5))) for _ in range(rng.randint(0,4))]
        hits+=check_fibers(a,ps)
    # A120 singleton-asymmetry example with 3-point fibers; actual MSTD.
    hits+=check_fibers({0,3,4,-4,5,-5,7,-7},[{0,4,8},{0,4,8}])
    assert hits>0
    print(f'PASS: {count} core/step checks; 2001 mixed-fiber checks ({hits} MSTD)')

if __name__=='__main__':
    main()
