"""Exact local hierarchical moment coefficients. Python 3, stdlib only.
Types: leaf = exponent tuple; node = sorted tuple of local factors.
Factor = (residue, tuple((offset, child_type), ...)); min offset 0.
Anchors use zero-based residues. Modulus is fixed at each level.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
import random


def canon(factors):
    return tuple(sorted(factors))


def merge(types, depth):
    if depth == 0:
        return tuple(map(sum, zip(*types)))
    return canon(f for t in types for f in t)


def weight(t, depth):
    return sum(t) if depth == 0 else sum(weight(u, depth-1) for _, p in t for _, u in p)


def counts(t, depth):
    if depth == 0:
        return ()
    cc = [counts(u, depth-1) for _, p in t for _, u in p]
    return (len(t),) + tuple(sum(v[i] for v in cc) for i in range(depth-1))


def representative(t, moduli, bounds, margin=2):
    """One separated-cluster representative; bounds dominate all offsets."""
    if not moduli:
        return tuple(((), c) for c, e in enumerate(t) for _ in range(e))
    D, R = moduli[0], bounds[0]
    base = margin
    result = []
    for r, p in t:
        base += (r-base) % D
        for off, u in p:
            for path, c in representative(u, moduli[1:], bounds[1:], margin):
                result.append(((base+off,) + path, c))
        base += p[-1][0] + R + 1
    return tuple(sorted(result))


def coefficient(t, monomial, moduli):
    """Sparse recursive coefficient, exact on any grid containing monomial.
    No expansion of the large grid is needed: all factor anchors must be
    occupied child indices, and all their positive support must be occupied.
    """
    if not moduli:
        return int(len(monomial) == sum(t) and
                   Counter(c for p, c in monomial) == Counter({i:e for i,e in enumerate(t) if e}))
    children = defaultdict(list)
    for path, color in monomial:
        children[path[0]].append((path[1:], color))
    choices = []
    for r, p in t:
        choices.append([i for i in children if i % moduli[0] == r
                        and all(i+d in children for d, _ in p)])
    ans = 0
    for anchors in product(*choices):
        assigned = defaultdict(list)
        for i, (_, p) in zip(anchors, t):
            for d, u in p:
                assigned[i+d].append(u)
        if set(assigned) != set(children):
            continue
        v = 1
        for i, types in assigned.items():
            v *= coefficient(merge(types, len(moduli)-1), children[i], moduli[1:])
            if not v:
                break
        ans += v
    return ans


def multiply(a, b):
    out = defaultdict(int)
    for m, x in a.items():
        for n, y in b.items():
            out[tuple(sorted(m+n))] += x*y
    return dict(out)


def expand(t, moduli, shape):
    """Independent direct expansion on small finite grids."""
    if not moduli:
        return {representative(t, (), ()): 1}
    out = {(): 1}
    for r, p in t:
        v = defaultdict(int)
        for i in range(r, shape[0] - p[-1][0], moduli[0]):
            local = {(): 1}
            for d, u in p:
                child = expand(u, moduli[1:], shape[1:])
                embedded = {tuple(((i+d,) + x, c) for x,c in m):z for m,z in child.items()}
                local = multiply(local, embedded)
            for m, z in local.items():
                v[m] += z
        out = multiply(out, v)
    return out


def refine(t, old, new):
    """Expand a type to finer residues (returns multiset of canonical types)."""
    if not old:
        return [t]
    assert new[0] % old[0] == 0
    choices = []
    for r, p in t:
        cs = []
        for children in product(*(refine(u, old[1:], new[1:]) for _,u in p)):
            for rr in range(r, new[0], old[0]):
                cs.append((rr, tuple((d,u) for (d,_),u in zip(p,children))))
        choices.append(cs)
    return [canon(fs) for fs in product(*choices)]


def forget(t, old):
    if not old:
        return t
    return canon((r%old[0],tuple((d,forget(u,old[1:])) for d,u in p)) for r,p in t)


def recover(types, values, moduli, bounds):
    """Recover signed rational coefficients from representative values.
    Values maps canonical target type to coefficient of its representative.
    """
    types = sorted(set(types), key=lambda t:(counts(t,len(moduli)), t), reverse=True)
    result = {}
    for t in types:
        m = representative(t,moduli,bounds)
        rem = Fraction(values[t]) - sum(a*coefficient(u,m,moduli) for u,a in result.items())
        result[t] = rem / coefficient(t,m,moduli)
    return result


def random_type(rng, depth, k, colors, moduli, R):
    if depth == 0:
        ex = [0]*colors
        for _ in range(k):
            ex[rng.randrange(colors)] += 1
        return tuple(ex)
    # Partition weight into factors, then each factor into occupied offsets.
    def parts(n, maximum):
        if n == 1:
            return [1]
        count = rng.randint(1,min(n,maximum))
        cuts = sorted(rng.sample(range(1,n),count-1))
        return [b-a for a,b in zip([0]+cuts,cuts+[n])]
    factors=[]
    for fk in parts(k,k):
        ps = parts(fk,R[0]+1)
        offsets=[0]+sorted(rng.sample(range(1,R[0]+1),len(ps)-1))
        children=tuple((d,random_type(rng,depth-1,w,colors,moduli[1:],R[1:]))
                       for d,w in zip(offsets,ps))
        factors.append((rng.randrange(moduli[0]),children))
    return canon(factors)


def check():
    rng = random.Random(20261213)
    triangular = recovery = direct = refinement = 0
    for depth in (1,2,3):
        moduli=(2,)*depth
        R=(2,)*depth
        for k in (1,2,3,4):
            ts=set(random_type(rng,depth,k,2,moduli,R) for _ in range(65))
            # Test triangularity by actual sparse coefficients.
            reps={t:representative(t,moduli,R) for t in ts}
            for s in ts:
                for t in ts:
                    a=coefficient(t,reps[s],moduli)
                    if t == s:
                        assert a>0
                    elif counts(t,depth)<=counts(s,depth):
                        assert a==0,(t,s,a)
                    triangular+=1
            truth={t:Fraction(rng.randrange(-7,8),rng.randrange(1,6)) for t in ts}
            values={s:sum(a*coefficient(t,reps[s],moduli) for t,a in truth.items()) for s in ts}
            assert recover(ts,values,moduli,R)==truth
            recovery+=1
    for depth in (1,2):
        moduli=(2,)*depth
        R=(1,)*depth
        shape=(5,)*depth
        for k in (1,2,3):
            for _ in range(12):
                t=random_type(rng,depth,k,2,moduli,R)
                ex=expand(t,moduli,shape)
                for m,z in ex.items():
                    assert coefficient(t,m,moduli)==z
                    direct+=1
                old=(1,)*depth
                fine=refine(forget(t,old),old,moduli)
                merged=defaultdict(int)
                for u in fine:
                    assert forget(u,old)==forget(t,old)
                    for m,z in expand(u,moduli,shape).items():
                        merged[m]+=z
                assert dict(merged)==expand(forget(t,old),old,shape)
                refinement+=1
    print(f'PASS: {triangular} triangular entries; {recovery} exact inversions; {direct} direct expansion coefficients; {refinement} residue refinements')


if __name__ == '__main__':
    check()
