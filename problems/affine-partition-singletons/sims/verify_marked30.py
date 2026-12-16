"""Verify maximum number of marks on a six-element set from exhaustive marked_conics30 output."""
from collections import defaultdict, Counter
from itertools import product
import sys
q=17
sq={x*x%q for x in range(q)}
assert {(a,b,c) for a,b,c in product(range(q),repeat=3) if sum((a*x*x+b*x+c)%q in sq for x in range(q))>=11}=={(a*a%q,2*a*b%q,b*b%q) for a,b in product(range(q),repeat=2)}
marks=defaultdict(set)
rows=set()
for line in open(sys.argv[1]):
    K,m,D,qa,qb,qc,tr=map(int,line.split())
    assert (K,m,D) not in rows;rows.add((K,m,D))
    A=[i for i in range(q) if K>>i&1 and i!=m]
    assert len(A)==6 and (K>>m&1)
    assert all(not (D>>(3*i)&7) for i in range(q) if i not in A)
    assert sum(D>>(3*i)&7 for i in range(q))<=4
    assert tr*tr%q==9*(qa*m*m+qb*m+qc)%q and tr%q
    for a,b in product(range(1,q),range(q)):
        mask=sum(1<<((a*x+b)%q) for x in A)
        marks[mask].add((a*m+b)%q)
assert len(rows)==252
print('marked rows',len(rows),'sets with positive marks',len(marks),'distribution',Counter(map(len,marks.values())))
assert max(map(len,marks.values()))<5
