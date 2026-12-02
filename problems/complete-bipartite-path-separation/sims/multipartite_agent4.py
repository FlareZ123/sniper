"""Exact small-cube oracle and constructive checks for multipartite vertex separation."""
from itertools import combinations
from random import Random


def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    for a in range(min(n, n if cap is None else cap), 0, -1):
        for p in partitions(n-a, a):
            yield (a,) + p


def feasible(parts, k, e):
    n, b = sum(parts), max(parts)
    if n > 2**k-e:
        return False
    if 2*b <= n:
        return True
    weights = sorted(x.bit_count() for x in range(e, 2**k))
    d = sum(weights[:b]) - sum(weights[-(n-b):])
    return d <= (0 if k >= 2 and n == 2**k-e else k)


def balanced(parts, k, e):
    n = sum(parts)
    assert 2*max(parts) <= n and n <= 2**k-e
    full = 2**k-1
    pairs = [(x,full^x) for x in range(2**(k-1))
             if x != 0 or (not e and n % 2 == 0)]
    pairs = iter(pairs)
    groups = [[] for _ in parts]
    odd = []
    for i,a in enumerate(parts):
        for _ in range(a//2):
            groups[i].extend(next(pairs))
        if a % 2:
            odd.append(i)
    if n % 2:
        groups[odd.pop()].append(full)
    for i,j in zip(odd[::2],odd[1::2]):
        u,v = next(pairs)
        groups[i].append(u); groups[j].append(v)
    return groups


def trees(parts,k,e):
    n = sum(parts)
    assert n <= 2**k-e
    groups = [[] for _ in parts]
    full = 2**k-1
    if 1 in parts:
        groups[parts.index(1)].append(full)
    else:
        assert len(parts) >= 2
        pairs = [(x,full^x) for x in range(2**(k-1)) if not e or x]
        for i in range(2):
            groups[i].extend(pairs[i])
    used = {x for g in groups for x in g}
    spare = (x for x in range(e,2**k) if x not in used)
    for a,g in zip(parts,groups):
        g.extend(next(spare) for _ in range(a-len(g)))
    return groups


def path_order(counts):
    counts = list(counts)
    m = sum(counts)
    if not m: return []
    assert max(counts) <= (m+1)//2
    if m == 1: return [counts.index(1)]
    i,j = sorted(range(len(counts)), key=lambda a: counts[a],reverse=True)[:2]
    assert counts[j] > 0
    counts[i] -= 1; counts[j] -= 1
    rest = path_order(counts)
    if rest and rest[0] == j: i,j = j,i
    return [i,j]+rest


def check(groups,parts,k,e,mode):
    flat = [x for g in groups for x in g]
    assert list(map(len,groups)) == list(parts)
    assert len(set(flat)) == len(flat) and all(e<=x<2**k for x in flat)
    for i in range(k):
        c = [sum(x>>i&1 for x in g) for g in groups]
        if mode=='path':
            p = path_order(c)
            assert all(p[j]!=p[j+1] for j in range(len(p)-1))
            assert all(p.count(j)==v for j,v in enumerate(c))
        else:
            assert sum(c)<=1 or sum(x>0 for x in c)>=2


def brute(parts,k,e):
    """Independent exact enumeration of all part-wise disjoint label families."""
    def rec(p,remaining,groups):
        if not p:
            return all(2*max(c)<=sum(c)+1 for c in zip(*groups))
        for selected in combinations(remaining,p[0]):
            s=set(selected)
            counts=[sum(x>>i&1 for x in s) for i in range(k)]
            if rec(p[1:],tuple(x for x in remaining if x not in s),groups+[counts]):
                return True
        return False
    return rec(parts,tuple(range(e,2**k)),[])


def main():
    tiny=path_cases=tree_cases=0
    for k in range(1,4):
        for e in (0,1):
            for n in range(2,2**k-e+1):
                for p in partitions(n):
                    if len(p)<2: continue
                    assert brute(p,k,e)==feasible(p,k,e),(p,k,e)
                    tiny+=1
    def test(p,k,e):
        nonlocal path_cases,tree_cases
        if 2*max(p)<=sum(p):
            check(balanced(p,k,e),p,k,e,'path');path_cases+=1
        check(trees(p,k,e),p,k,e,'tree');tree_cases+=1
    for n in range(2,31):
        for p in partitions(n):
            if len(p)<2:continue
            for e in (0,1):
                k=(n+e-1).bit_length()
                test(p,k,e);test(p,k+1,e)
    rng=Random(20261202)
    for _ in range(1000):
        n=rng.randrange(2,300)
        cuts=[0]+sorted(rng.sample(range(1,n),rng.randint(1,min(n-1,20))))+[n]
        p=tuple(sorted((b-a for a,b in zip(cuts,cuts[1:])),reverse=True))
        for e in (0,1):test(p,(n+e-1).bit_length(),e)
    print(f'{tiny} exact tiny-cube comparisons; {path_cases} constructive balanced-path cases; {tree_cases} tree cases: PASS')

if __name__=='__main__':main()
