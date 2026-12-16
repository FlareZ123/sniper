"""Exact grouped profile count for Agent118's rebalancing inequalities."""
from itertools import product
from collections import Counter

P = [(4,5),(6,7),(8,9),(10,11)]
c = Counter()
for M in product(range(3), repeat=4):
    for m in product(range(6), repeat=4):
        if sum(M)+sum(m) != 13:
            continue
        s = M.count(2)
        c[s,'total'] += 1
        if s == 4:
            continue
        if s == 3 and not (sum(M)==6 and sorted(m)==[1,2,2,2]):
            continue
        if any(m[(a^b)-12]>3 for i in range(2) for j in range(2,4)
               if M[i]==M[j]==2 for a in P[i] for b in P[j]):
            continue
        c[s,'pass'] += 1
rows = [(c[s,'total'],c[s,'pass']) for s in range(5)]
assert rows == [(2168,2168),(4492,4492),(2964,2172),(736,16),(56,0)]
assert sum(x for x,y in rows)==10416 and sum(y for x,y in rows)==8848
print(rows, 'PASS')
