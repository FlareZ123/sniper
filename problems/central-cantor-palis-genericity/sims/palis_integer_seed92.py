#!/usr/bin/env python3
"""Exact decision and construction for separated integer-periodic Cantor witnesses.
See integer-periodic-frontier-agent92.md for proofs. Standard library only.
"""
from fractions import Fraction as F
from math import lcm


def ceil(x):
    return -((-x.numerator)//x.denominator)


def floor(x):
    return x.numerator//x.denominator


def alpha(r):
    return r/(1-r)


def threshold(a,b):
    assert 0<a<b<F(1,2)
    return max(1,ceil(a/(b-a)))


def merge(intervals):
    out=[]
    for lo,hi in sorted(intervals):
        if out and lo<=out[-1][1]:
            out[-1]=(out[-1][0],max(out[-1][1],hi))
        else:
            out.append((lo,hi))
    return out


def seed_intervals(a,b):
    """All W in [0,1] admitting a finite integer backward path to S>=N."""
    N=threshold(a,b); A,B=alpha(a),alpha(b)
    states=[[] for _ in range(N)]
    states[0]=[(F(0),F(1))]
    done=[]
    for S in range(N):
        for lo,hi in merge(states[S]):
            xmin=max(1,ceil((S+lo)/B)); xmax=floor((S+hi)/A)
            for x in range(xmin,xmax+1):
                I=(max(lo,A*x-S),min(hi,B*x-S))
                if I[0]<=I[1]:
                    (done if S+x>=N else states[S+x]).append(I)
    return merge(done)


def omega(a,b):
    I=seed_intervals(a,b)
    return I[0][0] if I and I[0][0]<1 else None


def seed_path(a,b,W):
    """A fixed-W seed, as ascending weights, ending at total >=N."""
    N=threshold(a,b); A,B=alpha(a),alpha(b)
    prev={0:None}
    for S in range(N):
        if S not in prev:continue
        for x in range(max(1,ceil((W+S)/B)),floor((W+S)/A)+1):
            T=S+x
            if T not in prev:prev[T]=S
            if T>=N:
                path=[]
                while T:
                    S=prev[T];path.append(T-S);T=S
                return path[::-1]
    raise ValueError('no seed for W')


def extend(a,b,W,seed,target):
    """Exact path to target, or None if this seed misses this target."""
    S=sum(seed)
    if S>target:return None
    I=[(S,S)]
    while True:
        L,U=I[-1]
        if L<=target<=U:break
        if L>target:return None
        I.append((ceil((W+L)/b-W),floor((W+U)/a-W)))
    out=[];T=target
    for L,U in reversed(I[:-1]):
        prev=max(L,ceil(a*(W+T)-W))
        assert prev<=min(U,floor(b*(W+T)-W))
        out.append(T-prev);T=prev
    assert T==S
    return seed+out[::-1]


def ratios(W,word):
    R=W;out=[]
    for x in word:
        out.append(R/(R+x));R+=x
    return out


def check(bands,Q,weights,words):
    assert Q>=2 and len(bands)==len(weights)==len(words)
    assert sum(weights)<1
    S=0
    for (a,b),W,word in zip(bands,weights,words):
        assert word and all(isinstance(x,int) and x>0 for x in word)
        assert W==F(sum(word),Q-1)>0
        assert all(a<=r<=b for r in ratios(W,word))
        S+=sum(word)
    assert S<=Q-2
    return S


def construct(bands):
    """Return None iff no separated integer-periodic witness exists.
    Otherwise return Q, rational widths W, ascending integer weight words.
    The proof gives termination of the doubling loop.
    """
    weights=[omega(a,b) for a,b in bands]
    if None in weights or sum(weights)>=1:return None
    seeds=[seed_path(a,b,W) for (a,b),W in zip(bands,weights)]
    D=lcm(*(W.denominator for W in weights));M=D
    while True:
        words=[extend(a,b,W,seed,int(M*W)) for (a,b),W,seed in zip(bands,weights,seeds)]
        if all(word is not None for word in words):
            check(bands,M+1,weights,words)
            return M+1,weights,words
        M*=2


def dyadic(k):
    assert k>=2
    Q=2**k+2; words=[[2**j for j in range(k)],[1]]
    weights=[F(sum(w),Q-1) for w in words]
    rs=ratios(weights[0],words[0]);s=F(1,Q)
    bands=[(min(rs),max(rs)),(s,F(2,Q))]
    S=check(bands,Q,weights,words)
    assert S==Q-2 and bands[1][1]<bands[0][0]
    assert sum(alpha(a) for a,b in bands)==F(Q-2,Q-1)
    # The binary powers generate every 0,...,2^k-1, and extra 1 extends by one.
    reachable=1
    for x in sorted(words[0]+words[1]):
        assert x<=reachable;reachable+=x
    assert reachable==Q-1
    return bands,Q,weights,words


def main():
    tests=[
        [(F(43,100),F(49,100)),(F(197,1000),F(1,3))],
        [(F(2,5),F(47,100)),(F(6,25),F(1,3))],
        [(F(4316,10000),F(4318,10000)),(F(1863,10000),F(1865,10000))],
        [(F(42,100),F(47,100)),(F(19,100),F(1,3))],
        [(F(1,3)-F(1,10000),F(1,3)),(F(1,4)-F(1,10000),F(1,4)),(F(1,7)-F(1,10000),F(1,7))],
    ]
    for bands in tests:
        w=[omega(a,b) for a,b in bands]
        out=construct(bands)
        print('bands',bands,'omega',w,'tau',sum(alpha(a) for a,b in bands))
        if out:
            Q,W,words=out
            print('Q',Q,'widths',W,'lengths',list(map(len,words)))
            if sum(map(len,words))<100:print('words',words)
            if bands==tests[0]:
                assert Q==45772
                reachable=1
                for x in sorted(sum(words,[])):
                    assert x<=reachable;reachable+=x
                assert reachable==45759
        else:print('NO separated integer-periodic witness')
    for k in range(2,31):
        bands,Q,W,words=dyadic(k)
        assert sum(W)==F(2**k,2**k+1)
    print('PASS: exact finite seed decisions, constructions, and dyadic examples k=2..30')

if __name__=='__main__':main()
