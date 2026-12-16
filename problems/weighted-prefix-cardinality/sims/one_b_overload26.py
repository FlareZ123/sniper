#!/usr/bin/env python3
"""Exact inventory tests for cumulative overload (standard library)."""
from itertools import product
from math import comb
from random import Random


def overload(c):
    n = D = 0
    for k, v in sorted(c.items()):
        n += v
        D = max(D, n-k)
    return n, D


def axis_greedy(c):
    C = D = h = H = l = 0
    for k, v in sorted(c.items()):
        g = k-l
        H += g*h + g*(g-1)//2
        h += g
        q = max(0, v-h)
        H -= 2*q
        if H < 0:
            return None
        h -= v-q
        D += q
        C += v
        l = k
        assert h == k-C+D
    return C+D+1


def rank_two(c, N, axis_only=False):
    # key = (axis stop depth or 0, split units); value = max rank-two stock
    states = {(0, 0): 0}
    C = l = 0
    for k, v in sorted(c.items()):
        g = k-l
        out = {}
        for (t, S), H in states.items():
            z = int(t > 0)
            h = (t if z else l)-C+2*z+S
            ha = h+g*(1-z)
            Ha = H+g*h+(1-z)*g*(g-1)//2
            for x0 in range(1+int(not axis_only and not t and v>=2)):
                for q in range(max(0,v-2*x0-ha),v-2*x0+1):
                    if 2*q > Ha:
                        break
                    key = (k if x0 else t,S+q)
                    out[key] = max(out.get(key,-1),Ha-2*q)
        states = out
        l = k
        C += v
    values = []
    for (t,S),H in states.items():
        if not t:
            values.append(C+S+1)
        else:
            h = t-C+2+S
            Ha = H+(N-l)*h
            x1 = min(2,h)
            if 2*(2-x1) <= Ha:
                values.append(C+S-1+4-x1)
    return min(values,default=None)


def cap_opt(c,N,r,M=None):
    # exact rank-capped joint minimum, with optional budget clipping
    events = sorted(c.items())+[(N,2)]
    if M is None:
        M = sum(2**k for k,_ in events)
    states = {(0,(1,)+(0,)*r)}
    l = 0
    for k,v in events:
        g = k-l
        b = [comb(g,j) if j<=g else 0 for j in range(r+1)]
        out = set()
        for used,h in states:
            R = M-used
            ha = [min(R,sum(h[i]*b[j-i] for i in range(j+1))) for j in range(r+1)]
            def choose(j,rem,num,x):
                if j==r+1:
                    if rem==0:
                        yield num,tuple(min(R-num,a-u) for a,u in zip(ha,x))
                    return
                coin=2**(r-j)
                for a in range(min(ha[j],rem//coin,R-num)+1):
                    yield from choose(j+1,rem-a*coin,num+a,x+[a])
            for num,stock in choose(0,v*2**(r-1),0,[]):
                out.add((used+num,stock))
        states = out
        l = k
        if not states:
            return None
    return min((used for used,h in states),default=None)


def sp(words):
    C=set(words)
    R={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    seen=set()
    while R-seen:
        if '' in R:
            return False
        seen |= R
        R={v[len(u):] for s in R for w in C for u,v in [(s,w),(w,s)] if v.startswith(u)}
    return True


def main():
    pairs=[(i,j) for i,J in [(0,[0,1,7,13,14]),(3,[0,2,4,6]),(8,[0,2,4,6]),(11,[0,1,2])] for j in J]
    for M in (1,2,3,4,6,12,32):
        from collections import Counter
        words={'a'*(M*i+d)+'b'+'a'*(M*j) for i,j in pairs for d in range(M)}
        c=dict(Counter(map(len,words)))
        assert len(words)==16*M and max(c)==15*M and sp(words)
        assert overload(c)==(16*M,M) and axis_greedy(c)==17*M+1
        assert rank_two(c,15*M+1)==17*M+1
    assert rank_two({1:1,3:3},4)==6
    assert rank_two({1:1,3:3},4,True) is None
    assert cap_opt({1:1,3:3},4,4)==6
    checked=0
    for K in range(1,5):
        for p in product(*(range(k+1) for k in range(1,K+1))):
            if not p[-1]: continue
            c={k:v for k,v in enumerate(p,1) if v}
            N=K+1
            n,D=overload(c); lower=n+D+1
            full=cap_opt(c,N,N)
            rt=rank_two(c,N)
            assert rt==cap_opt(c,N,2)
            if full is not None:
                assert full>=lower
                assert (full==lower)==(rt==lower)
            for s in range(3):
                M=lower+s
                z=cap_opt(c,N,s+2,M)
                assert (z is not None)==(full is not None and full<=M), (c,N,s,z,full)
                if z is not None: assert z==full
            gr=axis_greedy(c)
            if gr is not None: assert full==gr==lower
            checked+=1
    rng=Random(261214)
    gaps=0
    for _ in range(100):
        c={k:rng.randint(1,min(k,3)) for k in sorted(rng.sample(range(1,24),rng.randint(1,4)))}
        N=max(c)+rng.randint(1,6)
        assert rank_two(c,N)==cap_opt(c,N,2)
        gaps+=1
    print('amplified Shor M=1,2,3,4,6,12,32: exact lower and greedy + rank-two certificate pass')
    print('scalar axis-sacrifice example: exact optimum 6')
    print('full-stock small profiles:',checked,'; gap-compressed rank-two comparisons:',gaps)

if __name__=='__main__':main()
