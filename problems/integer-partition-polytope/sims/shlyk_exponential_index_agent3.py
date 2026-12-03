#!/usr/bin/env python3
"""Exact small-k diagnostics for the compressed congruence/aggregation theorem."""
from collections import defaultdict
from itertools import product
from math import comb
from random import Random


def comps(n, d):
    if d == 1:
        yield (n,)
    else:
        for a in range(n + 1):
            for tail in comps(n - a, d - 1):
                yield (a,) + tail


def allowed_a(a):
    k = len(a)
    return a == (1,) * k or max(a) == k


def random_row(k, rng):
    perm = list(range(k)); rng.shuffle(perm)
    row = [1] * k
    for i, j in zip(perm[::2], perm[1::2]):
        e = rng.choice((-1, 0, 1)); row[i] += e; row[j] -= e
    return tuple(row)


def star_rows(k):
    return [tuple(0 if j == 0 else 2 if j == i else 1 for j in range(k))
            for i in range(1, k)]


def sparse_rows(k, rng):
    if k == 2:
        return star_rows(k)
    bad = [a for a in comps(k, k) if not allowed_a(a)]
    rows = []
    while bad:
        best = bad; chosen = None
        for _ in range(12):
            row = random_row(k, rng)
            rest = [a for a in bad if sum(u*v for u,v in zip(row,a)) % k == 0]
            if len(rest) < len(best): best, chosen = rest, row
        if chosen is None:
            # Star rows guarantee a strict improvement for at least one row.
            for row in star_rows(k):
                rest = [a for a in bad if sum(u*v for u,v in zip(row,a)) % k == 0]
                if len(rest) < len(best): best, chosen = rest, row
        assert chosen is not None
        rows.append(chosen); bad = best
    return rows


def aggregate(k, U, rng):
    r = len(U); d = k + r
    assert all(sum(row)==k and all(0<=a<=2 for a in row) for row in U)
    R = [(1,)*k + (0,)*r] + [tuple(row) + tuple(-k if j==i else 0 for j in range(r)) for i,row in enumerate(U)]
    p = tuple(k+r-sum(row[j] for row in U) for j in range(k)) + (k,)*r
    assert min(p)>0
    assert p==tuple((k+r)*R[0][j]-sum(row[j] for row in R[1:]) for j in range(d))
    assert len(set(zip(*R)))==d
    Q = d*(2*max(p)+1)//(2*min(p)-1)
    M = 2*(comb(Q+d,d)+d*d+1)
    # Larger base than needed in proof, making p.y=p.x separately recoverable.
    B = 4*k*M*(Q+d+1)
    for _ in range(100):
        lam = [rng.randrange(1,M+1) for row in R]
        c = tuple(sum(l*t for l,t in zip(lam,col)) for col in zip(*R))
        w = tuple(B*pi+ci for pi,ci in zip(p,c)); n=sum(w)
        if len(set(w))!=d or min(w)<=0: continue
        assert n//min(w)<=Q
        assert B>2*k*M*(Q+d)
        return p,c,w,n,Q
    raise AssertionError('distinct weights not found')


def half_assign(p, c, P):
    def go(i, rem, z, t, a):
        if i==len(p):yield (z,t,tuple(a));return
        for v in range(rem//p[i]+1):
            yield from go(i+1,rem-v*p[i],z+v*p[i],t+v*c[i],a+[v])
    yield from go(0,P,0,0,[])


def exact_fiber(p,c):
    P=sum(p); C=sum(c); h=len(p)//2
    left=defaultdict(list)
    for z,t,a in half_assign(p[:h],c[:h],P):left[z,t].append(a)
    sol=[]
    for z,t,b in half_assign(p[h:],c[h:],P):
        for a in left.get((P-z,C-t),[]):sol.append(a+b)
    return set(sol)


def matching_rows(k):
    # Uniform matching and independent uniform signs; multiplicities matter.
    K=k+(k%2)
    def match(rest):
        if not rest:yield ();return
        i=rest[0]
        for j in rest[1:]:
            for tail in match(tuple(x for x in rest[1:] if x!=j)):
                yield ((i,j),)+tail
    for pairs in match(tuple(range(K))):
        pairs=[(i,j) for i,j in pairs if i<k and j<k]
        for es in product((-1,0,1),repeat=len(pairs)):
            row=[1]*k
            for (i,j),e in zip(pairs,es):row[i]+=e;row[j]-=e
            yield tuple(row)


def main():
    rng=Random(93); row_checks=fibers=anti_checks=0
    for k in range(2,11):
        U=sparse_rows(k,rng)
        allowed={a for a in comps(k,k) if all(sum(u*v for u,v in zip(row,a))%k==0 for row in U)}
        expected={(1,)*k}|{tuple(k if i==j else 0 for i in range(k)) for j in range(k)}
        assert allowed==expected
        row_checks+=comb(2*k-1,k-1)
        if k<=7:
            for matrix in (U,star_rows(k)):
                for _ in range(10):
                    p,c,w,n,Q=aggregate(k,matrix,rng)
                    sol=exact_fiber(p,c)
                    target={(1,)*len(w)}|{tuple(k if i==j else 0 for i in range(k))+tuple(row[j] for row in matrix) for j in range(k)}
                    if sol==target:break
                assert sol==target
                assert all(sum(a*b for a,b in zip(w,y))==n for y in sol)
                assert all(sum(y[i] for y in sol if y!=(1,)*len(w))==k for i in range(len(w)))
                fibers+=1
            print('k',k,'greedy rows',len(U),'star total',n,'fiber',len(sol),flush=True)
        else:print('k',k,'greedy rows',len(U),'congruences PASS',flush=True)
        if k<=8:
            rows=list(matching_rows(k))
            for a in comps(k,k):
                if a!=tuple(sorted(a)) or allowed_a(a):continue
                ok=sum(sum(u*v for u,v in zip(row,a))%k==0 for row in rows)
                assert 6*ok<=5*len(rows)
                anti_checks+=1
    print('PASS',row_checks,'composition checks;',fibers,'exact complete fibers;',anti_checks,'matching concentration cases')

if __name__=='__main__':main()
