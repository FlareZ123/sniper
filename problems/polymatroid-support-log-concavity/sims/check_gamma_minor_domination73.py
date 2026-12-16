#!/usr/bin/env python3
"""Exact Q(sqrt(2)) enumeration at the sharp independent-sign bias."""
from itertools import permutations, combinations
from fractions import Fraction as F


def sign(p):
    return (-1)**sum(p[i] > p[j] for i in range(len(p)) for j in range(i+1, len(p)))


def matching_data(k):
    return [(sum(1 << (i*k+p[i]) for i in range(k)), sign(p)) for p in permutations(range(k))]


def det_moment(k, mask, data):
    matches = [(m,s) for m,s in data if m & mask == m]
    # q=1/sqrt(2). q^d is rational for even d, rational times sqrt(2) for odd d.
    a,b = F(len(matches)),F(0)
    for (m,s),(n,t) in combinations(matches,2):
        d = (m^n).bit_count()//2
        if d%2:
            b += F(2*s*t, 2**((d+1)//2))
        else:
            a += F(2*s*t, 2**(d//2))
    return bool(matches),(a,b),matches


def nonnegative(a,b):
    if a >= 0 and b >= 0: return True
    if a <= 0 and b <= 0: return a == b == 0
    return a*a >= 2*b*b if a > 0 else 2*b*b >= a*a


def small_census():
    for k in range(1,5):
        data = matching_data(k)
        n_match = n_equal = 0
        for mask in range(1 << (k*k)):
            exists,(a,b),matches = det_moment(k,mask,data)
            if not exists:
                assert a == b == 0
                continue
            n_match += 1
            assert nonnegative(a-1,b), (k,mask,a,b)
            allowed = 0
            for m,s in matches: allowed |= m
            # Equality classification: each component of the allowed bipartite graph
            # is either a single edge or a K2,2; equivalently each nontrivial row
            # neighborhood is a pair occurring in exactly two rows and nothing else.
            rows = [(allowed >> (i*k)) & ((1<<k)-1) for i in range(k)]
            eq = all(r.bit_count()==1 or (r.bit_count()==2 and rows.count(r)==2 and
                     all(r==t or not (r&t) for t in rows)) for r in rows)
            assert (a==1 and b==0)==eq, (k,mask,allowed,a,b,eq)
            n_equal += eq
        print(k,n_match,n_equal)


def poset_obstruction():
    rows = (254,0,248,192,192,0,128,0)
    n = len(rows)
    assert all(not (rows[i] & ((1<<(i+1))-1)) for i in range(n))
    assert all(rows[j] & ~rows[i] == 0 for i in range(n) for j in range(n) if rows[i]>>j&1)
    g,h = [1],[(F(1),F(0))]
    for k in range(1,n//2+1):
        data = matching_data(k)
        count,a,b=0,F(0),F(0)
        for A in combinations(range(n),k):
            for B in combinations([i for i in range(n) if i not in A],k):
                mask = sum(((rows[i]>>j)&1)<<(s*k+t) for s,i in enumerate(A) for t,j in enumerate(B))
                e,(u,v),_=det_moment(k,mask,data)
                count+=e; a+=u; b+=v
        g.append(count); h.append((a,b))
    print('g=',g,'h=',h)
    assert g == [1,17,52,28,1]
    assert h == [(1,0),(17,0),(52,0),(24,4),(1,0)]
    assert nonnegative(h[3][0]-g[3],h[3][1]) and h[3]!=(g[3],0)
    assert h[4]==(g[4],0)


if __name__ == '__main__':
    small_census()
    poset_obstruction()
    print('PASS: sharp minor domination and equality through all 4x4 patterns; exact poset inflation obstruction')
