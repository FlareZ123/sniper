"""Finite sanity checks for the exact peg fixed-point and parity-pair proofs.
Run with Python 3; no dependencies. The all-size proofs are in the manuscript.
"""
from itertools import permutations, product, combinations
from math import comb
from random import Random


def comps(n, k):
    if k == 0:
        if n == 0:
            yield ()
    elif k == 1:
        if n >= 1:
            yield (n,)
    else:
        for a in range(1, n-k+2):
            for b in comps(n-a, k-1):
                yield (a,) + b


def offsets(p, v):
    return [sum(v[j] for j in range(len(p)) if p[j] < p[i]) - sum(v[:i])
            for i in range(len(p))]


def inflate(p, signs, v):
    out = []
    for i, size in enumerate(v):
        start = 1 + sum(v[j] for j in range(len(p)) if p[j] < p[i])
        a = list(range(start, start+size))
        out.extend(a[::-1] if signs[i] == '-' else a)
    return tuple(out)


def fixed_per_block(p, signs, v):
    ds = offsets(p, v)
    return [int(abs(d) <= s-1 and (d+s) % 2 == 1) if sign == '-'
            else s * (d == 0) for d, s, sign in zip(ds, v, signs)]


def std(p):
    ranks = {x:i+1 for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)


def runs(p):
    result = []
    l = 0
    for i in range(1, len(p)+1):
        if i == len(p) or abs(p[i]-p[i-1]) != 1:
            result.append(p[l:i]); l = i
    return result


def check_blocks():
    count = selections = 0
    for k in range(1, 5):
        for p in permutations(range(k)):
            for choices in product((('+',2),('+',3),('-',2),('-',3),('.',1)), repeat=k):
                signs, v = zip(*choices)
                q = inflate(p, signs, v)
                actual = []
                off = 0
                for s in v:
                    actual.append(sum(q[j] == j+1 for j in range(off, off+s)))
                    off += s
                assert actual == fixed_per_block(p, signs, v)
                ds = offsets(p, v)
                for mask in range(1 << k):
                    S = [i for i in range(k) if mask >> i & 1]
                    if not all(actual[i] for i in S):
                        continue
                    assert all(p[i] < p[j] for i,j in zip(S,S[1:]))
                    # Prefix balances of the directed gap graph.
                    edges = []
                    for j in range(k):
                        if j not in S:
                            edges.append((sum(i<j for i in S),sum(p[i]<p[j] for i in S),v[j]))
                    for h,i in enumerate(S,1):
                        if signs[i] == '-':
                            a,b = (v[i]-1+ds[i])//2, (v[i]-1-ds[i])//2
                            assert a >= 0 and b >= 0 and a+b+1 == v[i] and a-b == ds[i]
                            edges.extend(((h-1,h,a),(h,h-1,b)))
                        else:
                            assert ds[i] == 0
                    assert all(sum(w*((q<t)-(p<t)) for p,q,w in edges)==0
                               for t in range(1,len(S)+1))
                    selections += 1
                count += 1
    return count, selections


def check_cyclotomic():
    checked = 0
    for m in range(2, 6):
        p = tuple(x for i in range(1,m) for x in (2*i+1,2*i)) + (1,)
        k = len(p)
        for n in range(k, k+7):
            actual = 0
            for v in comps(n,k):
                fp = fixed_per_block(p, '+'*k,v)
                assert not any(fp[i] for i in range(0,k,2))
                expected = all(v[i] != v[-1] for i in range(0,k-1,2))
                assert (not any(fp)) == expected
                actual += not any(fp)
                checked += 1
            pred = 0
            for j in range(m):
                r = 2*m-2-j
                # S_i and non-equal A_i lengths are positive free variables.
                term = sum(comb(n-(j+1)*a-1,r-1)
                           for a in range(1,n//(j+1)+1) if n-(j+1)*a >= r)
                pred += (-1)**j * comb(m-1,j)*term
            assert actual == pred, (m,n,actual,pred)
    return checked


def inversions(p,i,j):
    return (i-j)*(p[i]-p[j]) < 0


def check_deletion(p, U):
    B = [i for i in range(len(p)) if i not in U]
    K = []
    for i in U:
        groups = [g for g in K if inversions(p,i,g[0])]
        if len(groups)>1:
            return 0
        if groups:
            g=groups[0]
            if not all(inversions(p,i,j) for j in g):
                return 0
            if any(inversions(p,i,j) for h in K if h is not g for j in h):
                return 0
            g.append(i)
        else:
            if any(inversions(p,i,j) for g in K for j in g):
                return 0
            K.append([i])
    b = {i:sum(inversions(p,i,j) for j in B)%2 for i in U}
    if any(len({b[i] for i in g})!=1 for g in K):
        return 0
    if (len(B)+sum(b[g[0]] for g in K))%2 != 1:
        return 0
    # Verify original free blocks are distinct maximal runs, using length 3.
    v = [3 if i in U else 1 for i in range(len(p))]
    if sum(len(r)>=3 and r[0]>r[-1] for r in runs(inflate(p,'-'*len(p),v))) != len(U):
        # Counting long bounded-only runs could give a false positive; use labels below.
        pass
    def distinct_free(Q, V, free):
        # position starts in full inflation; all entries of a free block must belong to one run
        r = runs(inflate(Q,'-'*len(Q),V))
        ix = []
        for j,s in enumerate(r):
            ix.extend([j]*len(s))
        ids = [ix[sum(V[:i])] for i in free]
        return len(set(ids)) == len(free)
    if not distinct_free(p,v,U):
        return 0
    zero = [j for j in B if not any(inversions(p,i,j) for i in U)]
    deleted = set(zero)
    chosen = [g[0] for g in K]
    if len(zero)%2 == 0:
        eligible = [j for j in B if j not in deleted and
                    sum(inversions(p,i,j) for i in chosen)%2==0]
        assert eligible
        deleted.add(eligible[0])
    retained = [i for i in range(len(p)) if i not in deleted]
    q = std([p[i] for i in retained])
    U2 = [retained.index(i) for i in U]
    v2 = [3 if i in U else 1 for i in retained]
    assert distinct_free(q,v2,U2),(p,U,deleted,q)
    B2 = [j for j in B if j not in deleted]
    assert all(any(inversions(p,i,j) for i in U) for j in B2)
    assert (len(B2)+sum(sum(inversions(p,i,j) for j in B2) for i in chosen))%2==0
    # Explicit hierarchical lengths satisfying the chosen clique parity constraints.
    order = chosen+[i for i in U if i not in chosen]
    lengths = {i: 4**(len(U)-h+1) for h,i in enumerate(order)}
    # Scale to dominate all bounded entries, preserve parity.
    lengths = {i:2*(len(B2)+2)*s for i,s in lengths.items()}
    for i,g in zip(chosen,K):
        lengths[i] += sum(inversions(p,i,j) for j in B2)%2
    V = [lengths.get(i,1) for i in retained]
    assert sum(V)%2==0
    assert not any(fixed_per_block(q,'-'*len(q),V)),(p,U,deleted,V)
    return 1


def check_deletions():
    count=0
    for m in range(1,7):
        for p in permutations(range(m)):
            for mask in range(1,1<<m):
                U=[i for i in range(m) if mask>>i&1]
                count+=check_deletion(p,U)
    rng=Random(20261201)
    for _ in range(10000):
        m=rng.randrange(7,11); p=list(range(m)); rng.shuffle(p)
        U=[i for i in range(m) if rng.randrange(2)]
        if U: count+=check_deletion(p,U)
    return count


def main():
    a,b=check_blocks(); c=check_cyclotomic(); d=check_deletions()
    print(f'PASS: {a} peg fillings, {b} selected-fixed sets; {c} cyclotomic-template compositions; {d} deletion configurations.')

if __name__=='__main__': main()
