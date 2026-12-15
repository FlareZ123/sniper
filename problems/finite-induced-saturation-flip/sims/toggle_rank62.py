#!/usr/bin/env python3
"""Exact support certificates and canonical finite-field rank diagnostics.

The theorem for arbitrary fields/entry magnitudes is proved analytically.
No external libraries. Deterministic fixed seed for the nonexhaustive tests.
"""
from itertools import combinations, product
from random import Random


def dot(x, s):
    return (x & s).bit_count() & 1


def triangles(t):
    return [tuple(s << (4 * j) for s in tri)
            for j in range(t) for tri in [(3, 13, 14), (7, 11, 12)]]


def cols(t):
    return [(s, b) for tri in triangles(t) for s in tri for b in (0, 1)]


def dual(basis):
    n = 1 << len(basis)
    inverse = {}
    for x in range(n):
        y = sum(dot(x, s) << i for i, s in enumerate(basis))
        inverse[y] = x
    assert len(inverse) == n
    return inverse, [inverse[1 << i] for i in range(len(basis))]


def two_basis_plan(t, forbidden):
    """Fixed stars, candidate cell, and extra masks, before selecting base x."""
    tris = triangles(t)
    bad_masks = {s for s, _ in forbidden}
    affected = [i for i, tri in enumerate(tris) if bad_masks.intersection(tri)]
    special = len(bad_masks) == 2 and len(affected) == 1
    basis1, basis2, spare = [], [], []
    for tri in tris:
        bad = bad_masks.intersection(tri)
        if len(bad) == 2:
            assert special
            a, b = [s for s, _ in forbidden]
            c, = set(tri) - bad
            basis1 += [a, c]
            basis2 += [b, c]
        else:
            use = [s for s in tri if s not in bad][:2]
            assert len(use) == 2
            basis1 += use
            basis2 += use
            if not bad:
                spare += [s for s in tri if s not in use]
    assert len(spare) >= 2
    a_extra, b_extra = spare[:2]
    inv1, w1 = dual(basis1)
    _, w2 = dual(basis2)
    if special:
        # v evaluates 1 on all common masks, 0 on the first forbidden mask.
        (a, alpha), (b, beta) = forbidden
        v = inv1[sum((s != a) << i for i, s in enumerate(basis1))]
        cell = [x for x in range(1 << (4 * t))
                if dot(x, a) == 1-alpha and dot(x ^ v, b) == 1-beta]
        assert len(cell) == 1 << (4*t-2)
    else:
        v = inv1[(1 << (4*t))-1]
        cell = list(range(1 << (4*t)))
    stencil = set([0] + w1 + [v] + [v ^ w for w in w2])
    assert len(stencil) <= 2*(4*t+1)
    return basis1, basis2, a_extra, b_extra, v, w1, w2, cell, stencil


def verify_star(x, masks, extra, directions):
    chosen = [(s, dot(x,s)) for s in masks] + [(extra, 1-dot(x,extra))]
    rows = [x] + [x ^ w for w in directions]
    # Base row has its final pivot; each neighbor has its own pivot,
    # and possibly the final one. This proves rank over EVERY field.
    for i, y in enumerate(rows):
        actual = [dot(y,s) ^ b for s,b in chosen]
        if i == 0:
            assert actual == [0]*len(masks) + [1]
        else:
            assert actual[:-1] == [int(j == i-1) for j in range(len(masks))]
    return set(chosen), set(rows)


def verify_pair(t, forbidden, plan, bad):
    basis1,basis2,a,b,v,w1,w2,cell,stencil = plan
    assert len(bad)*len(stencil) < len(cell)
    blocked = {y ^ s for y in bad for s in stencil}
    x = next(y for y in cell if y not in blocked)
    left, r1 = verify_star(x,basis1,a,w1)
    right, r2 = verify_star(x^v,basis2,b,w2)
    assert not left & right and not (left | right) & set(forbidden)
    assert not (r1 | r2) & set(bad)
    assert len(left) == len(right) == 4*t+1


def cell_plan(t, a, b, alpha, beta):
    basis = [a,b]
    for tri in triangles(t):
        if a in tri:
            assert b in tri
        else:
            basis += list(tri[:2])
    inv, w = dual(basis)
    cell = [inv[(alpha | (beta<<1) | (z<<2))] for z in range(1 << (4*t-2))]
    stencil = [0] + w[2:]
    return basis,cell,stencil,w[2:]


def verify_cell(t,a,b,alpha,beta,plan,bad):
    basis,cell,stencil,w=plan
    blocked={y^s for y in bad for s in stencil}
    assert len(bad)*len(stencil)<len(cell)
    x=next(y for y in cell if y not in blocked)
    rows=[x]+[x^s for s in w]
    assert not set(rows)&set(bad)
    # The extra pivot comes from the fixed nonzero complementary column.
    chosen=[(s,dot(x,s)) for s in basis[2:]]+[(a,1-alpha)]
    for i,y in enumerate(rows):
        assert dot(y,a)==alpha and dot(y,b)==beta
        out=[dot(y,s)^q for s,q in chosen]
        assert out[-1]==1
        assert out[:-1]==[int(i==j+1) for j in range(len(w))]


def rank(mat,p):
    a=[[x%p for x in row] for row in mat]
    n=len(a); m=len(a[0]); k=0
    for j in range(m):
        z=next((i for i in range(k,n) if a[i][j]),None)
        if z is None: continue
        a[z],a[k]=a[k],a[z]
        u=pow(a[k][j],-1,p)
        a[k]=[(x*u)%p for x in a[k]]
        for i in range(k+1,n):
            v=a[i][j]
            if v: a[i]=[(x-v*y)%p for x,y in zip(a[i],a[k])]
        k+=1
        if k==n: break
    return k


def canonical(t,p):
    cs=cols(t)
    pairs={}
    for j in range(t):
        for s,u,v in [(3,1,2),(7,0,7),(11,7,12),(12,0,12),(13,1,12),(14,2,12)]:
            pairs[s<<(4*j)]=(u<<(4*j),v<<(4*j))
    def val(x,s,b):
        if p==2: return dot(x,s)^b
        u,v=pairs[s]
        return ((-1)**dot(x,u)-(-1)**b*(-1)**dot(x,v))%p
    return [[val(x,s,b) for s,b in cs] for x in range(1<<(4*t))]


def check_canonical():
    count=0
    for p in (2,3,5,7,11,101):
        m=canonical(1,p); n=len(m); c=len(m[0]); r=5
        assert rank(m,p)==r
        for x,j in product(range(n),range(c)):
            old=m[x][j]; m[x][j]=int(old==0)
            assert rank(m,p)==r+1
            m[x][j]=old; count+=1
    return count


def main():
    rng=Random(620415)
    c=cols(2); n=1<<8; checks=0
    for pair in combinations(c,2):
        plan=two_basis_plan(2,pair)
        for bad in range(n):
            verify_pair(2,pair,plan,[bad]); checks+=1
    print('exhaustive t=2 forbidden-pair/single-corrupt-row certificates:',checks)
    checks=0; t=3; n=1<<(4*t); c=cols(t); e=(n-1)//(8*(4*t+1))
    for pair in combinations(c,2):
        verify_pair(t,pair,two_basis_plan(t,pair),rng.sample(range(n),e)); checks+=1
    print('t=3 maximal-budget forbidden-pair certificates:',checks,'bad rows:',e)
    checks=0
    for t in (1,2):
        for tri in triangles(t):
            for a,b in combinations(tri,2):
                for alpha,beta in product((0,1),repeat=2):
                    plan=cell_plan(t,a,b,alpha,beta)
                    for bad in range(1<<(4*t)):
                        verify_cell(t,a,b,alpha,beta,plan,[bad]); checks+=1
    print('exhaustive t=1,2 affine-cell star certificates:',checks)
    print('canonical cross-toggle field ranks:',check_canonical())
    print('PASS: support and rank diagnostics (not exhaustive over entry values)')

if __name__=='__main__': main()
