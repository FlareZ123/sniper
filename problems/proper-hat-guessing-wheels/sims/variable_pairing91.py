"""Exact verification of the literal variable-pairing schedule, no solver."""
from itertools import combinations, product
from collections import Counter
from math import comb

BASES = (
    (0,3,13,5,4,12,11,6,8,7,2,14,10,9,1),
    (10,9,5,8,13,6,4,7,3,2,0,12,1,11,14),
)

def block_sets(row, s):
    n = len(row)
    assert n % s == 0 and (n // s) % 2 == 1
    assert sorted(row) == list(range(n))
    result = []
    for i in range(0, n-s, 2*s):
        pairs = [row[j:j+2] for j in range(i,i+2*s,2)]
        result.extend(tuple(sorted(x)) for x in product(*pairs))
    result.append(tuple(sorted(row[n-s:])))
    assert len(result) == len(set(result))
    return result

def verify():
    rows = [tuple((x+t)%15 for x in row) for row in BASES for t in range(15)]
    covered = Counter(x for row in rows for x in block_sets(row,3))
    assert len(rows) == 30
    assert set(covered) == set(combinations(range(15),3))
    assert Counter(covered.values()) == {1:405,2:45,3:5}
    print('PASS: 30 blocks, 455 distinct triples, 510 incidences')
    for s, no_two_full, L in [(3,14,27),(4,26,147)]:
        T=5*s; U=comb(T,s); C=2*(2**s)+1
        assert (U+C-1)//C == L
        vals=[]
        for k in range(1,6):
            poss=[sum(2**t for t in ts) for ts in product(range(s+1),repeat=k)
                  if sum(ts)+k*s<=T and ts.count(s)<2]
            vals.append(max(poss))
        assert max(vals)==no_two_full
        normal=L-(L*C-U)//(C-no_two_full)
        a=(L*2**(s-1)-comb(T-1,s-1))//(2**(s-1)-1)
        assert normal*s > T*a
        print('PASS: s=%d, L=%d impossible, outside %d > %d' %
              (s,L,normal*s,T*a))

if __name__ == '__main__':
    verify()
