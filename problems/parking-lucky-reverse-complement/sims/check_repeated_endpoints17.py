#!/usr/bin/env python3
"""Exact independent diagnostics of repeated-endpoint classification, r=1.

Input endpoints are a sorted multiset of n positive positions. Distinct slots
at the same position contribute separate capacity to FHMS; AFM blocks beta.
Rank-code proof is unbounded; this script exhausts only stated small cases.
"""
from bisect import bisect_left
from collections import Counter
from itertools import combinations_with_replacement, product, permutations
from math import factorial, prod


def run(word, available):
    free = list(available)
    mask = 0
    for i, x in enumerate(word):
        j = bisect_left(free, x)
        if j < len(free):
            v = free.pop(j)
            if v == x:
                mask |= 1 << i
    return mask


def rc(mask, n):
    return ((1 << n)-1) ^ sum(((mask >> i)&1) << (n-1-i) for i in range(n))


def valid(w, u):
    return all(x <= y for x,y in zip(sorted(w),u))


def rank_code(p):
    seen = set()
    result = []
    for x in p:
        seen.add(x)
        result.append(sum(a <= x for a in seen))
    return tuple(result)


def rank_decode(v, multiset):
    c = Counter(multiset)
    out = []
    for k in reversed(v):
        labels = sorted(c)
        if k < 1 or k > len(labels):
            return None
        a = labels[k-1]
        out.append(a)
        c[a] -= 1
        if c[a] == 0:
            del c[a]
    return tuple(reversed(out)) if not c else None


def main():
    endpoint_cases = blocked_cases = repeated_cases = evaluations = 0
    positive_pass = repeated_pass = 0
    for n in range(1,7):
        for u in combinations_with_replacement(range(1,6),n):
            M = u[-1]
            if M**n * M > 70_000:
                continue
            endpoint_cases += 1
            words = [w for w in product(range(1,M+1), repeat=n) if valid(w,u)]
            f = Counter(run(w,u) for w in words)
            s = len(set(u))
            for beta in range(1,M+1):
                blocked_cases += 1
                evaluations += len(words)
                a = Counter(rc(run(w, [j for j in range(1,M+1) if j != beta]), n) for w in words)
                full_pred = (s == n and beta <= u[0]) or (beta == 1 and (u == (1,)*n or u == (1,)*(n-1)+(2,)))
                all_pred = beta <= u[0] and (s == n or u == (beta,)*n or u == (beta,)*(n-1)+(beta+1,))
                # n=1 with distinct endpoints is handled by the positive-block theorem.
                full = (a==f)
                extremal = a[(1<<n)-1] == f[(1<<n)-1]
                assert full == full_pred,(n,u,beta,f,a)
                assert extremal == all_pred,(n,u,beta,f,a)
                if beta<=u[0]: assert a[(1<<n)-1]>=f[(1<<n)-1]
                if s < n:
                    repeated_cases += 1
                    repeated_pass += full
                else:
                    positive_pass += full
    code_cases = strict_witnesses = codes = 0
    for n in range(1,9):
        # Enumerate multiplicity compositions; labels are 1..s.
        for cut in product((False,True),repeat=n-1):
            p = [1]
            for b in cut:
                p.append(p[-1]+int(b))
            s = p[-1]
            # Skip only costly permutation cases; still check analytic witness.
            mult = Counter(p)
            if 1<s<n and not (s==2 and mult[2]==1):
                j = next(j for j in range(1,s) if mult[j]<=n-s)
                c = mult[j]
                w = (1,)*(n-c-1)+(s,)+(j,)*c
                assert all(1<=x<=i for i,x in enumerate(w,1))
                assert valid(w,p)
                assert rank_decode(w,p) is None
                strict_witnesses += 1
            if factorial(n)>10000: continue
            code_cases += 1
            seen = set()
            for q in set(permutations(p)):
                v = rank_code(q)
                assert v not in seen and rank_decode(v,p)==q
                assert all(1<=a<=i and a<=b for i,(a,b) in enumerate(zip(v,q),1))
                assert valid(v,p)
                seen.add(v)
                codes += 1
            assert len(seen)==factorial(n)//prod(factorial(c) for c in mult.values())
    print(f'PASS endpoints={endpoint_cases}, blocked cases={blocked_cases}, repeated cases={repeated_cases}, evaluations={evaluations}, positive passes={positive_pass}, repeated passes={repeated_pass}, code multisets={code_cases}, codes={codes}, strict witnesses={strict_witnesses}')

if __name__=='__main__':
    main()
