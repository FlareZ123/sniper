#!/usr/bin/env python3
"""Exact bounded diagnostic for the three-exception transfer theorem.
Enumerate all strict E triples and divisor multisets of length <=4, C<=bound.
Cyclotomic regularity via gcds of all nonempty subsets of E. C2 via
integer reachability. Expand the entire quotient, not just its midpoint.
No finite computation is a premise of the analytic theorem.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement
from math import gcd, lcm
import argparse

def poly(C, W):
    n = len(W)*C-2*sum(W)
    assert n >= 0
    p = [1]+[0]*n
    for w in W:
        for i in range(w,n+1): p[i] += p[i-w]
        for i in range(n,C-w-1,-1): p[i] -= p[i-(C-w)]
    assert p == p[::-1]
    return p

def represented(weights, C):
    can = bytearray(C+1); can[0] = 1
    for w in weights:
        for t in range(w,C+1): can[t] |= can[t-w]
    return can

def main(bound):
    count=Counter(); samples={}
    for C in range(3,bound+1):
        E=[w for w in range(1,(C+1)//2) if C%w]
        D=[w for w in range(1,C//2+1) if C%w==0]
        Ds=[z for r in range(5) for z in combinations_with_replacement(D,r)]
        for ex in combinations_with_replacement(E,3):
            subs=[s for r in range(1,4) for s in combinations(range(3),r)]
            tests={}
            for s in subs:
                g=gcd(*(ex[i] for i in s))
                if C%g: tests[g]=sum(w%g==0 for w in ex)-sum((C-w)%g==0 for w in ex)
            tests={g:n for g,n in tests.items() if n>0}
            if any(not any((C-d)%g==0 for d in D) for g in tests): continue
            cans=[represented([ex[i] for i in s],C) for s in subs]
            for ds in Ds:
                if any(sum((C-d)%g==0 for d in ds)<n for g,n in tests.items()): continue
                count['regular']+=1
                W=ex+ds; nums=[C-w for w in W]
                counts=[sum(can[n] for n in nums) for can in cans]
                badpairs=[s for s,n in zip(subs,counts) if len(s)==2 and n<2]
                triplebad=counts[-1]<3
                lists=[tuple(i for i,n in enumerate(nums) if n%w==0) for w in ex]
                unique=(len(set(lists))==1 and len(lists[0])==1)
                if unique: assert lists[0][0]>=3
                if not badpairs and not triplebad: cls='C2'
                elif not badpairs: cls='minimal-triple'
                elif not unique:
                    s=badpairs[0]; a=next(i for i in range(3) if i not in s)
                    u=lists[s[0]][0]; assert lists[s[0]]==lists[s[1]]==(u,)
                    if u<3: cls='pair-internal-target'
                    elif any(j>=3 and j!=u for j in lists[a]): cls='pair-third-divisor-match'
                    else:
                        assert any(j in s for j in lists[a])
                        cls='pair-third-internal-match'
                else:
                    cls='unique-common-deficient-pair'
                    u=lists[0][0]; T=nums[u]
                    assert any(lcm(ex[i],ex[j])==T for i,j in badpairs)
                count[cls]+=1
                if cls!='unique-common-deficient-pair':
                    p=poly(C,W); assert min(p)>=0,(C,W,cls)
                    count['coefficients']+=len(p)
                    samples.setdefault(cls,(C,W))
    print(dict(sorted(count.items())))
    print('first examples:',samples)
if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--bound',type=int,default=65)
    main(ap.parse_args().bound)
