"""Exact diagnostics for the two-/three-active-class arithmetic count."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, prod
from random import Random
from awan_exposed23 import active, det, neg, wt, literal_deficit


def rank(columns):
    if not columns:
        return 0
    rows = [list(map(Fraction, c)) for c in columns]
    r = 0
    for j in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][j]), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        a = rows[r][j]
        rows[r] = [x/a for x in rows[r]]
        for i in range(r+1, len(rows)):
            a = rows[i][j]
            rows[i] = [x-a*y for x,y in zip(rows[i], rows[r])]
        r += 1
    return r


# Column vectors of (s,t,r,m1) from the five nonnegative sectors;
# the (--)-sector has zero contributions and is the deleted chart row.
SECTOR = (
    ((1,0,1,1),(0,1,1,1)),  # ++
    ((1,0,1,1),(0,0,1,0)),  # +-+ (p+q positive)
    ((1,0,0,1),),            # +--
    ((0,0,1,1),(0,1,1,1)),  # -++
    ((0,1,0,0),),            # -+-
)


def finite_rank_cases():
    total = exceptional = 0
    for mask in range(1,32):
        cols = [c for i,group in enumerate(SECTOR) if mask >> i & 1 for c in group]
        if any(not any(c[j] for c in cols) for j in range(3)):
            continue  # zero weight
        if all(c[2] == c[0]+c[1] for c in cols):
            continue  # r=s+t<=h contradicts inactive p-q
        total += 1
        if rank(cols) < 4:
            assert rank(cols) == 3
            assert any(all(c[3] == f(c) for c in cols) for f in (
                lambda c:c[0]+c[1], lambda c:c[2], lambda c:c[0]+c[2], lambda c:c[0]))
            exceptional += 1
    return total, exceptional


def centered(n, x):
    return prod(x + 2*j - n - 1 for j in range(1,n+1))


def G(n, h, m):
    return comb(h-m+n,n) if m <= h else 0


def triple(rows,h,P):
    k = len(rows); n = k-1
    p = min(P, key=lambda p:(wt(P[p]),p))
    s0 = wt(P[p])
    assert all(wt(d) > h-s0 for q,d in P.items() if det(p,q))
    assert all(abs(det(p,q)) == 1 for p,q in combinations(P,2) if det(p,q))
    cases = []
    for i in range(k):
        if any(d[i] == 0 for d in P.values()):
            continue
        C = {q for q,d in P.items() if d[i]<0}
        p,q = next((p,q) for p,q in combinations(C,2) if (p[0]+q[0],p[1]+q[1]) in C)
        a,b = P[p],P[q]; c = tuple(x+y for x,y in zip(a,b))
        s,t,r = map(wt,(a,b,c))
        assert min(s+t,s+r,t+r) > h
        m1 = sum(max(0,x,z) for x,z in zip(a,c))
        m2 = sum(max(0,y,z) for y,z in zip(b,c))
        assert m1+m2 == s+t+r
        D = sum(G(n,h,m) for m in (s,t,r))-G(n,h,m1)-G(n,h,m2)
        # Equal-sum divisor argument, including W outside the positive branch.
        if m1<=h and m2<=h and m1>r and m2>r:
            X,Y,Z = (2*(h-m)+n+1 for m in (r,m1,m2))
            W = Y+Z-X
            K = centered(n,X)+centered(n,W)-centered(n,Y)-centered(n,Z)
            assert K>0 and K%(X-Y)==0 and K%(X-Z)==0
        cases.append((D,int(m1<=h)+int(m2<=h)))
    if cases:
        assert len({D for D,_ in cases})==1
    return cases


def main():
    print('finite nontrivial sign masks / rank-three cases:', finite_rank_cases(), flush=True)
    rng=Random(231203)
    cases = [0,0,0]; profiles=literal=0
    for k in range(4,10):
        for _ in range(3500):
            rows=[(rng.randrange(-9,10),rng.randrange(-9,10)) for _ in range(k-1)]
            rows.append(tuple(-sum(x[j] for x in rows) for j in range(2)))
            h=max(wt(tuple(x[0] for x in rows)),wt(tuple(x[1] for x in rows)))+rng.randrange(0,8)
            P=active(rows,h)
            if len(P)!=6 or not any(det(p,q) for p,q in combinations(P,2)):
                continue
            out=triple(rows,h,P)
            if out:
                profiles+=1
                for _,j in out: cases[j]+=1
    # Independent literal quotient-image test on small integer lattices.
    for k in range(4,7):
        for _ in range(700):
            rows=[(rng.randrange(-3,4),rng.randrange(-3,4)) for _ in range(k-1)]
            rows.append(tuple(-sum(x[j] for x in rows) for j in range(2)))
            h=rng.randrange(3,10)
            P=active(rows,h)
            if len(P)!=6 or not any(det(p,q) for p,q in combinations(P,2)):
                continue
            out=triple(rows,h,P)
            if out:
                assert literal_deficit(rows,h)==out[0][0]
                literal+=1
    checks=0
    for n in range(3,15):
        for X0 in range(1,40):
            X=2*X0+n+1
            for a,b in product(range(X0),repeat=2):
                Y,Z=2*a+n+1,2*b+n+1; W=Y+Z-X
                K=centered(n,X)+centered(n,W)-centered(n,Y)-centered(n,Z)
                assert K>0 and K%(X-Y)==0 and K%(X-Z)==0
                checks+=1
    print('PASS',profiles,'three-class profiles;',cases,'orientation counts by active overlaps;',literal,'literal quotient comparisons;',checks,'equal-sum positive divisor checks',flush=True)


if __name__=='__main__': main()
