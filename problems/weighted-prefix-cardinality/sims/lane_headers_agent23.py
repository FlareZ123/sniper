"""Exact constructors for the separated lane/header design. Python 3.8+ stdlib.
Finite diagnostics test the implementation, not the unbounded theorem.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb
import random


def antichain(words):
    ordered = sorted(words)
    return all(not y.startswith(x) for x, y in zip(ordered, ordered[1:]))


def bases(c, first_cap=None):
    """All last-b bases, by increasing number of a's; c=0 has one lane."""
    if c == 0:
        yield ""
        return
    a = 0
    while True:
        for p in combinations(range(a + c - 1), c - 1):
            b = set(p) | {a + c - 1}
            w = ''.join('b' if j in b else 'a' for j in range(a + c))
            if first_cap is None or 1 <= w.index('b') <= first_cap:
                yield w
        a += 1


def lane_capacity(A, s, r):
    return sum(comb(A-i+s-1, s-1) for i in range(1, min(A, r-1)+1))


def fixed_separator_tags(A_list, s, r):
    """Return tags indexed by original group, or None (exact feasibility)."""
    if s < 1 or r < 2 or any(A < 0 for A in A_list):
        raise ValueError('bad rank/stock')
    out = [None] * len(A_list)
    if s == 1:
        for k,(i,A) in enumerate(sorted(enumerate(A_list),key=lambda x:x[1]),1):
            if k > min(A,r-1): return None
            out[i] = 'a'*k+'b'+'a'*(A-k)
    else:
        stream=bases(s,r-1)
        for i,A in sorted(enumerate(A_list),key=lambda x:x[1]):
            b=next(stream)
            if len(b)>A+s:return None
            out[i]=b+'a'*(A+s-len(b))
    return out


def mixed_header_tags(groups, h='', splits=None):
    """groups=(A,B) are tag budgets, not full core profiles. Exact for fixed splits.
    Return list of per-group tag lists, or None. e a-to-b conversions make 2**e tags.
    Stock avoidance by h or by separately checking generated tags is the caller's job.
    """
    if splits is None: splits=[0]*len(groups)
    if len(splits)!=len(groups): raise ValueError('split vector length')
    rows=defaultdict(list)
    for i, ((A,B),e) in enumerate(zip(groups,splits)):
        if min(A,B,e)<0 or e>A: raise ValueError('bad budget/split')
        a=A-e-h.count('a')-1
        b=B+e-h.count('b')
        if min(a,b)<0: return None
        rows[b].append((a,i,1<<e))
    deadlines=[]
    for B,row in rows.items():
        row.sort(); demand=0; tests=[]
        for a,i,q in row:
            demand+=q; tests.append((a,demand))
        def ok(c): return all(m<=comb(a+c,c) for a,m in tests)
        if not ok(B): return None
        lo,hi=0,B
        while lo<hi:
            mid=(lo+hi)//2
            if ok(mid): hi=mid
            else: lo=mid+1
        deadlines.append((B-lo,B))
    out=[[] for _ in groups]
    for k,(d,B) in enumerate(sorted(deadlines)):
        if k>d: return None
        c=B-k; stream=bases(c); prefix=h+'b'*k+'a'
        for a,i,q in rows[B]:
            for _ in range(q):
                v=next(stream)
                assert len(v)<=a+c
                out[i].append(prefix+v+'a'*(a+c-len(v)))
    return out


R=[(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
   (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]


def shor_pairs(t):
    return [(t*i+z+1,t*j+1) for i,j in R for z in range(t-1)]


def shor_integrated(t):
    pairs=shor_pairs(t); hist=Counter(i+j for i,j in pairs)
    H=0; D=0
    for a in range(1,len(pairs)+1):
        H+=hist[a]; D+=a-H
        assert D>=0,(t,a,D)


def sp(words):
    words=set(words)
    layer={v[len(u):] for u in words for v in words if u!=v and v.startswith(u)}
    visited=set()
    while layer:
        if '' in layer: return False
        layer-=visited
        if not layer: return True
        visited|=layer
        layer={x[len(y):] for u in layer for w in words for x,y in [(u,w),(w,u)] if x.startswith(y)}
    return True


def brute_headers(groups,h,e):
    """Tiny exact injection oracle by trying all header positions (not greedy)."""
    rows=defaultdict(Counter)
    for (A,B),q in zip(groups,e):
        a=A-q-h.count('a')-1;b=B+q-h.count('b')
        if min(a,b)<0:return False
        rows[b][a]+=1<<q
    allowed=[]
    for B,hist in rows.items():
        def ok(k):
            acc=0
            for a,m in sorted(hist.items()):
                acc+=m
                if acc>comb(a+B-k,B-k):return False
            return True
        allowed.append([k for k in range(B+1) if ok(k)])
    return any(len(set(ks))==len(ks) for ks in product(*allowed))


def main():
    rng=random.Random(231216)
    for _ in range(3000):
        s=rng.randrange(1,5);r=rng.randrange(2,8)
        A=[rng.randrange(0,12) for _ in range(rng.randrange(0,12))]
        ok=all(j<=lane_capacity(a,s,r) for j,a in enumerate(sorted(A),1))
        t=fixed_separator_tags(A,s,r)
        assert (t is not None)==ok
        if t is not None:
            assert antichain(t+['b','a'*r])
            assert all(w.count('a')==a and w.count('b')==s for a,w in zip(A,t))
    for _ in range(3000):
        g=[(rng.randrange(1,8),rng.randrange(0,7)) for _ in range(rng.randrange(0,9))]
        h=rng.choice(['','a','b','ab']);e=[rng.randrange(0,2) for _ in g]
        t=mixed_header_tags(g,h,e)
        assert (t is not None)==brute_headers(g,h,e)
        if t is not None:
            assert antichain([w for row in t for w in row])
            for (A,B),row in zip(g,t):
                assert all(len(w)==A+B and w.startswith(h) for w in row)
                assert sum(1<<w.count('a') for w in row)==1<<A
    for t in range(17,301):shor_integrated(t)
    # Full large UD family is proved analytically, not by this small SP replay.
    # Sample actual row-separated codes with two or three b's and compare tags.
    for _ in range(200):
        r=20;s=rng.choice([2,3]);I=[1,4];J=[1,3,8]
        ws=['a'*i+'b'+''.join('a'*g+'b' for g in gs)+'a'*j
            for i,j in product(I,J) for gs in product(range(3),repeat=s-1)
            if rng.randrange(3)==0]
        assert sp(['b','a'*r]+ws)
        out=fixed_separator_tags([w.count('a') for w in ws],s,r)
        assert out is not None and antichain(['b','a'*r]+out)
    print('PASS 3000 fixed-rank, 3000 mixed-header oracle comparisons, 284 Shor integral windows, 200 literal UD samples')

if __name__=='__main__':main()
