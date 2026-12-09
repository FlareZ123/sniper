#!/usr/bin/env python3
"""Finite obstruction certificates for rank-3 sparse paving, disjoint rows.
All arithmetic exact; a triple is a bit mask. No randomness or external packages.
"""
from itertools import combinations, permutations


def mask(xs):
    return sum(1 << x for x in xs)


def bits(x):
    return [i for i in range(x.bit_length()) if x >> i & 1]


def rows(m):
    return tuple(mask(range(3*j, 3*j+3)) for j in range(m))


def swap(state, i, j, x, y):
    assert i != j and state[i] >> x & 1 and state[j] >> y & 1
    a = list(state)
    z = (1 << x) | (1 << y)
    a[i] ^= z
    a[j] ^= z
    assert a[i].bit_count() == a[j].bit_count() == 3
    return tuple(a), frozenset((a[i], a[j]))


def minimal_blockers(paths):
    """Enumerate all inclusion-minimal linear triple packings hitting every path.
    A packing may contain only triples occurring in path conditions. Each step
    chooses a currently unhit path and branches over its compatible triples.
    """
    ps = []
    for p in sorted(set(paths), key=lambda p: (len(p), sorted(p))):
        if not any(q <= p for q in ps):
            ps.append(p)
    assert ps, "At least one candidate path is required"
    triples = sorted(set().union(*ps))
    index = {x:i for i,x in enumerate(triples)}
    pms = [mask(index[x] for x in p) for p in ps]
    cover = [mask(j for j,p in enumerate(pms) if p >> i & 1)
             for i in range(len(triples))]
    conflict = [mask(j for j,y in enumerate(triples) if (x & y).bit_count() >= 2)
                for x in triples]
    seen, ans = set(), set()
    def dfs(chosen, available, uncovered):
        if chosen in seen:
            return
        seen.add(chosen)
        if not uncovered:
            if all(any((p & chosen) == 1 << i for p in pms) for i in bits(chosen)):
                ans.add(frozenset(triples[i] for i in bits(chosen)))
            return
        choices = min((pms[j] & available for j in bits(uncovered)), key=int.bit_count)
        for i in bits(choices):
            dfs(chosen | (1 << i), available & ~conflict[i], uncovered & ~cover[i])
    dfs(0, (1 << len(triples))-1, (1 << len(ps))-1)
    return ans, len(ps), len(seen)


def single(donors):
    initial = rows(1+len(donors))
    target_tokens = [(j, 3*j+t) for j,d in enumerate(donors,1) for t in range(d)]
    target = mask(y for _,y in target_tokens)
    required = set(initial+(target,))
    paths = []
    for ys in permutations(target_tokens):
        for xs in permutations(range(3)):
            state = initial
            conditions = set()
            for (j,y),x in zip(ys,xs):
                state, additions = swap(state,0,j,x,y)
                conditions.update(additions)
            assert state[0] == target
            paths.append(frozenset(conditions-required))
    ans,p,n = minimal_blockers(paths)
    expected = ({frozenset(mask((x,3*j+1,3*j+2)) for j in range(1,4))
                 for x in range(3)} if donors == (1,1,1) else set())
    assert ans == expected, (donors,ans,expected)
    print("single",donors,"paths",p,"nodes",n,"minimal blockers",len(ans))


def pair(flag, overlap):
    # Row 0 has bad token 0; row 1 has bad token 3; token 0 targets row 1.
    # flag=0: row 1 sends no target-0 token; flag=1: sends nonbad token 4;
    # flag=2: sends bad token 3. overlap counts common external donors.
    m = 7-int(flag>0)-overlap
    initial = rows(m)
    ds0 = list(range(2,5-int(flag>0)))
    ds1 = ds0[:overlap]+list(range(2+len(ds0),m))
    y0 = mask(([4 if flag==1 else 3] if flag else [])+[3*j for j in ds0])
    y1 = mask([0]+[3*j+int(j in ds0) for j in ds1])
    target = (y0,y1)
    assert not y0&y1 and y0.bit_count()==y1.bit_count()==3
    required = set(initial+target)
    forced = {(initial[y//3] ^ (1 << y)) | (1 << (3*a))
              for a in range(2) for y in bits(target[a])}
    assert len(forced)==6 and not forced&required
    assert all((a&b).bit_count()<=1 for a,b in combinations(forced,2))
    paths = set()
    count = 0
    def rec(state, conditions, steps):
        nonlocal count
        if state[:2]==target:
            count += 1
            paths.add(frozenset(t for t in conditions-required
                                if all((t&f).bit_count()<=1 for f in forced)))
            return
        if steps==6:
            return
        for i in range(2):
            for y in bits(target[i]&~state[i]):
                j = next(j for j,row in enumerate(state) if row>>y&1)
                for x in bits(state[i]&~target[i]):
                    new,added=swap(state,i,j,x,y)
                    if not added&forced:
                        rec(new,conditions|added,steps+1)
    rec(initial,frozenset(),0)
    ans,p,n=minimal_blockers(paths)
    assert not ans,(flag,overlap,ans)
    print("pair",flag,overlap,"rows",m,"terminal paths",count,"minimal paths",p,"nodes",n)


if __name__ == "__main__":
    for d in ((3,), (2,1), (1,1,1)):
        single(d)
    for flag in range(3):
        for overlap in range(3):
            pair(flag,overlap)
    print("PASS: three single-row and nine all-hard two-row types")
