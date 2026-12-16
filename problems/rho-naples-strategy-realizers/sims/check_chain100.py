#!/usr/bin/env python3
"""Independent finite diagnostics for ordered hole chains and private-stream skeletons.
All-order probability inequalities are analytic, not inferred from these checks."""
from bisect import bisect_left, bisect_right
from collections import Counter, defaultdict
from itertools import product
from math import comb
from random import Random

rng = Random(10020261209)

def components(occ):
    out = []
    for x in sorted(occ):
        if out and x == out[-1][1] + 1:
            out[-1] = (out[-1][0], x)
        else:
            out.append((x, x))
    return out

def rank_chain(hs):
    ranks = []
    for a, b in zip(hs, hs[1:]):
        assert len(a) == len(b)
        diff = [k for k, (x, y) in enumerate(zip(a, b)) if x != y]
        if diff:
            assert len(diff) == 1 and a[diff[0]] > b[diff[0]]
            ranks.append(diff[0])
    assert ranks == sorted(set(ranks))

def step(h, p, bit):
    k = bisect_left(h, p) if bit else bisect_right(h, p) - 1
    assert 0 <= k < len(h)
    q = h[k]
    return h[:k] + h[k+1:], q, k

def test_chain(n, fixed, length, starts, prefs, bits):
    m = n - len(fixed) - length
    assert len(prefs) == len(bits) == m
    ghosts = tuple(range(1-m, 1)) + tuple(range(n+1, n+m+1))
    hs = [tuple(sorted(set(range(1,n+1)) - fixed - set(range(x,x+length)) | set(ghosts))) for x in starts]
    rank_chain(hs)
    h = len(hs)
    valid = [True]*h
    lucky = [0]*h
    merges = []
    steps = 0
    for p, bit in zip(prefs,bits):
        old = hs
        z = [step(x,p,bit) for x in hs]
        hs = [v[0] for v in z]
        rank_chain(hs)
        collapses = [i for i in range(h-1) if old[i] != old[i+1] and hs[i] == hs[i+1]]
        assert len(collapses) <= 1
        prev_valid = valid[:]
        for i, (_,q,k) in enumerate(z):
            valid[i] &= 1 <= q <= n
            lucky[i] += q == p
        if collapses:
            i = collapses[0]
            # Entire equality classes, not just their boundary representatives.
            A = {j for j in range(h) if old[j] == old[i]}
            B = {j for j in range(h) if old[j] == old[i+1]}
            assert A and B and not A & B
            if any(valid[j] for j in A) and any(valid[j] for j in B):
                j = next(j for j in (B if bit else A) if valid[j])
                q = z[j][1]
                holes = set(old[j])
                assert (q+1 if bit else q-1) not in holes
                assert 1 <= (q+1 if bit else q-1) <= n
                if p != q:
                    assert q-1 not in holes and q+1 not in holes
                    assert 1 <= q-1 < q+1 <= n
                    occ = set(range(1,n+1)) - holes
                    assert len(components(occ | {q})) == len(components(occ))-1
                else:
                    occ = set(range(1,n+1)) - holes
                    assert len(components(occ | {q})) <= len(components(occ))
            merges.append((A, B, valid[:], lucky[:]))
        steps += 1
    for i in range(h):
        if valid[i]: assert hs[i] == ghosts
    for selected in (set(range(h)), set(range(0,h,2))):
        if not selected: continue
        for b in range(m+1):
            S = {i for i in selected if valid[i] and lucky[i] <= b}
            I = sum(bool(A&S) and bool(B&S) for A,B,_,_ in merges)
            assert I == max(0,len(S)-1)
            J = 0
            for A,B,v,l in merges:
                live = {i for i in selected if v[i] and l[i] <= b}
                J += bool(A&live) and bool(B&live)
            assert I <= J <= len(selected)-1
    return steps, len(merges)

def chains(n):
    for mask in range(1<<n):
        fixed = {i+1 for i in range(n) if mask>>i&1}
        allowed = set(range(1,n+1))-fixed-{x+d for x in fixed for d in (-1,1)}
        for l,r in components(allowed):
            for length in range(1,r-l+1):
                yield fixed,length,list(range(l,r-length+2))

def literal_block(n, occ, prefs, streams=None, global_bits=None):
    init = components(occ)
    comps = list(init)
    used = [0]*len(comps)
    schedule, left = [], [0]*len(comps)
    for t,p in enumerate(prefs):
        ids = [j for j,(l,r) in enumerate(comps) if l<=p<=r]
        if len(ids) != 1: return None
        j = ids[0]
        bit = global_bits[t] if streams is None else streams[j][used[j]]
        holes = tuple(sorted(set(range(1,n+1))-occ))
        k = bisect_left(holes,p) if bit else bisect_right(holes,p)-1
        if not 0 <= k < len(holes): return None
        q = holes[k]
        l,r = comps[j]
        assert q == (r+1 if bit else l-1)
        occ = occ|{q}
        if len(components(occ)) != len(comps): return None
        comps[j] = (l,q) if bit else (q,r)
        used[j] += 1
        left[j] += not bit
        schedule.append(j)
        assert comps == components(occ)
    j = min(range(len(comps)), key=lambda j:(-used[j],j))
    return tuple(comps), tuple(schedule), tuple(used), tuple(left), j

def skeleton(n, init, prefs, streams, skip):
    comps = list(init)
    used = [0]*len(comps)
    schedule = []
    for p in prefs:
        js = [j for j,(l,r) in enumerate(comps) if j!=skip and l<=p<=r]
        if len(js)>1: return None
        j = js[0] if js else skip
        schedule.append(j)
        if j != skip:
            bit = streams[j][used[j]]
            l,r = comps[j]
            comps[j] = (l,r+1) if bit else (l-1,r)
            if not (1<=comps[j][0]<=comps[j][1]<=n): return None
            others = [comps[k] for k in range(len(comps)) if k!=skip]
            if any(r+1>=u for (l,r),(u,v) in zip(others,others[1:])): return None
        used[j] += 1
    return tuple(comps), tuple(schedule), tuple(used)

def test_block(n, occ, prefs):
    c,t = len(components(occ)),len(prefs)
    allbits = list(product((0,1), repeat=t))
    global_counts = Counter()
    private_counts = Counter()
    strata = defaultdict(Counter)
    init = components(occ)
    for bits in allbits:
        res = literal_block(n,occ,prefs,global_bits=bits)
        if res is not None: global_counts[res] += 1
    for streams in product(allbits,repeat=c):
        res = literal_block(n,occ,prefs,streams=streams)
        if res is None: continue
        private_counts[res] += 1
        comps, schedule, used, left, j = res
        assert used[j]*c >= t
        for skip in range(c):
            sk = skeleton(n,init,prefs,streams,skip)
            assert sk is not None
            other, sch, counts = sk
            assert sch==schedule and counts==used
            assert all(other[k]==comps[k] for k in range(c) if k!=skip)
            assert comps[skip] == (init[skip][0]-left[skip], init[skip][1]+used[skip]-left[skip])
        others = tuple(streams[k] for k in range(c) if k!=j)
        strata[(j,others,used[j])][left[j]] += 1
    assert private_counts == Counter({k:v*2**((c-1)*t) for k,v in global_counts.items()})
    for (j,other,s), atoms in strata.items():
        for x,count in atoms.items():
            assert count <= comb(s,x)*2**(t-s)
    return sum(private_counts.values()), len(strata)

if __name__ == '__main__':
    cases = transitions = collapses = 0
    for n in range(2,6):
        for fixed,length,starts in chains(n):
            m = n-len(fixed)-length
            for prefs in product(range(1,n+1),repeat=m):
                for bits in product((0,1),repeat=m):
                    s,k = test_chain(n,fixed,length,starts,prefs,bits)
                    cases+=1; transitions+=s; collapses+=k
    for _ in range(5000):
        n = rng.randint(6,30)
        fixed,length,starts = rng.choice(list(chains(n))) if n<=9 else (set(),rng.randint(1,n-1),None)
        if starts is None: starts=list(range(1,n-length+2))
        m=n-len(fixed)-length
        prefs=[rng.randint(1,n) for _ in range(m)]
        bits=[rng.randrange(2) for _ in range(m)]
        s,k=test_chain(n,fixed,length,starts,prefs,bits)
        cases+=1;transitions+=s;collapses+=k
    print('chain cases',cases,'shared steps',transitions,'collapses',collapses,flush=True)
    blocks = private = strata = 0
    for n in range(1,5):
        for mask in range(1,1<<n):
            occ={i+1 for i in range(n) if mask>>i&1}
            for t in range(1,min(3,n-len(occ))+1):
                for prefs in product(range(1,n+1),repeat=t):
                    a,b=test_block(n,occ,prefs);blocks+=1;private+=a;strata+=b
    for _ in range(3000):
        n=rng.randint(5,12)
        occ={i+1 for i in range(n) if rng.random()<0.45}
        c=len(components(occ))
        if not c or len(occ)==n:continue
        t=rng.randint(1,min(3,n-len(occ),max(1,9//c)))
        prefs=[rng.randint(1,n) for _ in range(t)]
        a,b=test_block(n,occ,prefs);blocks+=1;private+=a;strata+=b
    print('block cases',blocks,'valid private histories',private,'conditional atom strata',strata)
