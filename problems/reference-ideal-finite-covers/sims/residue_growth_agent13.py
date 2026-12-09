"""Exact small-poset diagnostics for residue-sublattice growth (Agent 13).
No computational premise occurs in the analytic proof. Python 3 standard library.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial
from random import Random


def ideals(le, chains):
    n = len(le)
    prefix = [[0] + [sum(1 << v for v in c[:j]) for j in range(1, len(c)+1)] for c in chains]
    down = [sum(1 << i for i in range(n) if le[i][j]) for j in range(n)]
    ans = []
    for x in product(*(range(len(c)+1) for c in chains)):
        I = sum(p[t] for p,t in zip(prefix,x))
        if all(not (I >> j & 1) or down[j] & ~I == 0 for j in range(n)):
            ans.append((x,I))
    return ans


def thick_rank(le, N, w):
    n = len(le)
    candidates = []
    inc = [sum(1 << j for j in range(n) if not le[i][j] and not le[j][i]) for i in range(n)]
    for a in combinations(range(n),N):
        if all(le[i][j] or le[j][i] for i,j in combinations(a,2)):
            mask = sum(1 << i for i in a)
            common = (1 << n)-1
            for i in a: common &= inc[i]
            candidates.append((mask,common))
    def go(start, avail, left):
        if not left: return True
        if avail.bit_count() < N*left: return False
        for i in range(start,len(candidates)):
            mask, common = candidates[i]
            if mask & avail == mask and go(i+1, avail & common, left-1): return True
        return False
    return next(k for k in range(min(w,n//N),-1,-1) if go(0,(1<<n)-1,k))


def chain_partition(supports):
    """Strict implication order: larger support means lower block."""
    m = len(supports)
    succ = [[j for j in range(m) if i != j and supports[j] & ~supports[i] == 0] for i in range(m)]
    right = [-1]*m
    def aug(i,seen):
        for j in succ[i]:
            if j in seen: continue
            seen.add(j)
            if right[j] < 0 or aug(right[j],seen):
                right[j] = i
                return True
        return False
    for i in range(m): aug(i,set())
    nxt = {i:j for j,i in enumerate(right) if i>=0}
    paths = []
    for i in range(m):
        if right[i] >= 0: continue
        p = [i]
        while p[-1] in nxt: p.append(nxt[p[-1]])
        paths.append(p)
    assert sum(map(len,paths)) == m
    return paths


def check(le,chains,N):
    w = len(chains); n = len(le); L = ideals(le,chains)
    k = thick_rank(le,N,w)
    classes = defaultdict(list)
    for x,I in L: classes[tuple(t%N for t in x)].append((x,I))
    pair_count=block_count=0
    for res,grp in classes.items():
        members=grp
        allmask=(1<<len(members))-1
        blocks={}
        for a in range(n):
            s=sum(1<<j for j,(_,I) in enumerate(members) if I>>a&1)
            if s not in (0,allmask): blocks[s]=blocks.get(s,0)|(1<<a)
        supports=list(blocks); masks=list(blocks.values())
        for mask in masks:
            assert all((mask & sum(1<<a for a in c)).bit_count()%N==0 for c in chains)
            assert mask.bit_count()%N==0
            # A class pair differing by exactly this block really exists.
            assert any(I^J==mask for _,I in members for _,J in members)
        block_count+=len(masks)
        paths=chain_partition(supports)
        assert len(paths)<=k
        color=[sum(masks[i] for i in p) for p in paths]+[0]*(k-len(paths))
        if not k:
            assert len(members)==1
            continue
        color[0]|=((1<<n)-1)^sum(color)
        def F(I): return tuple((I&c).bit_count() for c in color)
        for x,I in members:
            fi=F(I)
            assert sum(fi)==I.bit_count()
            for y,J in members:
                fj=F(J)
                assert sum(abs(a-b) for a,b in zip(fi,fj))==(I^J).bit_count()
                assert all((a-b)%N==0 for a,b in zip(fi,fj))
                assert F(I&J)==tuple(min(a,b) for a,b in zip(fi,fj))
                assert F(I|J)==tuple(max(a,b) for a,b in zip(fi,fj))
                pair_count+=1
        for _,O in L:
            fo=F(O)
            for _,I in members:
                assert sum(abs(a-b) for a,b in zip(fo,F(I)))<=(I^O).bit_count()
    if not k:
        assert len(L)<=N**w
    else:
        vk=Fraction(comb(2*k-2,k-1),2**(k-1)*factorial(k-1))
        for _,O in L:
            ball=[0]*(n+1); up=[0]*(n+1); slices=defaultdict(lambda:[0]*(n+1))
            for _,I in L:
                d=(I^O).bit_count()
                ball[d]+=1
                if O&~I==0: up[d]+=1
                slices[I.bit_count()-O.bit_count()][d]+=1
            for R in range(n+1):
                if R:
                    ball[R]+=ball[R-1]; up[R]+=up[R-1]
                    for arr in slices.values(): arr[R]+=arr[R-1]
                assert ball[R]<=Fraction(2**k*N**(w-k),factorial(k))*(Fraction(R)+Fraction(k*N,2))**k
                assert up[R]<=N**w*comb(R//N+k,k)
                for arr in slices.values():
                    assert arr[R]<=N**(w-k)*vk*(R+(k-1)*N)**(k-1) if k>1 else arr[R]<=N**(w-1)
    return len(L),len(classes),block_count,pair_count


def random_poset(rng,w,n):
    # A random linear extension 0,...,n-1 and a specified w-chain cover.
    labels=list(range(w))+[rng.randrange(w) for _ in range(n-w)]
    rng.shuffle(labels)
    chains=[[i for i in range(n) if labels[i]==j] for j in range(w)]
    density=rng.choice([0,.08,.2,.4,.7])
    le=[[i==j or i<j and (labels[i]==labels[j] or rng.random()<density) for j in range(n)] for i in range(n)]
    for i in range(n-1,-1,-1):
        for j in range(i+1,n):
            if le[i][j]:
                for t in range(j+1,n): le[i][t]|=le[j][t]
    return le,chains


def main():
    rng=Random(13031203); totals=[0]*4; cases=0
    for w in range(1,5):
        for _ in range(60):
            le,chains=random_poset(rng,w,rng.randrange(w, min(12,3*w+4)+1))
            for N in (1,2,3):
                out=check(le,chains,N)
                totals=[a+b for a,b in zip(totals,out)]; cases+=1
    print('PASS',cases,'poset/modulus cases;',*totals,'(ideals, classes, blocks, same-class ordered pairs)')


if __name__=='__main__': main()
