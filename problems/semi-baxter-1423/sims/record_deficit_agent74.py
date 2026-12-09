"""Independent exact diagnostic for record-deficit polynomial (Agent74).
No repository dependencies. Python >=3.8.
"""
from collections import defaultdict, Counter
from math import comb
from functools import lru_cache


def plane_rows(nmax):
    row = {(0, 0): 1}
    for n in range(nmax + 1):
        counts = Counter()
        for (r, s), v in row.items():
            counts[n-r] += v
        yield counts
        nxt = defaultdict(int)
        for (r, s), v in row.items():
            for k in range(r+1):
                nxt[r+1-k,s+k] += v
            for j in range(1,s+1):
                nxt[r+1,s-j] += v
        row = nxt


def stack_rows(nmax):
    row = {(): 1}
    for n in range(nmax+1):
        counts = Counter()
        for w,v in row.items():
            counts[n-len(w)] += v
        yield counts
        nxt = defaultdict(int)
        for w,v in row.items():
            R = len(w)
            nxt[(R,)] += v
            for i,s in enumerate(w):
                for j in range(s+1):
                    nxt[w[:i]+(s-j,R-i-1+j)] += v
        row = nxt


def event_words(d):
    # Positive entries are U_k; negative entries are D_j.
    def walk(w, up, bal):
        if up == d:
            yield w
        for k in range(1,d-up+1):
            yield from walk(w+(k,),up+k,bal+k)
        for j in range(1,bal+1):
            yield from walk(w+(-j,),up,bal-j)
    yield from walk((),0,0)


def lower_positions(w):
    up=h=0
    b=[]
    for i,k in enumerate(w,1):
        if k>0:
            up += k
            h=max(h,up-i+1)
        b.append(i+h)
    return b


def binomial_coefficients(d):
    H=2*d+1
    coeff=[0]*(2*d+1)
    hist=Counter()
    for w in event_words(d):
        m=len(w)
        hist[m]+=1
        lower=lower_positions(w)
        assert all(x<=H for x in lower)
        # dp[l] = number of l-event placements among first x positions.
        dp=[1]+[0]*m
        for x in range(1,H+1):
            for l in range(m,0,-1):
                if x>=lower[l-1]:
                    dp[l]+=dp[l-1]
        for l,v in enumerate(dp):
            coeff[m-l]+=v
    C=comb(2*d,d)//(d+1)
    assert hist[2*d]==C
    if d:
        assert hist[2*d-1]==d*C
        assert coeff[2*d-1]==(3*d)*C
    return coeff,hist


def polynomial(n,d,coeff):
    assert n>=2*d+1
    return sum(c*comb(n-2*d-1,k) for k,c in enumerate(coeff))


def main():
    nmax=32
    plane=list(plane_rows(nmax))
    stack=list(stack_rows(16))
    assert stack==plane[:17]
    print('Independent A and B recurrence agree for every record count, n=0..16')
    print('n=16:',sum(stack[-1].values()))
    for d in range(8):
        coeff,hist=binomial_coefficients(d)
        for n in range(2*d+1,nmax+1):
            assert polynomial(n,d,coeff)==plane[n][d],(n,d)
        print('d',d,'event words',sum(hist.values()),'positive basis',coeff)
    print('PASS: all fixed-deficit polynomials d=0..7, through n=32')


if __name__=='__main__':
    main()
