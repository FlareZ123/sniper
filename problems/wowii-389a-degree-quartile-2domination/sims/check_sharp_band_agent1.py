#!/usr/bin/env python3
"""Exact scalar and unbounded-family checks for cut-aware degree-band alteration."""
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from functools import lru_cache

P = tuple(F(x, 1000) for x in (
    376,329,294,266,244,226,211,197,186,176,167,159,151,145,139,
    134,129,124,120,116,112,109,106,103,100,97,95,92,90,88))
TAIL = F(85, 1000)


def band(d):
    assert d >= 3
    return -1 if d <= 6 else min((d-7)//2, len(P))


def p_of(i):
    assert i >= 0
    return P[i] if i < len(P) else TAIL


@lru_cache(None)
def H(d, r, p):
    t, z = 1-p, 1-2*p
    return max((z if r else t)*z**j*t**(d-r-2*j)*
               (1+(2*j+r)*p/z+(d-r-2*j)*p/t)
               for j in range((d-r)//2+1))


@lru_cache(None)
def excess(i):
    l, p = 7+2*i, p_of(i)
    return max(F(0), *(H(d, 0, p)-H(d, 1, p) for d in (l, l+1)))


@lru_cache(None)
def match_price(i):
    l = 7+2*i
    return excess(i)*F(l+1, l*(l+2)) if i < len(P) else F(0)


def influence(p):
    return (1-p)*max(F(1,2), 2*p)


@lru_cache(None)
def weight(d, sharp=True):
    i = band(d)
    if i < 0: return F(1,2)
    p = p_of(i)
    if i == len(P): return p+H(67, 0, p)
    return p+H(d, 1, p)+excess(i)/F(7+2*i+2*sharp)


def envelope(q, sharp=True):
    return sum((weight(d, sharp) for d in range(3, 4*q-5)), F(0))


def zero_one(ps):
    z, o = F(1), F(0)
    for x in ps:
        z, o = z*(1-x), o*(1-x)+z*x
    return z, o


def direct_group(p, a, b):
    m = a+b
    assert m >= 1
    a0 = F(int(a == 0)+int(b == 0), 2)
    a01 = F(int(a <= 1)+int(b <= 1), 2)
    b0, b01 = (1-p)**m, (1-p)**m+m*p*(1-p)**(m-1)
    return (1-p)*max(F(0), a0-b0, a01-b01)


def group_price(p, a, b):
    return min(direct_group(p,a,b), influence(p)*p*(a+b-1))


def cut_and_components(adj, ids):
    lows = [v for v in range(len(adj)) if ids[v] < 0]
    L = {v: [u for u in adj[v] if ids[u] < 0] for v in lows}
    color = {v: v % 2 for v in lows}
    # Each flip strictly increases the low cut size, so this terminates.
    while True:
        changed = False
        for v in lows:
            if 2*sum(color[u] != color[v] for u in L[v]) < len(L[v]):
                color[v] ^= 1
                changed = True
        if not changed: break
    comp = {}
    for v in lows:
        if v in comp: continue
        comp[v] = v
        Q = deque([v])
        while Q:
            u = Q.popleft()
            for w in L[u]:
                if w not in comp: comp[w] = v; Q.append(w)
    return color, comp, L


def certificate(adj):
    n = len(adj)
    ds = list(map(len,adj))
    assert min(ds) >= 3
    assert all(v not in adj[v] and all(v in adj[u] for u in adj[v])
               for v in range(n))
    ids = list(map(band,ds))
    color, comp, L = cut_and_components(adj, ids)
    low = dup = grad = match = F(0)
    old_low = old_dup = old_grad = old_match = F(0)
    for v in range(n):
        i = ids[v]
        if i < 0:
            k = sum(color[u] != color[v] for u in L[v])
            c = ds[v]-len(L[v])
            assert 2*k >= len(L[v])
            if k == 0: low += F(1,2)
            elif k == 1:
                x = F(1,2)
                for u in adj[v]:
                    if ids[u] >= 0: x *= 1-p_of(ids[u])
                low += x
            if len(L[v]) == 0: old_low += F(1,2)
            elif len(L[v]) <= 2: old_low += F(1,2)*(1-TAIL)**c
            continue
        p = p_of(i)
        groups = defaultdict(lambda: [0,0])
        for u in adj[v]:
            if ids[u] < 0: groups[comp[u]][color[u]] += 1
            elif p > p_of(ids[u]):
                gap = p-p_of(ids[u])
                grad += influence(p)*gap
                old_grad += gap
        for a,b in groups.values():
            dup += group_price(p,a,b)
            old_dup += p*(a+b-1)
        if i < len(P):
            c = sum(ids[u] != i for u in adj[v])
            match += match_price(i)*c
            old_match += excess(i)*F(c,7+2*i)
    prices = (low,dup,grad,match)
    old_prices = (old_low,old_dup,old_grad,old_match)
    assert low <= old_low
    assert dup <= F(47,100)*old_dup and grad <= F(47,100)*old_grad
    assert match <= old_match
    new = sum((weight(d) for d in ds),F(0))+sum(prices)
    old = sum((weight(d,False) for d in ds),F(0))+sum(old_prices)
    assert new <= old
    return new, old, prices, old_prices


def fixture(M, clustered):
    """Connected saturated q=9; all degree-3 vertices lie on a low even cycle."""
    assert M >= 64 and M % 8 == 0
    adj = [set() for _ in range(28*M)]
    def off(d): return (d-3)*M
    def add(a,b):
        assert a != b and b not in adj[a]
        adj[a].add(b); adj[b].add(a)
    def rem(a,b):
        adj[a].remove(b); adj[b].remove(a)
    def switch(a,b,c,e):
        rem(a,b); rem(c,e); add(a,c); add(b,e)
    for d in range(3,31):
        o = off(d)
        for k in range(1,d//2+1):
            for j in range(M): add(o+j,o+(j+k)%M)
        if d%2:
            for j in range(M//2): add(o+j,o+j+M//2)
    # Preserve the cycle in every degree class. Consecutive classes 4..30
    # are connected by disjoint length-two swaps (within classes).
    for d in range(4,30):
        o, h = off(d), off(d+1)
        switch(o+4,o+6,h,h+2)
    if not clustered:
        # One low neighbor at each degree-seven vertex.
        for j in range(M//2):
            switch(j,j+M//2,off(7)+2*j,off(7)+(2*j+3)%M)
    else:
        # Two same-parity low neighbors at each even degree-fifteen vertex.
        # Delete the entire length-four cycle in each residue 0 or 2 mod 4.
        for parity in (0,1):
            for k in range(M//4):
                j = 2*k+parity
                h = 4*k+2*parity
                switch(j,j+M//2,off(15)+h,off(15)+(h+4)%M)
    # Further long high/high swaps: M/2 cross incidences at each end.
    for k in range(M//4):
        j = 2*k+1
        switch(off(7)+j,off(7)+(j+3)%M,
               off(29)+j,off(29)+(j+3)%M)
    assert Counter(map(len,adj)) == {d:M for d in range(3,31)}
    assert all(len([u for u in adj[v] if u<M]) == 2 for v in range(M))
    seen={0}; Q=deque([0])
    while Q:
        for u in adj[Q.popleft()]:
            if u not in seen: seen.add(u); Q.append(u)
    assert len(seen)==len(adj)
    return adj


def edge_cost(i,j):
    p,r = p_of(i), p_of(j)
    return influence(max(p,r))*abs(p-r)+match_price(i)+match_price(j)


def family_price(clustered):
    # M cross edges from degree-three cycle to one high band, M/2 long
    # high/high edges, two edges d6--d7, and two per high-band boundary.
    variable = match_price(band(15 if clustered else 7))+edge_cost(band(7),band(29))/2
    constant = 2*match_price(band(7))
    for d in range(7,30):
        i,j = band(d),band(d+1)
        if i!=j: constant += 2*edge_cost(i,j)
    return variable,constant


def main():
    assert all(F(0)<p<F(1,2) and influence(p)<F(47,100) for p in (*P,TAIL))
    assert all(a>b for a,b in zip((*P,TAIL),(*P,TAIL)[1:]))
    assert all(weight(d)>=weight(d+1) for d in range(3,67))
    for q in (4,*range(9,19)):
        B=envelope(q)
        assert B<q and B<envelope(q,False)
        print(f'q={q:2d} base={float(B):.12f} margin={float(q-B):.12f}')
    assert 4-envelope(4)>F(286,1000)
    assert 9-envelope(9)>F(103,1000)
    corners=groups=0
    for p in (*P,TAIL):
        b=2*p
        for k in range(1,81):
            assert k*b*(1-b)**(k-1)<=max(F(1,2),b)
            corners+=1
        for m in range(1,31):
            b0,b1=zero_one([p]*m)
            assert b0==(1-p)**m and b1==m*p*(1-p)**(m-1)
            for a in range(m+1):
                c=m-a
                a0=F(int(a==0)+int(c==0),2)
                a01=F(int(a<=1)+int(c<=1),2)
                for z,o in ((F(1),F(0)),(F(0),F(1)),(F(1,4),F(1,2))):
                    assert (1-p)*((a01-b0-b1)*z+(a0-b0)*o)<=direct_group(p,a,c)
                assert group_price(p,a,c)<=influence(p)*p*(m-1)
                groups+=1
        if p<=F(1,4): assert group_price(p,2,0)==0
        z,o=zero_one([p,2*p,p/2])
        for x,y in ((p/3,p),(p,2*p)):
            zz,oo=zero_one([p,2*p,p/2,x])
            zz2,oo2=zero_one([p,2*p,p/2,y])
            assert (zz+oo)-(zz2+oo2)==(y-x)*o
    print(f'PASS {corners} exact corner values, {groups} low-group profiles and signed influence identities')
    for clustered in (False,True):
        v,c=family_price(clustered)
        assert v+c/64<F(7,100)
        assert envelope(9)+v+c/64<9
        for M in (64,96,128):
            adj=fixture(M,clustered)
            assert sorted(map(len,adj))[(len(adj)-1)//4]==9
            new,old,prices,old_prices=certificate(adj)
            assert prices[:2]==(0,0)
            assert sum(prices)==v*M+c
            assert new<9*M<old
            if clustered: assert old_prices[1]>=P[band(15)]*M/2
            print(f'family clustered={clustered} M={M} bound/M={float(new/M):.12f} old/M={float(old/M):.12f}')
    print('PASS: all-order analytic family budget (M>=64, 8|M); six literal fixtures')

if __name__=='__main__': main()
