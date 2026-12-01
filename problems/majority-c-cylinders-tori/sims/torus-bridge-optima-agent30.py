#!/usr/bin/env python3
"""Exact replay of the bridged optimum sector for odd n=12T+1, T>=2.
Checks the gap counts and every attachment pattern by constructing tilings.
Only standard library, no optimization solver.
"""
from collections import Counter
from itertools import combinations
from math import comb
from functools import lru_cache

def divisors(t):
    return [d for d in range(1,t+1) if t%d==0]

def pairs(n,r,h):
    # vertical adjacent matching in the complement of an odd contiguous hole
    return {(r+h+2*j)%n for j in range((n-h)//2)}

def coarse(T,d,sign=1):
    L=4*T+1
    holes=[sign*2*d*i%L for i in range(L)]
    present=[pairs(L,r,1) for r in holes]
    # h_i=column of row i, so here use inverse for each column's hole row.
    inverse=[holes.index(j) for j in range(L)]
    present=[pairs(L,r,1) for r in inverse]
    across=[set() for _ in range(L)]
    for u in range(L):
        missing=next(j for j in range(L) if u not in present[j]);prev=None
        for q in range(1,L):
            j=(missing+q)%L
            if u in present[j]:
                if prev is None:prev=j
                else:
                    assert (prev+1)%L==j
                    across[prev].add(u);prev=None
            else:assert prev is None
        assert prev is None
    assert all(len(s)==T for s in across)
    return inverse,across

@lru_cache(maxsize=32)
def expanded_gaps(T,d,sign=1):
    L=4*T+1;n=3*L-2
    rlen=[1]+[3]*(L-1)
    start=[0]+[1+3*(i-1) for i in range(1,L)]
    inv,across=coarse(T,d,sign)
    B=[];allow=[]
    for a in across:
        starts={(start[i]+2*z)%n for i in a for z in range((rlen[i]+rlen[(i+1)%L])//2)}
        B.append(starts)
        allow.append([r for r in range(n) if starts<=pairs(n,r,3)])
    dprime=T//d
    assert Counter(map(len,allow))==Counter({3*dprime:2*dprime+1,3*dprime+1:4*T-2*dprime})
    # Pair starts adjacent to singleton hole: exactly one crosses each gap.
    # Bar in column block 0, gap L-1 is before it and gap 0 after it.
    adjacent={1,n-2}
    assert len(B[-1]&adjacent)==len(B[0]&adjacent)==1
    assert (B[-1]&adjacent).isdisjoint(B[0]&adjacent)
    return inv,start,rlen,B,allow

def build(T,d,sign,p,inserts):
    inv,rs,rl,B,allow=expanded_gaps(T,d,sign);L=len(inv);n=3*L-2
    # Each entry is (column width, hole row start, hole height).
    blocks=[]
    for j in range(L):
        i=inv[j];blocks.append((p if j==0 else 3,rs[i],rl[i]))
        for r in inserts[j]:
            assert r in allow[j];blocks.append((2,r,3))
    m=sum(w for w,_,_ in blocks);assert m>=n and m%2
    rects=[];bar=set();P=[];c=0
    for w,r,h in blocks:
        a={( (r+y)%n, (c+x)%m) for y in range(h) for x in range(w)}
        if h==1:assert not bar;bar=a
        else:rects.append(a)
        P.extend([pairs(n,r,h)]*w);c+=w
    for u in range(n):
        missing=next(j for j in range(m) if u not in P[j]);prev=None
        for q in range(1,m):
            j=(missing+q)%m
            if u in P[j]:
                if prev is None:prev=j
                else:
                    assert (prev+1)%m==j
                    rects.append({(r,c) for r in [u,(u+1)%n] for c in [prev,j]});prev=None
            else:assert prev is None
        assert prev is None
    occupied=set(bar)
    for a in rects:assert a.isdisjoint(occupied);occupied|=a
    assert len(occupied)==n*m
    def neigh(v):
        r,c=v
        return [((r+1)%n,c),((r-1)%n,c),(r,(c+1)%m),(r,(c-1)%m)]
    index={v:i for i,a in enumerate(rects) for v in a}
    links=Counter(index[w] for v in bar for w in neigh(v) if w not in bar)
    eligible=[j for j,k in links.items() if k==1]
    assert len(eligible)==4
    count=0
    for a,b in combinations(eligible,2):
        if any(w in rects[b] for v in rects[a] for w in neigh(v)):continue
        S=bar|rects[a]|rects[b]
        if any(sum(w in S for w in neigh(v))<2 for v in S):continue
        # All other classes are rectangles, so degrees are >=2.
        assert len(rects)-1==((n-1)//2)*((m-1)//2)+(n-3)//12
        R=sum(v%2 for v in Counter(r for r,c in S).values())
        C=sum(v%2 for v in Counter(c for r,c in S).values())
        assert (3*(len(S)-4)-3*C-2*R)==10
        count+=1
    assert count==(2 if p==1 else 4),(T,d,sign,p,inserts,eligible,count)
    return count

def convolution(a,b,y):
    return sum(a[i]*b[y-i] for i in range(y+1))

def coefficient(T,d,y):
    # Coefficient in (1-3d*z)^(-2d-1)*(1-(3d+1)*z)^(-4T+2d).
    a=[comb(2*d+i,i)*(3*d)**i for i in range(y+1)]
    b=[comb(4*T-2*d-1+i,i)*(3*d+1)**i for i in range(y+1)]
    return convolution(a,b,y)

def count_bridge(n,m):
    assert n>=25 and n%12==1 and m>=n and m%2
    T=(n-1)//12;y=(m-n)//2
    return 4*n*m*sum(coefficient(T,d,y)+2*sum(coefficient(T,d,j) for j in range(y)) for d in divisors(T))

def main():
    gap_checks=attachment_checks=0
    for T in range(2,13):
        L=4*T+1
        for d in divisors(T):
            for sign in (-1,1):
                _,_,_,B,allow=expanded_gaps(T,d,sign);gap_checks+=L
                # Explicit bar-only and each choice near bar; check far-gap
                # insertions too. Multiple arbitrary allowed insertions tested.
                for p in (1,3,7):
                    zero=[[] for _ in range(L)];build(T,d,sign,p,zero);attachment_checks+=1
                    for j in (-1,0):
                        for r in allow[j]:
                            ins=[[] for _ in range(L)];ins[j]=[r];build(T,d,sign,p,ins);attachment_checks+=1
                    ins=[[A[0],A[-1]] for A in allow];build(T,d,sign,p,ins);attachment_checks+=1
                # Compare coefficient with independent bounded-composition DP.
                dp=[1,0,0,0,0,0,0]
                for A in allow:
                    w=len(A);dp=[sum(dp[k]*w**(y-k) for k in range(y+1)) for y in range(len(dp))]
                assert dp==[coefficient(T,T//d,y) for y in range(len(dp))]
    for T in range(13,51):
        for d in divisors(T):
            for sign in (-1,1):
                expanded_gaps(T,d,sign);gap_checks+=4*T+1
    print('PASS: gap checks',gap_checks,'attachment checks',attachment_checks)
    for n in (25,37,49,61,73):
        print(n,[count_bridge(n,m) for m in range(n,n+8,2)])
if __name__=='__main__':main()
