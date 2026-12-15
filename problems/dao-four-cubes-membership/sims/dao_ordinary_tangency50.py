#!/usr/bin/env python3
"""Exact necessary-condition enumeration for the ordinary-tangency theorem.
See quartic-ordinary-tangency-agent50.md. No geometric premise is computed.
All relaxations enlarge the candidate set; integer arithmetic only.
"""
from collections import Counter
from functools import lru_cache
from itertools import product


def choose2(n):
    return n * (n - 1) // 2


def ceildiv(a, b):
    return -((-a) // b)


def bmy(sigmas, tangencies):
    # 3 lines from each of the two largest partitions, all 6 skew.
    m = 3 * sum(sorted(sigmas)[-2:])
    return 676 * 8 * m + 351 * 25 * tangencies <= 2976 * 25 * 8


def all_lanes():
    # d: repeated excess, h: high-multiplicity deficit, l: simple lines.
    # W >= ceil(h/2), H <= floor(h/2); use these weaker bounds.
    for d in range(17):
        for h in range(max(d, 1)):
            W, H = (h + 1) // 2, h // 2
            for l in range(17):
                rem = 25 - l - 2*d + h
                if rem < 0 or rem % 3:
                    continue
                w = l + 2*d - 16
                for t in range(9):
                    for T in range(t, 9):
                        if l > 16 - 2*T or 2*w + 3*t < 4*W:
                            continue
                        if d == 0 and (l != 16 or T):
                            continue
                        n = sum(max(0, 16 - 2*k - l - 4*H) for k in (t,T))
                        if n > choose2(d-h):
                            continue
                        yield (d,l,h,t,T)


def triples(lanes, exact_degree=None):
    by_d = {d: [x for x in lanes if x[0] == d] for d in range(17)}
    for d1 in range(17):
        for d2 in range(d1,17-d1):
            for d3 in range(d2,17-d1-d2):
                if exact_degree is not None and d1+d2+d3 != exact_degree:
                    continue
                for a in by_d[d1]:
                    for b in by_d[d2]:
                        if a[1]+b[1] > 24:
                            continue
                        for c in by_d[d3]:
                            tr = (a,b,c)
                            if a[1]+b[1]+c[1] > 24:
                                continue
                            sig = [25-2*x[0]+x[2] for x in tr]
                            if bmy(sig,sum(x[3]+x[4] for x in tr)):
                                yield tr


def stage_one(lanes):
    # For fixed d,l,h only the smallest t+T matters in BMY.
    minimum = {}
    for x in lanes:
        k=x[:3]
        if k not in minimum or sum(x[3:]) < sum(minimum[k][3:]):
            minimum[k] = x
    count=Counter()
    for tr in triples(list(minimum.values())):
        d=sum(x[0] for x in tr)
        count[d]+=1
        assert d >= 15, tr
        if d == 15:
            assert all(x[2] == 0 for x in tr), tr
    assert count[15] > 0 and count[16] > 0
    print('Stage 1:',len(minimum),'compressed lanes;',dict(sorted(count.items())))


@lru_cache(None)
def contacts(a,b):
    # Two smooth coefficient curves have intersection number 2.
    # Their two shared blowup centers have multiplicities m,n;
    # x,y are the remaining intersection sums on their separate chains.
    out=[]
    for m in range(1,min(a,b)+1):
        for n in range(min(m,min(a,b)-m)+1):
            x,y=a-m-n,b-m-n
            if n==0 and (x or y):
                continue
            if int(x>0)+int(y>0)>n:
                continue
            out.append((m,n,x,y))
    return out


@lru_cache(None)
def tangent_models(S,d):
    # u=I(a,Lj)/2, v=I(b,Li)/2; e,f=I(E,Li),I(E,Lj).
    # The residual degree-one divisor E meets D_s with multiplicity >= m.
    # Keep the largest possible doubled genus gain for each cost tuple.
    out={}
    for u in range(1,S+1):
        for v in range(1,S+1):
            for e,f in ((1,1),(2,2),(2,3),(3,2),(2,4),(4,2)):
                for a,b in product(contacts(v+e,2*u),contacts(2*v,u+f)):
                    m=ceildiv(1+3*min(a[0],b[0]),2)
                    if m>d or m>min(1+3*u,1+3*v):
                        continue
                    iab=a[0]*b[0]+a[1]*b[1]+min(a[2],b[2])+min(a[3],b[3])
                    lb=max(choose2(m),ceildiv(3*iab-2*(u+v)+2*m,4))
                    gain=3*(u+v)-2*lb
                    k=(u,v,e,f,m)
                    out[k]=max(gain,out.get(k,gain))
    return list(out.items())


@lru_cache(None)
def pair_gain(d,l,t):
    # S = sum u (or v) + twice the other contact extras.
    w=l+2*d-16
    if w%3:
        return {}
    S=2*w//3+t
    if S<0 or l>16-2*t:
        return {}
    dp={(0,0,0,0,0):0}
    all_dp=dict(dp)
    models=tangent_models(S,d)
    for _ in range(min(t,d//2,4)):
        nxt={}
        for a,g in dp.items():
            for b,h in models:
                k=tuple(x+y for x,y in zip(a,b))
                if k[0]>S or k[1]>S or k[2]>4 or k[3]>4 or k[4]>d:
                    continue
                nxt[k]=max(g+h,nxt.get(k,g+h))
        if not nxt:
            break
        for k,g in nxt.items():
            all_dp[k]=max(g,all_dp.get(k,g))
        dp=nxt
    out={}
    for (u,v,e,f,m),g in all_dp.items():
        if (S-u)%2 or (S-v)%2:
            continue
        out[m]=max(g,out.get(m,g))
    return out


@lru_cache(None)
def square_lane(d,l,t,T):
    # Sum of genus contributions is >= baseline - (gain1+gain2)/2.
    baseline=8*d-32+t+T+2*l
    p,q=pair_gain(d,l,t),pair_gain(d,l,T)
    return any(m+n<=d and 2*baseline-g-h<=2*choose2(d)
               for m,g in p.items() for n,h in q.items())


def stage_two(lanes):
    raw={tuple(sorted(tr)) for tr in triples([x for x in lanes if x[2]==0],15)}
    survivors=[tr for tr in raw if all(square_lane(x[0],x[1],x[3],x[4]) for x in tr)]
    assert len(raw)>0
    assert not survivors,survivors[:4]
    print('Stage 2:',len(raw),'uncompressed degree-15 triples;',len(survivors),'survivors')


if __name__=='__main__':
    lanes=list(all_lanes())
    stage_one(lanes)
    stage_two(lanes)
    # d=16 gives 16 tangencies by local radial lifting; 2 sigma >=86.
    assert 676*8*86+351*25*16 > 2976*25*8
    print('PASS: all ordinary-tangency scalar lanes excluded under geometric premises')
