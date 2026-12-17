"""Independent exact trace diagnostics for the near-dyadic path threshold.
No finite computation is a premise of the analytic asymptotic theorem.
"""
from bisect import bisect_right
from math import log, sqrt


def load(r, S, L):
    return L - 1 + sum((1 << j) * min(L - 1, r-d) for j,d in enumerate(S))


def trace(m, r):
    assert m > 0 and m & (m-1) == 0 and r > m
    q = m.bit_length() + 1
    S, gaps = [], []
    while True:
        lo, hi = 1, m
        while lo < hi:
            mid = (lo+hi+1)//2
            if load(r,S,mid) < m:
                lo = mid
            else:
                hi = mid-1
        L = lo
        assert load(r,S,L) < m and (L == m or load(r,S,L+1) >= m)
        nxt = [L]+[L+d for d in S if L+d <= r]
        if len(nxt) > q-1:
            return gaps
        assert len(gaps) < m*r
        if gaps:
            assert L <= gaps[-1]
        gaps.append(L)
        S = nxt


def slow_trace(m,r):
    q = m.bit_length()+1
    S,gaps=[],[]
    while True:
        for L in range(m,0,-1):
            nxt=[L]+[L+d for d in S if L+d<=r]
            if len(nxt)<=q-1 and sum(1<<sum(d+i<=r for d in S) for i in range(1,L))<m:
                gaps.append(L); S=nxt; break
        else:
            return gaps


def check(m,s,gaps):
    h=m.bit_length()-1
    B=m//2
    if B==0:
        return
    if s <= B:
        K=(B+s-1)//s
        assert gaps[:K] == [m-j*s for j in range(K)]
        assert gaps[K] == B
    else:
        K=sum(L>B for L in gaps)
    if B>=2:
        band=[L for L in gaps if B//2<L<=B]
        y=[B-L for L in band]
        if s<=B//16:
            d=gaps[K-1]-B
            assert y[:2]==[0,s-d]
        for i in range(2,len(y)):
            assert y[i]>=y[i-1]+y[i-2]+s
            if s<=B//16 and y[i-1]+y[i-2]+s<=B//8:
                assert y[i]==y[i-1]+y[i-2]+s
        if s<=B//16:
            # Discrete, log-free bounds for the whole band.
            f=[0,1,1]
            while f[-1]<=B+s: f.append(f[-1]+f[-2])
            t=len(y)
            assert s*f[t] < B//2+s
            assert t >= max(i for i,v in enumerate(f) if 16*s*v<=B)
            assert sum(y)<=4*(B//2+s)
    for j in range(2,h+1):
        U=m>>j
        assert sum(U//2<L<=U for L in gaps)<=j+1
    assert sum(L for L in gaps if L<=m//4)<=2*m


def main():
    tested=0; brute=0; worst=(0,None)
    phi=(1+sqrt(5))/2
    for h in range(1,11):
        m=1<<h
        for s in range(1,m+1):
            gaps=trace(m,m+s)
            check(m,s,gaps)
            tested+=1
            if m<=32:
                assert gaps==slow_trace(m,m+s)
                brute+=1
            predicted=3*m*m/(8*s)+m/2*log(m/s,phi)
            error=abs(sum(gaps)-predicted)/m
            if error>worst[0]: worst=(error,(m,s,sum(gaps)))
    for h in range(11,17):
        m=1<<h
        for s in (1,2,3,7,17,m//64,m//16,m//4,m//2,m-1,m):
            gaps=trace(m,m+s)
            check(m,s,gaps)
            tested+=1
            predicted=3*m*m/(8*s)+m/2*log(m/s,phi)
            error=abs(sum(gaps)-predicted)/m
            if error>worst[0]: worst=(error,(m,s,sum(gaps)))
    print(f'PASS {tested} exact traces; {brute} independent slow traces; max normalized asymptotic residual {worst}')

if __name__=='__main__':
    main()
