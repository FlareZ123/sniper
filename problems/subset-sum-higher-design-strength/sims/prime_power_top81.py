#!/usr/bin/env python3
"""Finite residual for primitive-direction odd cyclic prime-power two-deletion proof.
The manuscript proves all larger parameters. U_b counts unit-t triangles.
"""
from random import Random

def count_interval(lo, hi, p, parity):
    lo = max(lo, 1)
    if lo > hi:
        return 0
    if parity is None:
        return hi-lo+1-hi//p+(lo-1)//p
    def prefix(v):
        return (v+parity)//2-(v//p+parity)//2
    return prefix(hi)-prefix(lo-1)

def ceil_div(a, b):
    return -((-a)//b)

def integer_triangle(p, k, X, y):
    if y < 0:
        return integer_triangle(p, k, -X, -y)
    if y == 0:
        return count_interval(1, k-abs(X), p, (k-X)%2)
    assert y >= 2
    if y%2 and (k-X)%2:
        return 0
    parity = None if y%2 else (k-X)%2
    return count_interval(ceil_div(X-k,y-1), min(k,(X+k)//(y+1)), p, parity)

def U(p, b, k, x, y):
    if y < 0:
        return U(p, b, k, -x, -y)
    return sum(integer_triangle(p,k,x+z*b,y)
               for z in range(ceil_div(-k-x,b),(max(1,y)*k-x)//b+1))

def literal_U(p, b, k, x, y):
    total = 0
    inv2 = (b+1)//2
    for t in range(1,k+1):
        if t%p:
            j = ((t*y+k-t-x)*inv2)%b
            if j <= k-t:
                total += 1+(k-t-j)//b
    return total

def main():
    rng = Random(81)
    tests = 0
    orders = [(3,27),(3,81),(3,243),(3,729),(5,125),(5,625),(7,343)]
    for p,n in orders:
        h=n//p
        for _ in range(1000):
            b=rng.choice((n,h)); k=rng.randrange(2,(n-3)//2+1)
            x=rng.randrange(-n,n); y=rng.choice((0,2,-2,3))
            assert U(p,b,k,x,y)==literal_U(p,b,k,x,y)
            tests+=1
        pairs=0; stage=[0]*4
        for k in range(max(p,(h+1)//2),(n-3)//2+1):
            for x in range(k):
                pairs+=1
                for i,y in enumerate((0,2,-2,3)):
                    assert y%h not in (1,h-1)
                    u,v=U(p,h,k,x,y),p*U(p,n,k,x,y)
                    if u!=v:
                        break
                    assert u==literal_U(p,h,k,x,y)
                    assert v==p*literal_U(p,n,k,x,y)
                    stage[i]+=1
                else:
                    raise AssertionError((p,n,k,x))
        print(f'p={p} n={n}: {pairs} candidate pairs; survivors {stage}',flush=True)
    print(f'PASS {tests} independent direct-formula checks; all seven residual orders excluded')

if __name__ == '__main__':
    main()
