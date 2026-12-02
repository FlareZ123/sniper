"""Regression checks for endpoint-aware (3,4) pseudo-path factors.
The manuscript proves the theorem; random tests are diagnostics, not proof.
"""
from fractions import Fraction as Q
from itertools import product
import random


def forest(rows, n, marks):
    """rows[w] is a set of independent-vertex indices; W labels n+w."""
    m = len(rows)
    W = range(m)
    assert all(len(row) <= 3 for row in rows)
    N = [{w for w in W if j in rows[w]} for j in range(n)]
    assert all(len(v) >= 4 for v in N)
    assert len(marks) <= 2 and (len(marks) < 2 or all(len(rows[w]) <= 2 for w in marks))
    F = [set() for _ in range(n+m)]
    U = [0]*n
    scanned = set()
    def add(a,b):
        F[a].add(b); F[b].add(a)
    def same(a,b):
        seen = {a}; stack = [a]
        while stack:
            x = stack.pop()
            if x == b: return True
            for y in F[x] - seen:
                seen.add(y); stack.append(y)
        return False
    if len(marks) == 2:
        add(n+marks[0], n+marks[1])
    opts = [list(rows[w])+[None] for w in marks]
    valid = []
    for choices in product(*opts):
        chosen = [j for j in choices if j is not None]
        if len(chosen) != len(set(chosen)): continue
        if any(sum(j in rows[w] and j != x for w,x in zip(marks, choices)) > 1 and j not in chosen for j in range(n)): continue
        valid.append(choices)
    choices = max(valid, key=lambda a: sum(x is not None for x in a))
    for w,j in zip(marks, choices):
        if j is not None: add(j,n+w)
        for k in rows[w]:
            if k != j: U[k] += 1
        scanned.add(w)
    def deficit(j): return len(F[j]) < 2
    def urgent(): return [j for j in range(n) if deficit(j) and U[j] > len(F[j])]
    pending = urgent()
    assert len(pending) <= 2 and all(len(F[j]) == 0 and U[j] == 1 for j in pending)
    current = pending[0] if pending else None
    parked = pending[1] if len(pending) == 2 else None
    while any(map(deficit, range(n))):
        if current is None:
            if parked is not None:
                current,parked = parked,None
            else:
                current = next(j for j in range(n) if deficit(j))
        assert all(j in (current,parked) for j in urgent())
        assert all(U[j]-len(F[j]) <= 1 for j in range(n) if deficit(j))
        j = current
        w = min(N[j] - scanned)
        other = [k for k in sorted(rows[w]-{j}) if deficit(k) and not same(j,k)]
        if parked in other:
            k = parked; parked = None
        else:
            k = other[0] if other else None
        add(j,n+w)
        if k is not None: add(k,n+w)
        for h in rows[w]-{j,k}: U[h] += 1
        scanned.add(w)
        new = [h for h in urgent() if h != parked]
        assert len(new) <= 1
        current = new[0] if new else None
    if len(marks)==2:
        a,b = (n+w for w in marks)
        F[a].remove(b); F[b].remove(a)
        assert not same(a,b)
    assert all(len(F[j]) == 2 for j in range(n))
    assert all(len(F[n+w]) <= (1 if w in marks else 2) for w in W)
    assert all(j in rows[w] for w in W for j in F[n+w])
    unseen=set(range(n+m))
    while unseen:
        a=unseen.pop(); stack=[a]; count=1; total=0
        while stack:
            b=stack.pop(); total+=len(F[b])
            for c in F[b]&unseen:
                unseen.remove(c);stack.append(c);count+=1
        assert total==2*(count-1)
    return F


def random_rows(rng,n,m,mark_count):
    caps=[2 if mark_count==2 and w<2 else 3 for w in range(m)]
    rows=[set() for _ in range(m)]
    for j in range(n):
        candidates=[w for w in range(m) if len(rows[w])<caps[w]]
        if len(candidates)<4:return None
        for w in rng.sample(candidates,4): rows[w].add(j)
    return rows


def main():
    rng=random.Random(137146)
    cases=0
    for n in range(1,51):
        for t in range(3):
            for _ in range(80):
                rows=random_rows(rng,n,max(4,(4*n+2)//3+2+rng.randrange(5)),t)
                if rows is None:continue
                forest(rows,n,list(range(t)));cases+=1
    eps=lambda M: Q(1,7)-Q(4,M)-Q(4,M-30)
    assert eps(75)>0 and eps(74)<0
    assert 81*eps(82)>1
    for M in range(75,1001):
        assert Q(4,M-31)<=Q(4,M)+Q(4,M-30)
    assert 81+(5*81+44)//7==145
    q=7*3; assert q==21 and q-2==19<4*5
    paths=[[0,7,2],[1,8,3,9,4,10,5,11,6]]
    assert sorted(sum(paths,[]))==list(range(12))
    assert paths[0][0]==0 and paths[1][0]==1
    print(f'{cases} seeded endpoint-factor cases PASS; exact scalar and exceptional-cut checks PASS')

if __name__=='__main__':main()
