#!/usr/bin/env python3
"""Exact small-case check of surplus endpoint and sharp blocked-set theorem.
No external dependencies. All integers and exhaustive enumerations.
"""
from bisect import bisect_left
from collections import Counter
from itertools import accumulate, combinations, product


def run(word, available):
    free = list(available)
    mask = 0
    for i, x in enumerate(word):
        j = bisect_left(free, x)
        if j < len(free):
            v = free.pop(j)
            if v == x:
                mask |= 1 << i
    return mask, free


def reverse_complement(mask, n):
    return ((1 << n) - 1) ^ sum(((mask >> i) & 1) << (n - 1 - i) for i in range(n))


def valid(word, u, r):
    return all(x <= u[r - 1 + i] for i, x in enumerate(sorted(word)))


def literal_counts(n, r, y):
    u = tuple(accumulate(y))
    U = u[-1]
    words = [w for w in product(range(1, U+1), repeat=n) if valid(w,u,r)]
    f = Counter(run(w,u)[0] for w in words)
    good = bad = tests = 0
    for B in combinations(range(1,U+1),r):
        avail = sorted(set(range(1,U+1))-set(B))
        a = Counter(reverse_complement(run(w,avail)[0],n) for w in words)
        predicted = max(B) <= u[r-1]
        assert (f == a) == predicted, (n,r,y,B,f,a)
        if predicted:
            good += 1
        else:
            assert a[(1<<n)-1] < f[(1<<n)-1], (n,r,y,B)
            bad += 1
        tests += len(words)
    return good,bad,tests


def pointer_transform(word, I, m, roots):
    p = list(word)
    ptr = {}
    for i in reversed(I):
        _,free = run(p[:i]+p[i+1:],range(1,m+1))
        k=max(free)
        assert len(free)==len(roots)
        _,s=run(p[:i],range(1,m+1))
        d=[x for x in s if x<=k]
        e=[j for j in range(i+1,len(p)) if p[j]<=k]+list(range(len(p),len(p)+len(roots)))
        assert len(d)==len(e)
        j=e[d.index(p[i])]
        ptr[i]=j
        p[i]=p[j] if j<len(p) else roots[j-len(p)]
    return tuple(p),ptr


def pointer_inverse(word, ptr, m, roots):
    p=list(word)
    for i,j in sorted(ptr.items()):
        _,free=run(p[:i]+p[i+1:],range(1,m+1))
        k=max(free)
        _,s=run(p[:i],range(1,m+1))
        d=[x for x in s if x<=k]
        e=[j for j in range(i+1,len(p)) if p[j]<=k]+list(range(len(p),len(p)+len(roots)))
        p[i]=d[e.index(j)]
    return tuple(p)


def test_pointer(n,r):
    m=n+r-1
    pfs=[p for p in product(range(1,m+1),repeat=n) if valid(p,tuple(range(1,m+1)),r)]
    roots=tuple(range(1,r+1))
    seen=set()
    for p in pfs:
        lucky,_=run(p,range(1,m+1))
        for mask in range(1<<n):
            if mask&~lucky:continue
            I=[i for i in range(n) if mask>>i&1]
            q,ptr=pointer_transform(p,I,m,roots)
            assert valid(q,tuple(range(1,m+1)),r)
            assert all(p[i]==q[i] for i in range(n) if i not in I)
            assert all((j>i and q[i]==q[j]) if j<n else q[i]==roots[j-n] for i,j in ptr.items())
            assert pointer_inverse(q,ptr,m,roots)==p
            key=(q,tuple(sorted(ptr.items())))
            assert key not in seen
            seen.add(key)
    expected=0
    for q in pfs:
        ways=1
        for i in range(n):
            ways*=1+sum(q[i]==q[j] for j in range(i+1,n))+roots.count(q[i])
        expected+=ways
    assert len(seen)==expected
    return expected


def main():
    totals=[0,0,0]; vectors=0
    for n in range(1,5):
        for r in range(1,4):
            m=n+r-1
            for y in product((1,2),repeat=m):
                if sum(y)**n * len(list(combinations(range(sum(y)),r))) > 350_000: continue
                c=literal_counts(n,r,y)
                totals=[a+b for a,b in zip(totals,c)]; vectors+=1
    # Include block lengths >2 and nonconsecutive initial blocked sets.
    for n,r,y in [(3,2,(4,1,2,1)),(2,3,(1,1,5,2)),(4,1,(3,1,2,1)),(3,3,(3,3,1,1,1))]:
        c=literal_counts(n,r,y)
        totals=[a+b for a,b in zip(totals,c)]; vectors+=1
    total_ptr=sum(test_pointer(n,r) for n in range(1,5) for r in range(1,4))
    print(f'PASS vectors={vectors}, admissible B={totals[0]}, forbidden B={totals[1]}, literal word/B evaluations={totals[2]}, pointer fibres={total_ptr}')

if __name__=='__main__':main()
