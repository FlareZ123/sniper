#!/usr/bin/env python3
"""Exact distribution of any length-two mesh pattern on separables.
Masks use bit 3*x+y, x position gap, y value gap, both zero-based.
Single-point masks use bit 2*x+y. No permutation enumeration in dp().
"""
from collections import Counter
from itertools import product
import argparse


def params(mask, target):
    # target 0 increasing, 1 decreasing; operation 0 direct, 1 skew.
    a = sum(1 << (2*x+y) for x,y in product(range(2),repeat=2)
            if mask >> (3*x+y+target) & 1)
    b = sum(1 << (2*x+y) for x,y in product(range(2),repeat=2)
            if mask >> (3*(x+1)+y+1-target) & 1)
    # Exterior corners for an internal marked point/pair in left/right child.
    return a,b,tuple(tuple(tuple(1-((m >> bit)&1) for bit in (q,p))
                          for m,q,p in [(a,3-e,e),(b,3-e,e),
                                        (mask,8-2*e,2*e)])
                     for e in (0,1))


def dp(mask, target, N):
    """Returns a list of Counters, exponent -> number, n=0..N (empty excluded)."""
    _,_,C = params(mask,target)
    whole = [Counter() for _ in range(N+1)]
    root = [[Counter() for _ in range(N+1)] for _ in range(2)]
    if N:
        whole[1][1,1,0] = 1
    for n in range(2,N+1):
        for e in (0,1):
            (al,ar),(bl,br),(cl,cr) = C[e]
            out = root[e][n]
            for i in range(1,n):
                L = whole[i] if i==1 else root[1-e][i]
                for (u,v,k),count in L.items():
                    for (s,t,h),mult in whole[n-i].items():
                        out[al*u+ar*s,bl*v+br*t,cl*k+cr*h+(u*t if e==target else 0)] += count*mult
        whole[n] = root[0][n] + root[1][n]
    result=[]
    for Cn in whole:
        c=Counter()
        for (_,_,k),count in Cn.items():
            c[k] += count
        result.append(c)
    return result


def permutations(N):
    """Independent generation through all splits with set deduplication."""
    seq=[set() for _ in range(N+1)]
    if N: seq[1].add((0,))
    for n in range(2,N+1):
        for i in range(1,n):
            for a,b in product(seq[i],seq[n-i]):
                seq[n].add(a+tuple(x+i for x in b))
                seq[n].add(tuple(x+n-i for x in a)+b)
    return seq


def pair_hist(p):
    """Independent occupied-cell masks of all marked pairs."""
    ans=[Counter(),Counter()]
    for i in range(len(p)):
        for j in range(i+1,len(p)):
            lo,hi=sorted((p[i],p[j])); mask=0
            for k,v in enumerate(p):
                if k not in (i,j):
                    x=(k>i)+(k>j); y=(v>lo)+(v>hi)
                    mask |= 1<<(3*x+y)
            ans[p[i]>p[j]][mask]+=1
    return ans


def validate(N=7):
    perms=permutations(N)
    allhist=[list(map(pair_hist,P)) for P in perms]
    cases=0
    for mask in range(512):
        for target in (0,1):
            got=dp(mask,target,N)
            for n in range(1,N+1):
                want=Counter(sum(c for m,c in hist[target].items() if not (m & mask)) for hist in allhist[n])
                assert want==got[n],(mask,target,n,want,got[n])
                cases+=1
    print(f'{cases} exact distributions verified; sizes {[len(P) for P in perms[1:]]}')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check',type=int)
    parser.add_argument('--mask',type=int,default=0)
    parser.add_argument('--descending',action='store_true')
    parser.add_argument('-n',type=int,default=10)
    args=parser.parse_args()
    if args.check is not None: validate(args.check)
    else:
        for n,c in enumerate(dp(args.mask,int(args.descending),args.n)):
            if n: print(n, sorted(c.items()))
