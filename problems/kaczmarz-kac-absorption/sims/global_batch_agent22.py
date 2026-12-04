"""Exact support-schedule diagnostic for the global dyadic absorption bound.
Run: python3 global_batch_agent22.py
The theorem is analytic; this checks quotas, stage invariants, distinct tasks,
and the weaker integer probability bound 64**(-m*r) on finite profiles.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement
from math import factorial
from random import Random


def plan(r, supports):
    n = len(supports)
    f = [sum((Fraction(1, len(s)) for s in supports if d in s), Fraction())
         for d in range(r)]
    quotas = [int(x) for x in f]
    slots = [d for d, q in enumerate(quotas) for _ in range(q)]
    row_slot = {}

    def augment(j, seen):
        d = slots[j]
        for i, s in enumerate(supports):
            if d not in s or i in seen:
                continue
            seen.add(i)
            if i not in row_slot or augment(row_slot[i], seen):
                row_slot[i] = j
                return True
        return False

    for j in range(len(slots)):
        assert augment(j, set()), (r, supports, quotas)
    target = [slots[row_slot[i]] if i in row_slot else min(s)
              for i, s in enumerate(supports)]
    groups = [sorted((i for i in range(n) if target[i] == d),
                     key=lambda i: (len(supports[i]), i)) for d in range(r)]
    t = list(map(len, groups))
    assert all(t[d] >= quotas[d] for d in range(r))
    demands = Counter(d for i, s in enumerate(supports) for d in s if d != target[i])
    assert all(demands[d] <= (r-1)*(1+t[d]) for d in range(r))
    h = n.bit_length()  # 2**h > n for n>0, h=0 if n=0
    Q = sum(len(s)-1 for s in supports)
    prob_num = 1
    cumulative = 0
    live = [set(s) for s in supports]
    done = set()
    for j in range(1, h+1):
        pden = 1 << (h-j)
        prevden = 2*pden
        donors = [1+t[d]//prevden for d in range(r)]
        assert all(prevden*donors[d] >= 1+t[d] for d in range(r))
        batch = [i for d in range(r) for i in groups[d][t[d]//prevden:t[d]//pden]]
        assert not done.intersection(batch)
        tasks = [(i,d) for i in batch for d in supports[i] if d != target[i]]
        assert len(set(tasks)) == len(tasks)
        counts = Counter(d for i,d in tasks)
        q = len(tasks)
        cumulative += q
        assert cumulative*pden <= Q
        prob_num *= factorial(q)
        for d, k in counts.items():
            prob_num *= donors[d]**k
        for i,d in reversed(tasks):
            assert d in live[i] and target[i] in live[i] and len(live[i]) >= 2
            live[i].remove(d)
        for i in batch:
            assert live[i] == {target[i]}
        done.update(batch)
    assert len(done) == n and cumulative == Q
    m = r+n
    M = m*(m-1)
    assert prob_num * 64**(m*r) >= M**Q
    return Q


def main():
    exhaustive = 0
    for r, max_n in [(2,8),(3,7),(4,5),(5,3)]:
        types = [tuple(d for d in range(r) if mask>>d & 1)
                 for mask in range(1<<r) if mask.bit_count() >= 2]
        for n in range(max_n+1):
            for s in combinations_with_replacement(types, n):
                plan(r,s)
                exhaustive += 1
    rng = Random(221204)
    random_count = 0
    for r in range(3, 25):
        for _ in range(35):
            n = rng.randrange(1, 120)
            supports = [tuple(sorted(rng.sample(range(r), rng.randrange(2,r+1))))
                        for _ in range(n)]
            plan(r, supports)
            random_count += 1
    print(f'PASS: {exhaustive} exhaustive support multisets; {random_count} seeded profiles')

if __name__ == '__main__':
    main()
