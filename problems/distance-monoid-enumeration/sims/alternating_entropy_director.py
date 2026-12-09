"""Exact rational diagnostics for alternating-layer integral-monoid entropy.
No dependencies. This tests examples, not the all-order counting proof.
"""
from bisect import bisect_right
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from random import Random


def pairs(a):
    return sorted(x + y for x, y in combinations_with_replacement(a, 2))


def open_pick(lo, hi, valid):
    assert lo < hi
    q = 2
    while True:
        x = lo + (hi - lo) / q
        if valid(x):
            return x
        q += 1


def pick_A(gaps):
    a, sums = [], set()
    for lo, hi in gaps:
        def valid(x):
            new = {x + y for y in a} | {2*x}
            return len(new) == len(a)+1 and not (new & sums)
        x = open_pick(lo, hi, valid)
        sums.update(x+y for y in a)
        sums.add(2*x)
        a.append(x)
    assert a == sorted(set(a))
    return a


def pick_H(gaps, anchors):
    h, differences = [], set()
    for lo, hi in gaps:
        x = open_pick(lo, hi, lambda x: not ({x-a for a in anchors} & differences))
        differences.update(x-a for a in anchors)
        h.append(x)
    assert h == sorted(set(h))
    return h


def slices(lo, hi, m):
    return [(lo+(hi-lo)*i/m, lo+(hi-lo)*(i+1)/m) for i in range(m)]


def selected_gaps(values, indices, lower):
    assert len(set(values)) == len(values)
    assert sorted(set(indices)) == list(indices)
    return [(values[i-1] if i else lower, values[i]) for i in indices]


def build(sizes, choose):
    L = len(sizes)
    B = Q(10*(L+1))
    A, H, choices = [], [], []
    for j, (a, h) in enumerate(sizes):
        c = B+j+1
        alpha = Q(1,100*5**(L-j-1))
        beta = 3*alpha
        if j < 2:
            aa = pick_A(slices(c,c+alpha/2,a))
            if j == 0:
                hh = pick_H(slices(2*c-2*alpha,2*c-alpha,h), [])
            else:
                hh = pick_H(slices(2*c-beta/2,2*c+beta/2,h), A[j-1])
        else:
            d = sorted(x-y for x in H[j-1] for y in A[j-2])
            assert all(c-alpha < x < c+alpha for x in d)
            ia = tuple(choose(len(d),a))
            aa = pick_A(selected_gaps(d,ia,c-alpha))
            s = pairs(aa)
            assert all(2*c-beta < x < 2*c+beta for x in s)
            ih = tuple(choose(len(s),h))
            hh = pick_H(selected_gaps(s,ih,2*c-beta), A[j-1])
            choices.append((j,ia,ih))
        assert all(c-alpha < x < c+alpha for x in aa)
        assert all(2*c-beta < x < 2*c+beta for x in hh)
        A.append(aa); H.append(hh)
    S = [Q(0)] + sum(A,[]) + sum(H,[]) + [3*B]
    assert S == sorted(set(S))
    assert all(B < x < Q(11,10)*B for x in sum(A,[]))
    assert all(2*B < x < Q(22,10)*B for x in sum(H,[]))
    assert S[1]*2 >= H[0][0]
    k = sum(map(len,A)); top = len(S)-1
    table = tuple(tuple(bisect_right(S,x+y)-1 for y in S) for x in S)
    # Saturation checks prove associativity for each tested table.
    for i in range(1,top+1):
        for j in range(1,top+1):
            assert table[i][j] > k
            if max(i,j)>k: assert table[i][j] == top
    rank = {x:i for i,x in enumerate(S)}
    # Decode both kinds of choices from the operation table alone, given
    # the deterministic prefix (represented here by the layer values).
    for j,ia,ih in choices:
        got_a = tuple(sum(table[rank[x]][rank[y]] >= rank[z]
                          for y in A[j-2] for z in H[j-1]) for x in A[j])
        got_h = tuple(sum(table[rank[x]][rank[y]] < rank[z]
                          for x,y in combinations_with_replacement(A[j],2)) for z in H[j])
        assert (got_a,got_h) == (ia,ih)
    return table


def sizes_for(n):
    assert n>=33
    sizes=[(8,8),(8,8)]; used=33; m=8
    while used+4*m<=n:
        m*=2; sizes.append((m,m)); used+=2*m
    r=n-used
    if r: sizes.append(((r+1)//2,r//2))
    assert 1+sum(a+h for a,h in sizes)==n
    return sizes


def main():
    # Two successive small branching layers: (C(4,2)*C(3,2))^2 = 324.
    aa=list(combinations(range(4),2)); hh=list(combinations(range(3),2))
    seen=set()
    for history in product(aa,hh,aa,hh):
        it=iter(history)
        t=build([(2,2)]*4,lambda m,k:next(it))
        assert t not in seen; seen.add(t)
        assert all(t[t[i][j]][k]==t[i][t[j][k]] for i,j,k in product(range(len(t)),repeat=3))
    assert len(seen)==324
    rng=Random(20261202)
    random_tests=0
    for n in [33,34,35,36,39,48,64,65,66,79,96,128,129,130,160,192,256,257,258,300]:
        for _ in range(3):
            build(sizes_for(n),lambda m,k:sorted(rng.sample(range(m),k)))
            random_tests+=1
    print(f'PASS {len(seen)} exhaustive histories (distinct tables, all triples), {random_tests} exact rational layered cases through n=300; both choice decoders checked')

if __name__=='__main__': main()
