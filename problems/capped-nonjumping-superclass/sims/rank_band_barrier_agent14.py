#!/usr/bin/env python3
"""Finite diagnostics for the analytic rank-band obstruction; not a proof of its asymptotics."""
from random import Random
from itertools import product
from bisect import bisect_right

RNG = Random(14)

def local_grid(m):
    seen = set()
    count = 0
    for i, j, k, u in product(range(m), range(m), range(m), range(m)):
        l = 4*m*j + m + u - k*i
        assert -m*m <= l <= 4*m*m
        assert l + k*i - 4*m*j == m+u
        key = (i,k,l)
        assert key not in seen  # same global line, same x-strip, unique cell/intercept
        seen.add(key)
        count += 1
    return count

def heights(m, x, D, lines):
    # actual height numerator over 4*m*m*D
    return [k*m*x+l*D for k,l in lines]

def degree_formula(m, x, y, D):
    # exact ceiling for every slope, no clipping inside unit square
    return m*(4*m*m+1)-sum(-(-(4*m*m*y-k*m*x)//D) for k in range(m))

def check_geometry(m):
    d=1009; D=m*d
    pts=[]; used_x=set()
    for i,j in product(range(m), repeat=2):
        for _ in range(m):
            x=i*d+RNG.randrange(1,d)
            while x in used_x:
                x=i*d+RNG.randrange(1,d)
            used_x.add(x)
            y=j*d+RNG.randrange(1,d)
            pts.append((x,y))
    pts.sort()
    lines=list(product(range(m),range(-m*m,4*m*m+1)))
    q=len(lines)
    H=[heights(m,x,D,lines) for x,y in pts]
    bits=[[int(h>=4*m*m*y) for h in hs] for (x,y),hs in zip(pts,H)]
    # decreasing lex order, as in observed-band theorem
    histories=[tuple(B[u] for B in bits) for u in range(q)]
    pi=sorted(range(q),key=lambda u: histories[u],reverse=True)
    initial=pi[:]
    degree_checks=pair_checks=rank_checks=0
    for j,((x,y),hs,B) in enumerate(zip(pts,H,bits)):
        pi=sorted(pi,key=lambda u: B[u],reverse=True)
        rank={u:i+1 for i,u in enumerate(pi)}
        k=sum(B)
        assert k==degree_formula(m,x,y,D)
        assert all(B[u] for u in pi[:k]) and not any(B[u] for u in pi[k:])
        # scaled affine potential, multiplied by D*2 to avoid half-integers
        C=m*(4*m*m+1)
        # C - 4 m^3 (y/D - (m-1)/(8m) x/D)
        potential=2*D*C-8*m**3*y+m*m*(m-1)*x
        assert 0<=potential-2*D*k<2*D*m
        degree_checks+=1
        true=sorted(range(q),key=lambda u: hs[u],reverse=True)
        tr={u:i+1 for i,u in enumerate(true)}
        for u in RNG.sample(range(q),min(24,q)):
            h=hs[u]
            if 0<=h<=4*m*m*D:
                # potential for a line's height: 2D C - 2m*h + m²(m-1)x
                pot=2*D*C-2*m*h+m*m*(m-1)*x
                assert abs(2*D*tr[u]-pot)<=4*D*m
                rank_checks+=1
        for _ in range(64):
            u,v=RNG.sample(range(q),2)
            last=next((a for a in range(j,-1,-1) if bits[a][u]!=bits[a][v]),None)
            if last is None:
                assert (rank[u]<rank[v])==(initial.index(u)<initial.index(v))
            else:
                assert (rank[u]<rank[v])==bool(bits[last][u])
                # If a prior separating mark and current height have the same strict
                # orientation, affine nonrecrossing implies the correct stable order.
                a=RNG.randrange(j+1)
                if bits[a][u]>bits[a][v] and hs[u]>hs[v]:
                    assert rank[u]<rank[v]
                if bits[a][v]>bits[a][u] and hs[v]>hs[u]:
                    assert rank[v]<rank[u]
            pair_checks+=1
    return degree_checks,pair_checks,rank_checks

def runs(seq):
    return sum(b and (i==0 or not seq[i-1]) for i,b in enumerate(seq))

def run_checks():
    n=0
    for size in range(17):
        for bits in product((False,True),repeat=size):
            ends=sum(b and ((i==0 or not bits[i-1]) or
                             (i+1==size or not bits[i+1])) for i,b in enumerate(bits))
            assert ends<=2*runs(bits)
            # Arbitrary subsequence filtering cannot increase one-runs.
            mask=[RNG.randrange(2) for _ in bits]
            assert runs([b for b,a in zip(bits,mask) if a])<=runs(bits)
            n+=1
    return n

def endpoint_checks():
    n=0
    for _ in range(100000):
        q=RNG.randrange(2,500)
        bounds=[0]+sorted(RNG.sample(range(1,q),RNG.randrange(min(q,12))))+[q]
        r=RNG.randrange(1,q+1); B=RNG.randrange(1,50)
        ix=bisect_right(bounds,r-1); lo,hi=bounds[ix-1],bounds[ix]
        if r-lo<=B and r-B-1>=1:
            rr=RNG.randrange(1,r-B)
            assert not lo<rr<=hi
        if hi-r<=B and r+B+1<=q:
            rr=RNG.randrange(r+B+1,q+1)
            assert not lo<rr<=hi
        k=RNG.randrange(r,q+1)
        if k-r<=B:
            ix=bisect_right(bounds,k-1); a,h=bounds[ix-1],bounds[ix]
            if a+B<k<h: assert a<r<=h
        n+=1
    return n

if __name__=='__main__':
    print('local grid mappings',sum(local_grid(m) for m in range(2,25)))
    counts=[check_geometry(m) for m in range(2,8)]
    print('degree / pair / affine rank checks',*(sum(c[i] for c in counts) for i in range(3)))
    print('finite run histories',run_checks())
    print('endpoint/contact arithmetic',endpoint_checks())
    print('PASS (finite diagnostic only)')
