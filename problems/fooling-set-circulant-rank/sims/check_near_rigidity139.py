#!/usr/bin/env python3
"""Exact rank/projector and opposite-product checks for non-CRT T+1 constructions.
No cyclotomic floating point, no search limit is used in each finite check.
The all-parameter near-budget classification is analytic in the manuscript.
"""
from itertools import product
from math import gcd


def selector(n, x):
    return int(0 < x <= (n-1)//2)


def selector_pair(m, q, u, y):
    # Lex orientation in the odd product; inverse has opposite first nonzero coordinate.
    return selector(m, u) if u else selector(q, y)


def additive(m, q, r, u, y, z, delta_r):
    if delta_r:
        return int(z == 0) - selector_pair(m, q, u, y)
    return int(u == 0 and y == 0) - selector(r, z)


def project(data, dims, axis, d, previous):
    """n_axis times exact conductor projector; d=1 means the mean."""
    n = dims[axis]
    stride = 1
    for s in dims[axis+1:]:
        stride *= s
    outer = len(data)//(n*stride)
    out = [0]*len(data)
    for block in range(outer):
        base = block*n*stride
        for offset in range(stride):
            v = [data[base+i*stride+offset] for i in range(n)]
            sums = [0]*d
            low = [0]*previous if previous else None
            for i, x in enumerate(v):
                sums[i%d] += x
                if previous:
                    low[i%previous] += x
            for i in range(n):
                out[base+i*stride+offset] = d*sums[i%d] - (previous*low[i%previous] if previous else 0)
    return out


def exact_mask(data, p, a, q, r):
    E = p**a
    dims = (E, q, r)
    active = set()
    rank = 0
    for i in range(a+1):
        xi = project(data, dims, 0, p**i, p**(i-1) if i else 0)
        for j in (0, 1):
            yj = project(xi, dims, 1, q if j else 1, 1 if j else 0)
            for k in (0, 1):
                zk = project(yj, dims, 2, r if k else 1, 1 if k else 0)
                if any(zk):
                    active.add((i,j,k))
                    rank += (1 if i == 0 else (p-1)*p**(i-1))*(q-1 if j else 1)*(r-1 if k else 1)
    return active, rank


def assert_literal(data, E, q, r, scale=1):
    assert data[0] == scale
    assert sum(data) == 0
    for x, y, z in product(range(E), range(q), range(r)):
        i = (x*q+y)*r+z
        j = ((-x%E)*q+(-y%q))*r+(-z%r)
        assert data[i]*data[j] == (scale*scale if i == 0 else 0), (x,y,z)


def type_a(a, q, r, delta_r, both=False, j=None):
    p = 3
    E = p**a
    M = E//3
    assert E < r == q+2
    if not both:
        data = [(1 if x%3 == 0 else 0 if x%3 == 1 else -1)*additive(M,q,r,x//3,y,z,delta_r)
                for x,y,z in product(range(E),range(q),range(r))]
        scale = 1
    else:
        # Nonzero opposing slices, delta_r orientation, exact integer scale.
        # lambda=(1-j)/(j+1), |j|>=3 odd, |j|<=M.
        assert delta_r and j is not None and 3 <= abs(j) <= M and j%2
        # t_y=H_U for y!=0; t at y=0 has (M-j)/2 ones.
        def t(u,y):
            return selector_pair(M,q,u,y) if y else int(u < (M-j)//2)
        # f1=(delta_z-t)/(lambda-1), f2 paired=lambda*(1-delta_z-t)/(lambda-1)
        # Scale 2j signed, then normalize f0 accordingly. lambda-1=-2j/(j+1).
        scale = 2*j
        data=[]
        for x,y,z in product(range(E),range(q),range(r)):
            u,s=divmod(x,3)
            if s==0:
                val=scale*additive(M,q,r,u,y,z,True)
            elif s==1:
                val=-(j+1)*(int(z==0)-t(u,y))
            else:
                val=(j-1)*(1-int(z==0)-t((-u-1)%M,-y%q))
            data.append(val)
    assert_literal(data,E,q,r,scale)
    # Stronger x mean condition at every y,z.
    assert all(sum(data[(x*q+y)*r+z] for x in range(E))==0 for y,z in product(range(q),range(r)))
    active,rank=exact_mask(data,p,a,q,r)
    expected={(i,k,0) for i in range(1,a+1) for k in (0,1)}|{(1,0,1)}
    T=E*q+r-1
    assert active==expected and rank==T+1, (a,q,r,delta_r,both,j,active^expected,rank,T)
    return len(data),rank


def type_b(p,a,r,delta_r):
    E=p**a
    q=3
    assert abs(E-r)==2 and p!=3 and r!=3
    data=[(1 if y==0 else 0 if y==1 else -1)*
          ((int(z==0)-selector(E,x)) if delta_r else (int(x==0)-selector(r,z)))
          for x,y,z in product(range(E),range(q),range(r))]
    assert_literal(data,E,q,r)
    active,rank=exact_mask(data,p,a,q,r)
    expected={(i,1,0) for i in range(a+1)}|{(0,1,1)}
    T=min(E+q*r-1,E*q+r-1)
    assert active==expected and rank==T+1, (p,a,r,delta_r,active^expected,rank,T)
    return len(data),rank


def main():
    results=[]
    for a,q,r in [(2,11,13),(2,17,19),(3,29,31)]:
        for orientation in (False,True):
            results.append(type_a(a,q,r,orientation))
        for j in (-3,3):
            results.append(type_a(a,q,r,True,True,j))
        if a==3:
            for j in (-9,-5,5,9):
                results.append(type_a(a,q,r,True,True,j))
    for p,a,r in [(5,2,23),(7,2,47),(5,3,127),(13,2,167)]:
        for orientation in (False,True):
            results.append(type_b(p,a,r,orientation))
    print('PASS',len(results),'literal witnesses,',sum(n for n,_ in results),'opposite pairs and exact projector masks/ranks')
    print('orders/ranks:', sorted(set(results)))

if __name__=='__main__':
    main()
