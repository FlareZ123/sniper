"""Finite diagnostics for the weighted-pattern compression theorem (no proof premise)."""
from itertools import combinations
from random import Random


def closure(n, mask):
    lt = [0]*n
    for z, (i,j) in enumerate(combinations(range(n), 2)):
        if mask >> z & 1:
            lt[i] |= 1 << j
    for i in reversed(range(n)):
        for j in range(i+1,n):
            if lt[i] >> j & 1:
                lt[i] |= lt[j]
    return tuple(lt)


def partition(n, less):
    """Minimum chain partition via a maximum bipartite matching."""
    pred = [-1]*n
    def augment(i, seen):
        for j in range(n):
            if less(i,j) and j not in seen:
                seen.add(j)
                if pred[j] < 0 or augment(pred[j], seen):
                    pred[j] = i
                    return True
        return False
    for i in range(n):
        augment(i, set())
    succ = {i:j for j,i in enumerate(pred) if i >= 0}
    out = []
    for i in range(n):
        if pred[i] < 0:
            c = [i]
            while c[-1] in succ:
                c.append(succ[c[-1]])
            out.append(c)
    assert sorted(x for c in out for x in c) == list(range(n))
    return out


def packing(n, lt, N):
    chains = [sum(1<<i for i in c) for c in combinations(range(n),N)
              if all(lt[i]>>j&1 for i,j in combinations(c,2))]
    incompat = [sum(1<<j for j in range(n) if i==j or lt[i]>>j&1 or lt[j]>>i&1)
                for i in range(n)]
    bad = [0]*len(chains)
    for i,c in enumerate(chains):
        for j in range(n):
            if c>>j&1:
                bad[i] |= incompat[j]
    def go(start, excluded):
        return max([0]+[1+go(i+1,excluded|bad[i]) for i in range(start,len(chains))
                        if not chains[i]&excluded])
    return go(0,0)


def exercise(n, lt, rng):
    less = lambda i,j: bool(lt[i]>>j&1)
    chains = partition(n,less)
    w = len(chains)
    down = [(1<<i)|sum(1<<j for j in range(n) if less(j,i)) for i in range(n)]
    ideals = [I for I in range(1<<n) if all(not(I>>i&1) or down[i]&I==down[i] for i in range(n))]
    tests = 0
    for N in (2,3):
        k = packing(n,lt,N)
        b = w*(N-1)
        if not k:
            assert n <= b
            continue
        for stride in (1,2,3,4):
            S = [0,(1<<n)-1]+[down[c[j]] for c in chains for j in range(stride-1,len(c),stride)]
            by = {}
            for i in range(n):
                sig = sum(1<<j for j,I in enumerate(S) if I>>i&1)
                by[sig] = by.get(sig,0)|(1<<i)
            assert len(by) <= w*(len(S)-1)
            heavy = [p for p in by if by[p].bit_count()>b]
            groups = partition(len(heavy),lambda i,j: i!=j and heavy[i]&heavy[j]==heavy[j])
            assert len(groups)<=k
            groups += [[] for _ in range(k-len(groups))]
            masks = [sum(by[heavy[i]] for i in c) for c in groups]
            light = sum(v for p,v in by.items() if p not in heavy)
            masks[0] |= light
            assert sum(masks)==(1<<n)-1
            coords = {I:tuple((I&x).bit_count() for x in masks) for I in ideals}
            assert all(sum(coords[I])==I.bit_count() for I in ideals)
            for I in ideals:
                J = 0
                for T in S[2:]:
                    if T&I==T:
                        J |= T
                assert J&I==J and (I^J).bit_count()<=w*(stride-1)
            for I in ideals:
                for J in ideals:
                    d=(I^J).bit_count(); u,v=coords[I],coords[J]
                    D=d-sum(abs(x-y) for x,y in zip(u,v))
                    assert 0<=D<=2*light.bit_count()+4*w*(stride-1)
                    assert 2*sum(min(x,y)-z for x,y,z in zip(u,v,coords[I&J]))==D
                    assert 2*sum(z-max(x,y) for x,y,z in zip(u,v,coords[I|J]))==D
                    tests += 1
    return tests


def main():
    rng=Random(4712087)
    posets={(5,closure(5,mask)) for mask in range(1<<10)}
    posets.update((8,closure(8,rng.getrandbits(28))) for _ in range(200))
    pairs=sum(exercise(n,lt,rng) for n,lt in sorted(posets))
    print(f"PASS {len(posets)} finite posets; {pairs} ordered-pair compression/meet/join checks")

if __name__=='__main__':
    main()
