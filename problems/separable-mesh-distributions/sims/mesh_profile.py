#!/usr/bin/env python3
"""Exact interval-profile recurrences for fixed mesh patterns of any length.

Input permutation uses zero-based values. Mask bit (k+1)*i+j corresponds to
positional gap i and value gap j. Requires only the Python standard library;
SymPy is used only by the optional moment routines in mesh_moments.py.
"""
from collections import Counter
from itertools import product, permutations, combinations
from dataclasses import dataclass
import argparse,random
from mesh_dp import permutations as separables


def standardize(seq):
    p={v:i for i,v in enumerate(sorted(seq))}
    return tuple(p[v] for v in seq)


@dataclass(frozen=True)
class Profile:
    pattern: tuple
    shading: int
    intervals: tuple
    lengths: tuple
    root: int
    leaf: tuple
    # operations[e][i] = (keep_left, keep_right, ((left_id,right_id),...))
    operations: tuple


def profile(tau, mask):
    tau=tuple(tau);k=len(tau)
    if k==0 or sorted(tau)!=list(range(k)) or not 0<=mask<1<<((k+1)**2):
        raise ValueError('invalid pattern or mask')
    intervals=tuple((a,b) for a in range(k) for b in range(a+1,k+1)
                    if max(tau[a:b])-min(tau[a:b])==b-a-1)
    ids={I:j for j,I in enumerate(intervals)}
    lows={I:min(tau[I[0]:I[1]]) for I in intervals}
    def shade(i,j):return (mask>>((k+1)*i+j))&1
    ops=[]
    for e in (0,1):
        rows=[]
        for a,b in intervals:
            lo=lows[a,b];hi=lo+b-a
            l=1-shade(b,lo if e else hi)
            r=1-shade(a,hi if e else lo)
            pairs=[]
            for c in range(a+1,b):
                I,J=(a,c),(c,b)
                if I not in ids or J not in ids:continue
                if ((lows[I]>lows[J]) if e else (lows[I]<lows[J])):
                    pairs.append((ids[I],ids[J]))
            rows.append((l,r,tuple(pairs)))
        ops.append(tuple(rows))
    lengths=tuple(b-a for a,b in intervals)
    return Profile(tau,mask,intervals,lengths,ids[0,k],tuple(int(n==1) for n in lengths),tuple(ops))


def combine(P, e, L, R, cap=None):
    out=tuple(a*L[i]+b*R[i]+sum(L[j]*R[h] for j,h in pairs)
              for i,(a,b,pairs) in enumerate(P.operations[e]))
    return out if cap is None else tuple(min(cap,k) for k in out)


def histogram(P,N,cap=None):
    if cap is not None and cap<1:raise ValueError('positive saturation cap required')
    whole=[Counter() for n in range(N+1)]
    roots=[[Counter() for n in range(N+1)] for e in (0,1)]
    if N:whole[1][P.leaf]=1
    for n in range(2,N+1):
        for e in (0,1):
            out=roots[e][n]
            for j in range(1,n):
                left=whole[j] if j==1 else roots[1-e][j]
                for L,a in left.items():
                    for R,b in whole[n-j].items():
                        out[combine(P,e,L,R,cap)]+=a*b
        whole[n]=roots[0][n]+roots[1][n]
    result=[]
    for C in whole:
        h=Counter()
        for v,c in C.items():h[v[P.root]]+=c
        result.append(h)
    return result


def direct_count(p,tau,mask):
    n=len(p);k=len(tau);out=0
    for idx in combinations(range(n),k):
        vals=tuple(p[i] for i in idx)
        if standardize(vals)!=tau:continue
        sel=set(idx)
        if all(not ((mask>>((k+1)*sum(j>i for i in idx)+sum(v>a for a in vals)))&1)
               for j,v in enumerate(p) if j not in sel):out+=1
    return out


def direct_profile(p,P):
    ans=[];k=len(P.pattern)
    for a,b in P.intervals:
        lo=min(P.pattern[a:b]);m=b-a
        submask=sum(1<<((m+1)*i+j) for i,j in product(range(m+1),repeat=2)
                    if P.shading>>((k+1)*(i+a)+j+lo)&1)
        ans.append(direct_count(p,standardize(P.pattern[a:b]),submask))
    return tuple(ans)


def decomp_profile(p,P):
    if len(p)==1:return P.leaf
    n=len(p)
    for j in range(1,n):
        if set(p[:j])==set(range(j)):
            return combine(P,0,decomp_profile(standardize(p[:j]),P),decomp_profile(standardize(p[j:]),P))
        if set(p[:j])==set(range(n-j,n)):
            return combine(P,1,decomp_profile(standardize(p[:j]),P),decomp_profile(standardize(p[j:]),P))
    raise ValueError('not separable')


def validate(N=6,trials=300,seed=14142026):
    rng=random.Random(seed)
    ps=separables(N)
    patterns=[(tau,mask) for k in (1,2) for tau in permutations(range(k)) for mask in range(1<<((k+1)**2))]
    for _ in range(trials):
        k=rng.randrange(3, min(N,5)+1)
        tau=list(range(k));rng.shuffle(tau)
        patterns.append((tuple(tau),rng.randrange(1<<((k+1)**2))))
    checks=0;hist_checks=0
    for tau,m in patterns:
        P=profile(tau,m)
        # profile-level checker independent of histogram recursion
        for n in range(1,N+1):
            p=rng.choice(sorted(ps[n]))
            assert decomp_profile(p,P)==direct_profile(p,P),(p,tau,m)
            checks+=1
        h=histogram(P,N)
        cap=rng.randrange(1,4)
        s=histogram(P,N,cap)
        for n in range(1,N+1):
            want=Counter(direct_count(p,tau,m) for p in ps[n])
            assert want==h[n],(tau,m,n,want,h[n])
            capped=Counter()
            for k,c in want.items():capped[min(cap,k)]+=c
            assert capped==s[n],(tau,m,n,cap)
            hist_checks+=1
    print(f'{len(patterns)} patterns; {checks} exact profile comparisons; {hist_checks} exact and saturated histogram pairs through n={N}; seed={seed}')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check',type=int)
    parser.add_argument('--trials',type=int,default=300)
    parser.add_argument('--pattern',default='123',help='one-based single-digit values')
    parser.add_argument('--mask',type=int,default=0)
    parser.add_argument('-n',type=int,default=7)
    args=parser.parse_args()
    if args.check is not None:validate(args.check,args.trials)
    else:
        P=profile(tuple(int(v)-1 for v in args.pattern),args.mask)
        for n,h in enumerate(histogram(P,args.n)):
            if n:print(n,sorted(h.items()))
