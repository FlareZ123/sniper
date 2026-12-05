"""Exact diagnostics for adaptive sparse path and periodic-prefix-defect deck recovery.
All sizes are counted once. No external dependencies. This is not a proof premise.
"""
from collections import Counter
from itertools import combinations, product
from random import Random
from fractions import Fraction


def hist(word, s, q):
    n = len(word)
    if s == 0:
        return Counter({(0,)*q:n+1})
    if s == n+1:
        return Counter()
    v = [0]*q
    for a in word[:s]: v[a] += 1
    d = Counter({tuple(v):1})
    for i in range(s, n):
        v[word[i-s]] -= 1; v[word[i]] += 1
        d[tuple(v)] += 1
    return d


class Oracle:
    def __init__(self, word, q):
        self.word, self.n, self.q = tuple(word), len(word), q
        self.answers = {}
    def __call__(self, s):
        assert 0 <= s <= self.n+1
        if s in (0,self.n+1): return hist(self.word,s,self.q)
        if s not in self.answers: self.answers[s] = hist(self.word,s,self.q)
        return self.answers[s]


def interpolate(A, B, k, d):
    # k steps from A to B in d steps, d>0
    C = Counter()
    for v in A.keys()|B.keys():
        x = (d-k)*A[v]+k*B[v]
        assert x % d == 0 and x >= 0
        if x: C[v] = x//d
    return C


def recover_sparse(oracle, background=0):
    n,q = oracle.n, oracle.q
    r = (n+1)//2
    colors = [c for c in range(q) if c != background]
    def F(t):
        return tuple(sum(v[c]*a for v,a in oracle(t).items()) for c in colors)
    def sub(v,w): return tuple(a-b for a,b in zip(v,w))
    f0=(0,)*len(colors); kvec=F(1); k=sum(kvec)
    if not k:
        return {s:Counter({tuple(s if c==background else 0 for c in range(q)):n-s+1}) for s in range(1,n+1)}, []
    found = {}
    def rec(a,b,fa,fb,sa,sb):
        m=sum(sa)-sum(sb)
        if m == 0: return
        assert m>0
        S=sum(fb)-sum(fa)-sum(sb)*(b-a)+m*a
        c,rem=divmod(S,m)
        assert a<c<=b
        if m==1 or c==b:
            assert not rem
            found[c]=sub(sa,sb); return
        fc=F(c); sc=sub(F(c+1),fc)
        if sum(sc)==sum(sb):
            assert not rem
            found[c]=sub(sa,sb); return
        assert sum(sa)>sum(sc)>sum(sb)
        rec(a,c,fa,fc,sa,sc)
        rec(c,b,fc,fb,sc,sb)
    rec(0,r,f0,F(r),kvec,f0)
    S=sorted(set(found)|{n+1-d for d in found})
    knots=sorted({0,n+1}|set(S)|{b-a for a in S for b in S if b>a})
    assert len(set(knots)-{0,n+1})<=len(found)**2+2*len(found)
    def marked(s):
        d=Counter()
        for v,a in oracle(s).items(): d[tuple(v[c] for c in colors)]+=a
        return d
    vals={s:marked(s) for s in knots}
    recovered={}
    for a,b in zip(knots,knots[1:]):
        for s in range(max(a,1),min(b,n+1)):
            h=interpolate(vals[a],vals[b],s-a,b-a)
            z=Counter()
            for v,w in h.items():
                it=iter(v); full=tuple(s-sum(v) if c==background else next(it) for c in range(q))
                assert min(full)>=0
                z[full]+=w
            recovered[s]=z
    assert len(oracle.answers)<=len(found)**2+6*len(found)
    return recovered, sorted(found)


def complement_intervals(intervals,n):
    return [(n-b,n-a) for a,b in intervals]


def recover_periodic(oracle,period,K=None,L=None):
    n,q,h=oracle.n,oracle.q,len(period)
    assert (K is None)!=(L is None)
    count=tuple(period.count(c) for c in range(q))
    M=n//h
    def B(t):
        assert 1<=t<=M
        base=tuple(t*v for v in count)
        return n-t*h+1-oracle(t*h)[base]
    if L is not None:
        t0=L//h+1
        if 2*t0*h>n:
            return {s:oracle(s) for s in range(1,n+1)}, []
        if B(t0)==0:
            w=[period[i%h] for i in range(n)]
            return {s:hist(w,s,q) for s in range(1,n+1)}, []
        lo,hi=t0,M
        while lo<hi:
            mid=(lo+hi+1)//2
            if B(mid): lo=mid
            else: hi=mid-1
        intervals=[(max(0,n-h*(lo+1)+1),min(n,n-h*lo+L))]
        intervals+=complement_intervals(intervals,n)
    else:
        C=K*(K-1)//2
        intervals=[]
        for ell in range(1,2*K+1):
            lo,hi=0,M
            while hi-lo>2*C+2:
                m=(lo+hi)//2
                hits=[t for t in range(m,min(m+C,M)+1) if B(t)>=ell]
                if hits: lo=max(hits)
                else: hi=min(hi,m+C-1)
            intervals.append((h*lo,min(n,h*(hi+1)-1)))
    S=set(i for a,b in intervals for i in range(a,b+1))
    # Query endpoints of each residue progression and h-neighborhoods
    # of all possible step thresholds and pair-distance spikes.
    danger=set(S)|{n-i for i in S}|{j-i for i in S for j in S if j>i}
    samples=set(range(1,min(n,h)+1))|set(range(max(1,n-h+1),n+1))
    for d in danger: samples.update(range(max(1,d-h),min(n,d+h)+1))
    def norm(s):
        z=s//h
        return Counter({tuple(v[c]-z*count[c] for c in range(q)):a for v,a in oracle(s).items()})
    vals={s:norm(s) for s in samples}
    recovered={}
    for r in range(h):
        cuts=sorted(s for s in samples if s%h==r)
        for s in cuts:
            z=s//h
            recovered[s]=Counter({tuple(v[c]+z*count[c] for c in range(q)):a for v,a in vals[s].items()})
        for a,b in zip(cuts,cuts[1:]):
            for s in range(a+h,b,h):
                z=s//h; v=interpolate(vals[a],vals[b],(s-a)//h,(b-a)//h)
                recovered[s]=Counter({tuple(w[c]+z*count[c] for c in range(q)):m for w,m in v.items()})
    assert set(recovered)==set(range(1,n+1))
    return recovered, intervals


def check_deck(oracle,recovered):
    return sum(recovered[s]==hist(oracle.word,s,oracle.q) for s in range(1,oracle.n+1))==oracle.n


def two_marks(n,marks):
    word=[int(i in marks) for i in range(1,n+1)]
    o=Oracle(word,2); r=(n+1)//2
    d=o(r); F=sum(v[1]*a for v,a in d.items()); J=d[(r-2,2)]
    opp=max(0,F+r-n-1)
    if J>opp:
        a,b=J,F-J; out=(a,b)
    else:
        t=F//2; G=sum(v[1]*a for v,a in o(t).items())
        a=G-t;b=F-a;out=(a,n+1-b)
    assert len(o.answers)<=2
    return min(tuple(out),tuple(sorted(n+1-i for i in out)))


def main():
    cases=sizes=0
    for n in range(1,11):
        for word in product(range(2),repeat=n):
            if sum(word)>4:continue
            o=Oracle(word,2); deck,S=recover_sparse(o)
            assert check_deck(o,deck);cases+=1;sizes+=n
    rng=Random(78)
    for _ in range(220):
        n=rng.randrange(12,101);q=rng.randrange(2,5)
        w=[0]*n
        for i in rng.sample(range(n),rng.randrange(1,min(11,n+1))):w[i]=rng.randrange(1,q)
        o=Oracle(w,q);deck,S=recover_sparse(o)
        assert check_deck(o,deck);cases+=1;sizes+=n
    print('PASS sparse',cases,'words,',sizes,'histograms')
    cases=sizes=0
    for n in range(6,102):
        for a,b in combinations(range(1,n+1),2):
            got=two_marks(n,(a,b));expected=min((a,b),(n+1-b,n+1-a))
            assert got==expected;cases+=1
        for s in range(1,n+1):
            d={};collision=False
            for a,b in combinations(range(1,n+1),2):
                if (a,b)>(n+1-b,n+1-a):continue
                # direct interval-count formula for two marks
                lo=lambda i,j:max(0,min(i,n-s+1)-max(1,j-s+1)+1)
                key=(lo(a,a)+lo(b,b),lo(a,b))
                if key in d:collision=True;break
                d[key]=(a,b)
            assert collision;sizes+=1
    print('PASS two-mark',cases,'decodes and',sizes,'single-query obstructions')
    cases=sizes=0;maxq=0
    for _ in range(140):
        n=rng.randrange(15,251);q=rng.randrange(2,5);h=rng.randrange(2,9)
        period=tuple(rng.randrange(q) for _ in range(h));base=[period[i%h] for i in range(n)]
        w=base[:];L=rng.randrange(2,min(22,n)+1);d=rng.randrange(n-L+1)
        block=w[d:d+L];rng.shuffle(block);w[d:d+L]=block
        o=Oracle(w,q);recovered,I=recover_periodic(o,period,L=L)
        assert check_deck(o,recovered);cases+=1;sizes+=n;maxq=max(maxq,len(o.answers))
    print('PASS single periodic edit',cases,'words,',sizes,'histograms; maximum actual queries',maxq)
    cases=sizes=0
    for _ in range(100):
        n=rng.randrange(30,251);q=rng.randrange(2,4);h=rng.randrange(2,6)
        period=tuple(rng.randrange(q) for _ in range(h));base=[period[i%h] for i in range(n)];w=base[:]
        for _ in range(rng.randrange(1,5)):
            i=rng.randrange(n-1);w[i],w[i+1]=w[i+1],w[i]
        v=[0]*q;T=set()
        for i,(a,b) in enumerate(zip(w,base),1):
            v[a]+=1;v[b]-=1
            if any(v):T.add(i)
        assert not any(v)
        K=max(1,len(T));o=Oracle(w,q);recovered,I=recover_periodic(o,period,K=K)
        assert T<=set(i for a,b in I for i in range(a,b+1))
        assert check_deck(o,recovered);cases+=1;sizes+=n
    print('PASS multiple periodic prefix defects',cases,'words,',sizes,'histograms')

if __name__=='__main__':main()
