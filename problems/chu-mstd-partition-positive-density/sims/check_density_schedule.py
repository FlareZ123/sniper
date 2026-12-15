#!/usr/bin/env python3
"""Exact finite regression checks for the scheduled-fringe construction.
The manuscript proves all M, k; these checks do not replace that proof.
"""
P = {0, 1, 2, 5}

def first(x, left):
    return x in ({0, 1, 6} if left else {0, 1, 5, 7}) if x < 8 else (x-8) % 8 in P

def missing(a, b, stop):
    return set(range(stop)) - {x+y for x in a for y in b}

for c, expected in [(True, ({3,4,5},{3,4},{3,4,12})),
                    (False, ({0,1,2,3},{0,1,2,3,11},{0,1,2,3,12}))]:
    a, b = [{x for x in range(32) if first(x,left) == c} for left in (True,False)]
    actual = missing(a,a,32), missing(b,b,32), missing(a,b,32)
    assert actual == expected
    assert 2*len(actual[2])-len(actual[0])-len(actual[1]) == 1
    residues = P if c else set(range(8))-P
    assert {(x+y)%8 for x in residues for y in residues} == set(range(8))
assert missing({0,1,2,4},{0,1,2,4},7) == set()
assert missing({0,1,3},{0,1,3},7) == {5}
assert missing({0,1,2,4},{0,1,3},7) == {6}

checks = 0
for M in range(48,129,8):
    for left in (True,False):
        for c in (True,False):
            a = {x for x in range(M) if first(x,left) == c}
            assert not (missing(a,a,2*M-15) & set(range(32,2*M-15)))
            early = {x for x in a if 8 <= x <= M-17}
            assert len(early) == (M-24)//2
            for s in range(2*M-15,3*M):
                assert all(M <= s-x < 4*M for x in early)
                checks += 1
        a = ({0,1,2,4} if left else {0,1,3}) | set(range(7,M))
        assert not (missing(a,a,2*M-1) & set(range(7,2*M-1)))
        for s in range(2*M-1,3*M):
            assert all(M <= s-x < 4*M for x in range(7,M))
            checks += 1
    # Worst case: every future scheduled block is forbidden, even past k.
    def free(x):
        return x >= M and x % (4*M) >= M
    for s in range(3*M,32*M+1):
        L = s-2*M+1
        pairs = sum(free(x) and free(s-x) for x in range(M,(s+1)//2))
        assert pairs >= L//4, (M,s,pairs,L//4)
        checks += 1
print(f'PASS: exact seeds, cyclic coverage, and {checks} finite schedule regression checks')
