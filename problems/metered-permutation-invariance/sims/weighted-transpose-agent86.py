"""Independent exact oracle for the weighted reverse-block density theorem.

Coordinates 0..n-1 increase toward preference letters; park at largest free
site <= letter, then remove the oldest. All block tuples are newest FIRST.
Uses Fraction throughout and enumerates literal orders only on small fibers.
"""
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction
from itertools import permutations, combinations
import random


def weight_step(s, x, kind):
    if not kind:
        return 1
    step = -1 if kind == 1 else 1
    v = x + step
    w = 1
    while v in s:
        w += 1
        v += step
    return w


def weight(q, kind):
    s = set()
    w = 1
    for x in q:
        w *= weight_step(s, x, kind)
        s.add(x)
    return w


def profile(q, b, e, m, r):
    index = {x: j for j, x in enumerate(q)}
    exact = [x for x in sorted(q) if x < e]
    mid = [x for x in sorted(q) if e <= x < e + m][:max(0, r-len(exact))]
    # A missing age is represented by -1; binary labels are disjoint from ages.
    return tuple((x, index[x] if x in exact else
                  b + int(index[x] >= (b+1)//2) if x in mid else -1)
                 for x in sorted(q))


def park(n, occupied, a):
    return next((x for x in range(a, -1, -1) if x not in occupied), None)


def literal_step(n, densities):
    out = defaultdict(int)
    for q, val in densities.items():
        s = set(q)
        for a in range(n):
            x = park(n, s, a)
            if x is not None:
                out[q[1:] + (x,)] += val
    return out


def classical_mass(n, q, previous=()):
    s = set(previous)
    val = 1
    for x in q:
        assert x not in s
        val *= next((y-x for y in range(x+1,n) if y not in s), n-x)
        s.add(x)
    return val


def fiber(n, b, frozen, e, m, r, kind, seed):
    pool = tuple(x for x in range(n) if x not in frozen)
    def p(q):
        return profile(q, b, e, m, r)

    reps = {}
    classes = defaultdict(list)
    for k in range(b+1):
        for q in permutations(pool,k):
            pq = p(q)
            reps[pq] = q
            classes[pq].append(q)

    # Insertion closure: append a reverse age without revealing an erased age.
    for pq, qs in classes.items():
        if len(pq) == b:
            continue
        for x in set(pool) - {y for y,_ in pq}:
            assert len({p(q+(x,)) for q in qs}) == 1

    rng = random.Random(seed)
    f = {pq: rng.randrange(1,37) for pq in classes if len(pq)==b}

    @lru_cache(None)
    def rec(pq, remaining):
        gen = reps[pq]
        assert len(gen)+len(remaining)==b
        if not remaining:
            return f[pq]
        y, rest = remaining[0], remaining[1:]
        s = set(frozen) | set(gen) | set(rest)
        holes = [x for x in range(n) if x not in s]
        assert y in holes
        g = [v-u for u,v in zip(holes, holes[1:]+[n])]
        z = [weight_step(set(gen),x,kind)*rec(p(gen+(x,)),rest)
             for x in holes]
        i = holes.index(y)
        return g[i]*(sum(z)-z[i]) + (g[i+1]*z[i+1] if i+1<len(g) else 0)

    literal = {q[::-1]+frozen:weight(q,kind)*f[p(q)]
               for q in permutations(pool,b)}
    checked = 0
    for steps in range(b+1):
        # q = old suffix, frozen, new prefix, in forward chronology
        dot = 0
        ratios = defaultdict(list)
        for q in permutations(pool,b):
            gen = q[:b-steps][::-1]
            new = q[b-steps:][::-1]
            full = gen[::-1]+frozen+new[::-1]
            val = weight(gen,kind)*rec(p(gen),new)
            assert val == literal.get(full,0), (n,b,steps,gen,new,val,literal.get(full,0))
            dot += val
            if steps==b:
                ratios[p(new)].append(Fraction(val,weight(new,kind)))
            checked += 1
        assert dot==sum(literal.values())
        if steps==b:
            # Extremal normalized terminal rows, exact on all fibers.
            for pq, vals in ratios.items():
                lo,hi = min(vals),max(vals)
                for q in classes[pq]:
                    v=literal[frozen+q[::-1]]
                    assert lo*weight(q,kind)<=v<=hi*weight(q,kind)
        else:
            literal=literal_step(n,literal)

    # Initial classical prefix factorization by disjoint blocks.
    for q in permutations(pool,b):
        for j in range(len(frozen)+1):
            order=frozen[:j]+q[::-1]+frozen[j:]
            assert classical_mass(n,order)==(
                classical_mass(n,frozen[:j])*
                classical_mass(n,q[::-1],frozen[:j])*
                classical_mass(n,frozen[j:],frozen[:j]+q[::-1]))
    return checked


def main():
    checks=0
    for n,b,frozen in [(5,2,(4,)),(6,3,(1,5)),(7,3,(0,3)),(7,4,(2,)),
                       (8,4,(1,6))]:
        for e,m,r in [(0,0,0),(1,2,2),(2,2,3),(n,0,0)]:
            for kind in (0,1,2):
                checks += fiber(n,b,frozen,e,m,r,kind,86)
    print("weighted-transpose literal checks:",checks)
    print("PASS exact reference-lift, insertion, transpose, all-residue mass, prefix factorization")

if __name__=="__main__":
    main()
