#!/usr/bin/env python3
"""Exact replay of the two-orientation adaptive reserve obstruction.

Uses literal words, independent Sardinas-Patterson closure, dynamic-programming
membership of C*, and exact rational prefix-cylinder unions. The asymptotic
bounds are analytic; finite instances are diagnostics, not the proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from collections import defaultdict, deque
import sys

p, q = F(2, 3), F(1, 3)


def family(t):
    assert t >= 4
    h, g, M = 4*t, 8*t, 16*t
    B = ({'a'*i+'b' for i in range(2,h)} | {'aba','abb'} |
         {'b'+'a'*i+'b' for i in range(1,h)} |
         {'b'*j+'a' for j in range(2,t)})
    Q = ({'a'*i+'b' for i in range(h,M)} |
         {'b'+'a'*i+'b' for i in range(h,g)} |
         {'b'*t+'a'*s+'b'*t for s in range(M,M+h+1)})
    C = B | Q | {c+'a'*M for c in B}
    return C,B,Q,h,g,M


def residuals(C):
    R = {v[len(u):] for u in C for v in C if len(v)>len(u) and v.startswith(u)}
    work = deque(R)
    while work:
        r = work.popleft()
        for c in C:
            if c.startswith(r): z=c[len(r):]
            elif r.startswith(c): z=r[len(c):]
            else: continue
            assert z, 'non-UD'
            if z not in R: R.add(z); work.append(z)
    return R


@lru_cache(None)
def mu(w):
    return p**w.count('a')*q**w.count('b')


def tail(w):
    return len(w)-len(w.rstrip('a'))


def prefix_union(words):
    minimal=[]
    for w in sorted(set(words),key=lambda w:(len(w),w)):
        if not any(w.startswith(v) for v in minimal): minimal.append(w)
    return sum(map(mu,minimal),F(0))


def neighborhoods(C,R):
    C=sorted(C)
    by_first=defaultdict(list)
    for c in C: by_first[c[0]].append(c)
    @lru_cache(None)
    def star(w):
        if not w: return True
        return any(star(w[len(c):]) for c in by_first[w[0]] if w.startswith(c))
    @lru_cache(None)
    def L(w):
        return star(w) or any(w.startswith(r) and star(w[len(r):]) for r in R)
    H={c:{tail(c)} for c in C}
    cores={c:c.rstrip('a') for c in C}
    for a_i,a in enumerate(C):
        x=cores[a]
        for b in C[a_i+1:]:
            y=cores[b]
            if x.endswith(y): z=x[:len(x)-len(y)]
            elif y.endswith(x): z=y[:len(y)-len(x)]
            else: continue
            if L(z): H[a].add(tail(b)); H[b].add(tail(a))
    return {c:tuple(sorted(h)) for c,h in H.items()}


def gaps(C):
    return {len(g) for c in C for g in c.split('b')[1:-1]}


def gap_function(C,E):
    by_i=defaultdict(list)
    for c in C:
        i=c.index('b'); by_i[i].append(c[i+1:])
    I=max(by_i)
    @lru_cache(None)
    def G(H):
        last=max(max(E,default=-1),max(H)+I)
        ans=p**(last+1)
        for s in range(max(H),last+1):
            if s in E: continue
            suffixes={v for h in H for v in by_i.get(s-h,())}
            ans+=q*p**s*(1-prefix_union(suffixes))
        return ans
    return G


def certificate(C,H,G,rho):
    @lru_cache(None)
    def factor(h):
        return G(h)/sum(p**j*rho(j) for j in h)
    return sum(mu(c)*rho(tail(c))*factor(H[c]) for c in C)/prefix_union(C)


def check(t):
    C,B,Q,h,g,M=family(t); n=38*t-5; K=22*t
    assert len(C)==n and max(map(len,C))==K and all('a' in c and 'b' in c for c in C)
    P=B|Q
    assert all(not v.startswith(u) for u in P for v in P if u!=v)
    assert residuals(C)=={'a'*M}
    Rpl=P|{'a'*M+c for c in B}|{'a'*(K+1)}
    assert len(Rpl)==n+1 and all(not v.startswith(u) for u in Rpl for v in Rpl if u!=v)
    E=gaps(C); assert E==set(range(g))|set(range(M,M+h+1))
    HF=neighborhoods(C,{'a'*M}); GF=gap_function(C,E)
    for c in B:
        j=tail(c); H=(j,j+M)
        assert HF[c]==HF[c+'a'*M]==H and GF(H)==p**(2*M+j)
    for c in Q: assert HF[c]==(0,) and GF((0,))==p**(M+h+1)
    S=sum(map(mu,B)); T=sum(map(mu,Q)); U=prefix_union(C)
    assert S==1-(1+q)*p**h-q**t
    assert T==p**h-p**M+q*(p**h-p**g)+q**(2*t-1)*p**M*(1-p**(h+1))
    assert U==S+T and U>=F(1,2)
    delta=1-sum(map(mu,C)); assert 0<delta<2*q**t
    exactF=(S*p**(2*M)+T*p**(M+h+1))/U
    boundF=2*(p**(10*t)+(1+q)*p**(2*t+1))
    assert exactF/p**K<=boundF
    CR={c[::-1] for c in C}; RR=residuals(CR)
    assert {'a','b','ab','ba'}<=RR and gaps(CR)==E
    HR=neighborhoods(CR,RR); GR=gap_function(CR,E)
    fillers={'b'*t+'a'*s+'b'*t for s in range(M,M+h+1)}
    for c in P-fillers:
        H=HR[c[::-1]]
        assert set(range(2,M))<=set(H)
        assert GR(H)<=p**(2*M+1)
    for c in CR: assert GR(HR[c])<=p**g
    UR=prefix_union(CR); assert UR>=p*q
    boundR=n*(p**(10*t+1)+2*p**(2*t))/(p*q)
    # This is the weight-independent bound, not a sampled-weight assertion.
    rawR=sum(mu(c)*p**(-tail(c))*GR(HR[c]) for c in CR)
    assert rawR/UR/p**K<=boundR
    values=[]
    for rho in [lambda j:F(1),lambda j:p**(-j),lambda j:F(2)**j,lambda j:F(1,j+1)]:
        assert certificate(C,HF,GF,rho)==exactF
        z=certificate(CR,HR,GR,rho)/p**K
        assert z<=boundR
        values.append(float(z))
    print(f't={t} n={n} K={K} delta={float(delta):.6g} forward/p^K={float(exactF/p**K):.6g} reverse/p^K={max(values):.6g} uniform R bound={float(boundR):.6g}',flush=True)


if __name__=='__main__':
    for t in range(4,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 11): check(t)
