#!/usr/bin/env python3
"""Exact rational diagnostics for nonuniform pending-excursion renewal."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from random import Random
ZERO, ONE = F(0), F(1)


def mul(p,q):
    out=[ZERO]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): out[i+j]+=x*y
    return out


def add_scaled(p,q,scale=ONE):
    p += [ZERO]*max(0,len(q)-len(p))
    for i,x in enumerate(q): p[i]+=scale*x


def trimmed(p):
    while p and not p[-1]: p.pop()
    return p


def carry(c,kind):
    l,r=kind
    return tuple(max(0,h+(l<=i)+(r<=i)-1) for i,h in enumerate(c))


def phase(c):
    return next((i for i,h in enumerate(c) if h),len(c))


def stirling(n):
    if n==0: yield ()
    else:
        for w in stirling(n-1):
            for p in range(len(w)+1): yield w[:p]+(n,n)+w[p:]


def types_of(w,cuts):
    locations=[[] for _ in range(len(w)//2)]
    for t,k in enumerate(w): locations[k-1].append(sum(t>=cut for cut in cuts))
    return tuple(tuple(x) for x in locations)


def walk(e, H):
    p = {1: ONE}
    s, r = [ONE], [ZERO]
    for t in range(1,H+1):
        q = defaultdict(F)
        dead = ZERO
        for h, w in p.items():
            q[h+1] += w*e
            if h == 1:
                dead += w*(1-e)
            else:
                q[h-1] += w*(1-e)
        p = q
        r.append(dead); s.append(sum(p.values()))
        assert s[t]+sum(r) == 1
        assert s[t] <= (4*e)**((t+1)//2)
    if e <= F(1,8):
        assert sum(s[:H]) <= 1+16*e
    return s,r


def polys(es, H, theta):
    B, prod = [], [ONE]
    for e in reversed(es):
        s,r = walk(e,H)
        S = s[:H]
        D = [theta*x for x in r]; D[H] += s[H]
        add_scaled(B, mul(prod, [ZERO]+[e*x for x in D]))
        prod = mul(prod,[ONE]+[e*x for x in S])
    prod[0] -= 1
    return trimmed(B), trimmed(prod)


def literal_chain(es,H,theta):
    pending = {(j,1,0): e for j,e in enumerate(es)}
    B,C = [ZERO,ZERO],[ZERO]
    while pending:
        C.append(sum(pending.values()))
        nxt,done = defaultdict(F),ZERO
        for (j,h,t), w in pending.items():
            for k in range(j):
                nxt[k,1,0] += w*es[k]
            e = es[j]
            for hh,p in ((h+1,e),(h-1,1-e)):
                if hh==0: done += w*p*theta
                elif t==H-1: done += w*p
                else: nxt[j,hh,t+1] += w*p
        B.append(done); pending=nxt
    return trimmed(B),trimmed(C)


def params(d):
    P = [F(i+17,d+17)**2 for i in range(d+1)]
    es = [1-P[j]/P[j+1] for j in range(d)]
    E = P[0]+sum((P[j+1]-P[j])**2/P[j+1] for j in range(d))
    assert E == 1-sum(P[j]*es[j] for j in range(d))
    assert E <= F(17**2+4*d,(d+17)**2)
    assert max(es)<=F(1,8)
    return P,es


def row(c,P,es):
    d=len(c); h=phase(c); weights=[]
    for j in range(d+1):
        cc=carry(c,(j,j)); vr=ONE
        for i in range(d):
            vr *= (P[i]/P[i+1])**(c[i]-cc[i])
        w=(es[j]*P[j] if j<d else ONE)*vr
        want=es[j] if j<h else P[h]*(1/P[j]-1/P[j+1]) if j<d else P[h]
        assert w==want
        weights.append(w)
    assert sum(weights[h:])==1
    if h<d: assert weights[h]==es[h] and sum(weights[h+1:])==1-es[h]
    return weights


def step(c,p,kind,H):
    l,r=kind; cc=carry(c,kind)
    if l!=r: return cc,None,False
    if l<phase(c):
        assert p is None or l<p[0]
        return cc,(l,0),False
    if p is None: return cc,None,False
    j,t=p; assert phase(c)==j and c[j]>0
    if not cc[j]: return cc,None,True
    if t==H-1: return cc,None,False
    return cc,(j,t+1),False


def full_dp(P,es,H,theta,c0,m):
    B,C=map(sum,polys(es,H,theta)); dp={(c0,None):ONE}
    for t in range(1,m+1):
        nxt=defaultdict(F)
        for (c,p),w in dp.items():
            for j,a in enumerate(row(c,P,es)):
                cc,pp,hit=step(c,p,(j,j),H)
                nxt[cc,pp]+=w*a*(theta if hit else 1)
        dp=nxt
        assert sum(dp.values()) <= (1+C)*(1+B)**t
        assert sum(w for (_,p),w in dp.items() if p is None) <= (1+B)**t


def marks(types,d,H):
    c=(0,)*d;p=None;states=[c]; selected=[];first=None
    for t,k in enumerate(types):
        cc,pp,hit=step(c,p,k,H)
        if hit: selected.append((p[0],first,t))
        if pp is not None and pp[1]==0: first=t
        c,p=cc,pp; states.append(c)
    short=set()
    for i in range(d):
        start=None
        for t,k in enumerate(types):
            if states[t][i]==0<states[t+1][i]: start=t
            if states[t][i]>0==states[t+1][i]:
                assert start is not None
                size=t-start+1
                if size<=H+1 and size%2==0 and all(l==r for l,r in types[start:t+1]):
                    short.add((i,start,t))
                start=None
    assert len(set(selected))==len(selected) and set(selected)<=short
    return len(selected)


def main():
    chains=rows=dp=literal=marked=0
    for d in range(1,9):
        P,es=params(d); theta=F(1,(d+1)**5)
        for H in (1,3,7):
            assert polys(es,H,theta)==literal_chain(es,H,theta)
            chains+=1
        # Actual asymptotic horizon, defined by 2**L >= (d+1)**5.
        L=((d+1)**5-1).bit_length(); H=2*L-1
        B,C=map(sum,polys(es,H,theta))
        assert B<=2*theta*C
        for e in es:
            s,r=walk(e,H);assert s[-1]<=theta
        if d<=5:
            for c in combinations_with_replacement(range(3),d):
                row(c,P,es);rows+=1
        if d<=3:
            for c in combinations_with_replacement(range(3),d):
                full_dp(P,es,5,theta,c,7);dp+=1
    for n in range(2,6):
        for word in stirling(n):
            for d in range(1,min(n-1,3)+1):
                for cuts in combinations(range(2,2*n,2),d):
                    marked+=marks(types_of(word,cuts),d,7);literal+=1
    rng=Random(20261210)
    for _ in range(5000):
        d=rng.randrange(1,9);H=rng.choice((1,3,5,9,15))
        types=[tuple(sorted((rng.randrange(d+1),rng.randrange(d+1))))
               if rng.randrange(4)==0 else (j,j)
               for j in (rng.randrange(d+1) for _ in range(rng.randrange(1,40)))]
        marked+=marks(types,d,H)
    print(f'PASS chains={chains} rows={rows} full_DP={dp} literal_word_cuts={literal} random_mixed=5000 marked_returns={marked}')

if __name__=='__main__':main()
