"""Exact scalar and cyclic-support checks for the intermediate-pole theorem.
No external dependencies. The general F_41^110 calculation is analytic.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product

P, N, K, M = 41, 121, 1210, 1089


def support_checks():
    for n, counts in ((11, (1,5,15,35)), (121,(1,60,1830,37820))):
        for k, expected in enumerate(counts, 1):
            checked = 0
            for tail in combinations_with_replacement(range(1,(n+1)//2), k-1):
                sums = [0]
                for r in (1,)+tail:
                    sums += [(s+r)%n for s in sums]
                assert 1 in Counter(sums).values(), (n,k,tail)
                checked += 1
            assert checked == expected
            print('singleton support', n,k,checked)


def scalar_rows():
    counts = []
    for d in range(1,6):
        rows = []
        for ms in combinations(range(1,6),d):
            for ls in combinations_with_replacement(range(1,5),d):
                for ds in product(range(2),repeat=d):
                    bs = [pow(20,(M*(l-s)-N*m)%20,P) for l,s,m in zip(ls,ds,ms)]
                    if any(b in (1,P-1) for b in bs):
                        continue
                    value = 1
                    for b in bs:
                        value = value*(1+b)*pow(1-b,-1,P)%P
                    if value == (-1)**(1+sum(ds))%P:
                        rows.append((ms,ls,ds))
        counts.append(len(rows))
        profiles = sorted(set(row[0] for row in rows))
        print('scalar',d,len(rows),profiles)
        if d == 3:
            assert profiles == [(1,2,3),(1,2,4),(1,2,5),(1,3,5),(1,4,5),(2,3,4),(2,4,5),(3,4,5)]
    assert counts == [0,30,50,70,44]


def check_geometry(masses, leaf_prefixes, reverse):
    """Necessary intermediate residue condition for any connector length.
    The masses are INTERNAL prefix masses (strictly increasing); leaf_prefixes
    are counts in the left component, including the left maximum but not right.
    No tree-topology enumeration and no claim of sufficiency.
    """
    assert len(masses)==len(leaf_prefixes)==len(reverse)
    assert list(masses)==sorted(set(masses)) and all(0<m<726 for m in masses)
    assert list(leaf_prefixes)==sorted(leaf_prefixes) and all(1<=l<=4 for l in leaf_prefixes)
    assert all(s in (0,1) for s in reverse)
    num, den = [1]+[0]*120, [1]+[0]*120
    for m,l,s in zip(masses,leaf_prefixes,reverse):
        t = M*(l-s)-m
        b = pow(20,t%20,P)
        r = t%N
        if r==0 and b in (1,P-1):
            raise ValueError('impossible singular proper internal cut')
        num = [(num[j]+b*num[(j-r)%N])%P for j in range(N)]
        den = [(den[j]-b*den[(j-r)%N])%P for j in range(N)]
    target = (-1)**(1+sum(reverse))
    diff = [(a-target*b)%P for a,b in zip(num,den)]
    return all(diff[j]==diff[j%11] for j in range(N))


if __name__ == '__main__':
    assert pow(2,20,41)==1 and pow(2,10,41)!=1 and pow(2,4,41)!=1
    assert pow(41,110,121)==1 and all(pow(41,k,121)!=1 for k in (55,22,10))
    support_checks()
    scalar_rows()
    print('PASS')
