#!/usr/bin/env python3
"""Independent exact embedding diagnostics for block and low-rank component cloning.
No external dependencies. Every count uses the literal ordered-label definition,
not the structural anchor proof.  The finite checks corroborate the analytic theorem.
"""
from collections import Counter
from itertools import product, permutations, combinations
from functools import lru_cache
from random import Random


def blocks(p, mask):
    out = [[p[0]]]
    for j, x in enumerate(p[1:]):
        if mask >> j & 1:
            out[-1].append(x)
        else:
            out.append([x])
    return tuple(tuple(b) for b in out)


def counts(bs):
    p = sum(bs, ())
    return tuple(p.count(r) for r in range(max(p)+1))


def assignments(alpha, multiplicities):
    """All increasing choices of labels, with necessary populations."""
    m = len(alpha)
    def go(j, t, prefix):
        if j == m:
            yield tuple(prefix)
        else:
            for x in range(t, len(multiplicities) - (m-j) + 1):
                if multiplicities[x] >= alpha[j]:
                    yield from go(j+1, x+1, prefix + [x])
    yield from go(0, 0, [])


def literal_count(bs, w):
    # Full rank standardization by ordered alphabet selection, then count
    # all nonoverlapping contiguous images of bonded blocks in order.
    labels = sorted(set(w)); remap = {r:j for j,r in enumerate(labels)}
    w = tuple(remap[x] for x in w)
    mult = [w.count(x) for x in range(len(labels))]
    result = 0
    for a in assignments(counts(bs), mult):
        ways = [1] * (len(w)+1)
        for block in bs:
            b = tuple(a[x] for x in block)
            n = len(b)
            nxt = [0] * (len(w)+1)
            for e in range(1,len(w)+1):
                nxt[e] = nxt[e-1]
                if e >= n and w[e-n:e] == b:
                    nxt[e] += ways[e-n]
            ways = nxt
        result += ways[-1]
    return result


def shortest_period(b):
    return next(s for s in range(1,len(b)+1) if b[s:] == b[:-s])


def repeat_period(b, i):
    s = shortest_period(b)
    return b + b[-s:]*(i-1)


def local_choices(bs):
    """Locally isolated rank set, with strict gap or alpha-preserving hitting set."""
    alpha = counts(bs); m = len(alpha); sets = list(map(set,bs))
    for j,S in enumerate(sets):
        if any(sets[h] <= S for h in (j-1,j+1) if 0 <= h < len(bs)):
            continue
        gap = next(((a,b) for a in S for b in range(m) if b not in S and alpha[a]>alpha[b]),None)
        T = next((set(t) for t in combinations(range(m),len(S))
                  if sorted(alpha[a] for a in S) == sorted(alpha[b] for b in t)
                  and all(not B <= set(t) for B in sets)),None)
        if gap is not None or T is not None:
            yield j,S,gap,T


def compare_counts(alpha, mult, S, T):
    # Choose an alpha-preserving permutation of excess populations.
    res = list(alpha)
    for a,b in zip(sorted(S,key=lambda r:(alpha[r],r)),sorted(T,key=lambda r:(alpha[r],r))):
        res[b] += mult[a] - alpha[a]
    assert sorted(res) == sorted(mult)
    return res


def components(low,sets):
    adj = {r:set() for r in low}
    for B in sets:
        l = B & low
        for r in l:
            adj[r] |= l-{r}
    remain = set(low); comps = []
    while remain:
        C = {min(remain)}
        while True:
            D = C | set.union(set(),*(adj[r] for r in C))
            if D == C: break
            C = D
        comps.append(C); remain -= C
    return comps, adj


def low_component_choices(bs):
    alpha = counts(bs); m = len(alpha); b = min(alpha)
    low = {r for r in range(m) if alpha[r]==b}; high = set(range(m))-low
    if not high: return
    sets = list(map(set,bs)); comps,adj = components(low,sets)
    gaps = [set() for _ in range(len(high)+1)]
    for r in low:
        gaps[sum(h<r for h in high)].add(r)
    for C in comps:
        inc = [B for B in sets if B & C]
        union = set.union(set(),*inc)
        if any(B <= union for B in sets if not B&C): continue
        touched = [G for G in gaps if G&C]
        if any(any(s not in adj[r] for r in G for s in G if s != r) for G in touched): continue
        sep = any(len(G)>1 for G in touched)
        if sep and b==1 and all(gaps): continue
        empty_gap = next((j for j,G in enumerate(gaps) if not G),None)
        yield C,sep,empty_gap


def clone_low(bs,C,sep,empty_gap,i):
    alpha = counts(bs); b = min(alpha); high=[r for r,a in enumerate(alpha) if a>b]
    # Keys lexicographically preserve rank order; separators with b>=2
    # are singleton and hence inert, and b=1 separators lie in an empty gap.
    chunks = []
    for B in bs:
        for t in range(i if set(B)&C else 1):
            chunks.append(tuple((2*r,t if r in C else 0) for r in B))
    if sep:
        if b>=2:
            x=-1
        elif empty_gap==0:
            x=2*high[0]-1
        else:
            x=2*high[empty_gap-1]+1
        tmp=[]
        for j,c in enumerate(chunks):
            if j: tmp.append((x,j))
            tmp.extend(c)
        w=tuple(tmp)
    else: w=sum(chunks,())
    labs=sorted(set(w)); mp={r:j for j,r in enumerate(labs)}
    w=tuple(mp[r] for r in w)
    mult=[w.count(r) for r in range(len(labs))]
    high_mult=[a for a in mult if a>b]; rest=[a for a in mult if a<=b]
    assert len(high_mult)==len(high)
    # Empty a genuinely required low gap, by moving every low/inert population
    # into the other exterior gap (if the required gap is the last, use first).
    gap=next(sum(h<r for h in high) for r,a in enumerate(alpha) if a==b)
    swapped=(rest+high_mult) if gap==len(high) else (high_mult+rest)
    assert sorted(swapped)==sorted(mult)
    return w,swapped


def words(mult):
    n=sum(mult); a=list(mult); w=[]
    def go():
        if len(w)==n:
            yield tuple(w);return
        for r,c in enumerate(a):
            if c:
                a[r]-=1;w.append(r)
                yield from go()
                w.pop();a[r]+=1
    yield from go()


def run():
    rng=Random(35351210)
    nlocal=ngap=nanchor=nlow=nsep=nsampled=0
    examples={}
    pats=[]
    for k in range(2,6):
        for m in range(2,k+1):
            for p in product(range(m),repeat=k):
                if len(set(p))!=m:continue
                for mask in range(1, (1<<(k-1))-1):
                    pats.append(blocks(p,mask))
    for _ in range(2500):
        k=rng.randrange(6,10);m=rng.randrange(2,k+1)
        p=list(range(m))+[rng.randrange(m) for _ in range(k-m)];rng.shuffle(p)
        pats.append(blocks(p,rng.randrange(1,(1<<(k-1))-1)))
    for bs in pats:
        alpha=counts(bs)
        for j,S,gap,T in local_choices(bs):
            for i in (1,2,3,4,7):
                w=sum(bs[:j],())+repeat_period(bs[j],i)+sum(bs[j+1:],())
                assert literal_count(bs,w)==i,(bs,j,i,w,literal_count(bs,w))
                nlocal+=1
                mult=[w.count(r) for r in range(len(alpha))]
                if gap:
                    a,b=gap;ms=mult.copy();ms[a],ms[b]=ms[b],ms[a]
                    assert not list(assignments(alpha,ms)),(bs,j,i,ms)
                    ngap+=1
                if T is not None:
                    ms=compare_counts(alpha,mult,S,T)
                    # Brute full words for small sizes, sample a permutation of
                    # the complete multiset otherwise. This checks anchor bound,
                    # not a finite inference of the theorem.
                    if i==2 and sum(ms)<=7 and nanchor<50000:
                        for x in words(ms):
                            assert literal_count(bs,x)<=1,(bs,j,T,x)
                            nanchor+=1
                    else:
                        x=[r for r,a in enumerate(ms) for _ in range(a)]
                        rng.shuffle(x);assert literal_count(bs,x)<=1
                        nsampled+=1
        for C,sep,empty_gap in low_component_choices(bs):
            for i in (1,2,3,4,7):
                w,swapped=clone_low(bs,C,sep,empty_gap,i)
                assert literal_count(bs,w)==i,(bs,C,i,w,literal_count(bs,w))
                assert not list(assignments(alpha,swapped)),(bs,C,i,swapped)
                nlow+=1;nsep+=sep
                if sep and len(examples)<5: examples[bs]=C
    print('patterns',len(pats),'local witnesses',nlocal,'deficiency',ngap,
          'exhaustive comparison words',nanchor,'sampled comparison words',nsampled,
          'low-component witnesses',nlow,'separated',nsep)
    for bs,C in examples.items(): print('separated example',bs,'clones',sorted(C))
    for bs in (((0,1,0),(1,0)),((0,1,2,0),(1,2,0))):
        for i in range(1,10):
            C,sep,e=next(low_component_choices(bs));w,ms=clone_low(bs,C,sep,e,i)
            assert literal_count(bs,w)==i
    print('targeted spanning examples PASS')


if __name__=='__main__': run()
