#!/usr/bin/env python3
"""Exact diagnostics for sharp diagonal stability and the private-chain correction.
No external dependencies. Python 3.11+. The proof is combinatorial; finite tests
compare independent max insertion and support interpolation with the closed formula.
"""
from itertools import permutations, product, combinations
from math import comb, prod


def gaps(w, k):
    first = [w.index(a) for a in range(k)]
    last = [len(w)-1-w[::-1].index(a) for a in range(k)]
    return [sum(1<<a for a in range(k) if first[a] < j <= last[a])
            for j in range(len(w)+1)]


def inflate(w, a, ins):
    out = []
    for i, t in enumerate(w):
        out.extend([a]*ins.get(i, 0)); out.append(t)
    out.extend([a]*ins.get(len(w), 0))
    return tuple(out)


def compositions(n, k):
    if k == 1:
        yield (n,); return
    for a in range(n+1):
        for b in compositions(n-a, k-1):
            yield (a,)+b


def regular_words(k, m):
    if k == 0:
        yield (); return
    for w in regular_words(k-1, m):
        masks = gaps(w, k-1)
        z = [i for i, g in enumerate(masks) if not g]
        active = [(i,g) for i,g in enumerate(masks) if g]
        def pick(j, used, chosen):
            for x in compositions(m-len(chosen), len(z)):
                yield inflate(w,k-1,{**dict(zip(z,x)), **dict.fromkeys(chosen,1)})
            if len(chosen) == m:
                return
            for u in range(j, len(active)):
                i,g=active[u]
                if not g&used:
                    yield from pick(u+1,used|g,chosen+[i])
        yield from pick(0,0,[])


def count_insert(w, a, b):
    """Independent exact count of ways to insert b copies of new largest a."""
    masks=gaps(w,a)
    q=masks.count(0)
    dp={(0,0):1}
    for mask in masks:
        if not mask:
            continue
        for (u,s),v in list(dp.items()):
            if s<b and not u&mask:
                key=(u|mask,s+1)
                dp[key]=dp.get(key,0)+v
    return sum(v*comb(b-s+q-1,q-1) for (u,s),v in dp.items())


def support_difference(w, n, b, S, zeros):
    """Exact A=n value minus polynomial value in A at n, for selected S.
    For each nonempty free support E, measure the B insertion count at t=|E|
    and t=|E|+1, interpolate its affine continuation at t=0, and multiply by
    signed composition polynomial binom(-1,|E|-1)."""
    base=dict.fromkeys(S,1)
    actual=count_insert(inflate(w,n,base),n+1,b)
    if len(zeros)>20:
        raise ValueError('diagnostic supports are intended for small cases')
    continuation=0
    for r in range(1,len(zeros)+1):
        for E in combinations(zeros,r):
            ins={**base, **dict.fromkeys(E,1)}
            g0=count_insert(inflate(w,n,ins),n+1,b)
            ins[E[0]]=2
            g1=count_insert(inflate(w,n,ins),n+1,b)
            continuation+=(-1)**(r-1)*(g0-r*(g1-g0))
    return actual-continuation


def chain_correction(w,n,b):
    masks=gaps(w,n)
    zeros=[i for i,g in enumerate(masks) if not g]
    private=[[i for i,g in enumerate(masks) if g==1<<a] for a in range(n)]
    if any(not p for p in private):
        return 0,0,0
    connected=len(zeros)==2
    order=sorted(range(n),key=lambda a:w.index(a))
    p=[len(private[a]) for a in order]
    gamma=0 if n==2 else w.index(order[-1])-(len(w)-1-w[::-1].index(order[0]))+n-2
    factor=gamma*(b-2)-(b-1)
    predicted=(comb(p[0]+1,2)*comb(p[-1]+1,2)*
               prod(p[1:-1])*factor) if connected else 0
    return predicted, int(connected), prod(p)


def weights(m):
    # Middle vertex weight (private gaps), endpoint weight (fringe sum),
    # and weighted first moment of one incident extra-overlap variable.
    return [m-1,comb(m,2),comb(m+1,3)], [comb(m,2),comb(m+1,3)], [0,comb(m,3),comb(m+1,4)]


def permutation_formula(n,m,b):
    s,e,h=weights(m)
    if n==2:
        return -2*(b-1)*e[0]*e[1]
    out=0
    for P in permutations(range(n)):
        d=[sum(P[j]>P[i] for j in (i-1,i+1) if 0<=j<n) for i in range(n)]
        z=[e[d[0]]]+[s[x] for x in d[1:-1]]+[e[d[-1]]]
        W=prod(z)
        X=(W//z[1])*h[d[1]] if P[1]<P[0] else 0
        Y=(W//z[-2])*h[d[-2]] if P[-2]<P[-1] else 0
        out+=((b-2)*((m+1)*(n-2)-1)-(b-1))*W-(b-2)*(X+Y)
    return out


def rank_dp_formula(n,m,b):
    """Append standardized last rank, retaining previous ascent and first moment.
    Prefix/suffix summation gives O(n^2) arithmetic (O(n) storage)."""
    s,e,h=weights(m)
    if n==2:
        return -2*(b-1)*e[0]*e[1]
    # state (last rank r=1..j, last direction plus=1): (weight, x+y moment)
    D={(1,0):(e[0],0),(2,1):(e[1],0)}
    for j in range(2,n):
        # middle vertex at position j (1 based); x occurs when j=2 and
        # previous edge is down; y when j=n-1 and next edge is up.
        prefix=[[(0,0)] for _ in range(2)]
        for d in range(2):
            for r in range(1,j+1):
                a,c=prefix[d][-1]; u,v=D.get((r,d),(0,0)); prefix[d].append((a+u,c+v))
        N={}
        for rp in range(1,j+2):
            for t in range(2):
                W=M=0
                for d in range(2):
                    # up iff appended rank rp exceeds old rank r.
                    if t:
                        U,V=prefix[d][min(j,rp-1)]
                    else:
                        a,c=prefix[d][-1]; u,v=prefix[d][min(j,rp-1)];U,V=a-u,c-v
                    di=(1-d)+t
                    mult=int(j==2 and d==0)+int(j==n-1 and t==1)
                    W+=U*s[di]; M+=V*s[di]+mult*U*h[di]
                N[rp,t]=W,M
        D=N
    W=sum(u*e[1-d] for (r,d),(u,v) in D.items())
    M=sum(v*e[1-d] for (r,d),(u,v) in D.items())
    return ((b-2)*((m+1)*(n-2)-1)-(b-1))*W-(b-2)*M


def main():
    for n,m,b in [(2,2,2),(2,3,3),(3,3,3),(3,4,5),(4,4,4)]:
        allwords=connected=selections=0; total=0; interpolation=0
        # Independent literal maximum insertion for small n. Test support
        # interpolation on all private systems for n<=3, and a deterministic
        # sample for n=4 (all chains' closed contribution checked).
        for w in regular_words(n,m):
            allwords+=1
            pred,cn,num=chain_correction(w,n,b)
            connected+=cn; total+=pred; selections+=num
            if not num:
                continue
            if n<=3 or allwords%197==0:
                masks=gaps(w,n)
                zeros=[i for i,g in enumerate(masks) if g==0]
                private=[[i for i,g in enumerate(masks) if g==1<<a] for a in range(n)]
                exact=sum(support_difference(w,n,b,S,zeros) for S in product(*private))
                assert exact==pred,(w,exact,pred)
                interpolation+=num
        assert total==permutation_formula(n,m,b)==rank_dp_formula(n,m,b),(n,m,b,total)
        print(f'n={n} m={m} b={b} words={allwords} connected={connected} private_selections={selections} interpolation={interpolation} delta={total}',flush=True)
    for n in range(2,9):
        d=rank_dp_formula(n,n,n)
        assert d==permutation_formula(n,n,n)
        assert d<0 if n==2 else d>0
        print(f'diagonal n={n}: delta={d}',flush=True)
    print('PASS: independent literal max insertion, support interpolation, weighted permutation sum and quadratic rank DP')

if __name__=='__main__':
    main()
