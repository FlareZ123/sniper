#!/usr/bin/env python3
"""Independent exact enumeration of abelian p-group subgroups and orbit indices.
No external libraries. Formula tested is not used to generate the subgroups.
"""
from itertools import product
from math import gcd
from functools import reduce


def partitions(n, top=None):
    if n == 0:
        yield ()
        return
    for a in range(min(n, top or n), 1-1, -1):
        for b in partitions(n-a, a):
            yield (a,)+b


def check(p, parts):
    mods = tuple(p**a for a in parts)
    G = list(product(*(range(m) for m in mods)))
    lookup = {g:i for i,g in enumerate(G)}
    N = len(G)
    add = [[lookup[tuple((x+y)%m for x,y,m in zip(g,h,mods))] for h in G] for g in G]
    def mul(i, m):
        return lookup[tuple((m*x)%q for x,q in zip(G[i],mods))]
    def mask(s):
        return sum(1<<i for i in set(s))
    def elems(b):
        while b:
            one = b & -b
            yield one.bit_length()-1
            b ^= one
    def logp(x):
        ans=0
        while x%p==0:
            x//=p; ans+=1
        assert x==1
        return ans
    cyclic=[]
    for i in range(N):
        c=[0]; j=i
        while j!=0:
            c.append(j); j=add[j][i]
        cyclic.append(c)
    subgroups={1}; todo=[1]
    while todo:
        H=todo.pop()
        hs=list(elems(H))
        # H + <g> is a subgroup; visit all generating extensions independently.
        for g in range(1,N):
            if H>>g&1: continue
            K=mask(add[i][j] for i in hs for j in cyclic[g])
            if K not in subgroups:
                subgroups.add(K); todo.append(K)
    ss=sorted(subgroups, key=lambda K:(K.bit_count(),K), reverse=True)
    soc=mask(i for i in range(N) if mul(i,p)==0)
    flag=[soc & mask(mul(i,p**j) for i in range(N)) for j in range(max(parts, default=0))]
    n=logp(N)
    checks=0; ma=1
    for H in ss:
        h=logp(H.bit_count())
        s=sum(logp((H & V).bit_count()) for V in flag)
        ds=[K for K in ss if H & K == 1]
        # All orbit products with free stabilizer contribute pure regular multiples.
        allmultiples=[N//(H.bit_count()*K.bit_count()) for K in ds]
        brute=reduce(gcd, allmultiples)
        assert brute==p**(s-h), (p,parts,H,brute,p**(s-h))
        assert ds[0].bit_count()==p**(n-s)
        # Independently construct a flag-compatible complement, then lift generators.
        S=H&soc; W=1; basis=[]
        for j in range(len(flag)-1,-1,-1):
            V=flag[j]; SW=mask(add[a][b] for a in elems(S&V) for b in elems(W))
            for w in elems(V):
                if SW>>w&1: continue
                basis.append((w,j+1))
                W=mask(add[a][b] for a in elems(W) for b in cyclic[w])
                SW=mask(add[a][b] for a in elems(S&V) for b in elems(W))
            assert SW==V
        K=1
        for w,j in basis:
            lift=next(i for i in range(N) if mul(i,p**(j-1))==w)
            K=mask(add[a][b] for a in elems(K) for b in cyclic[lift])
        assert K&H==1 and K.bit_count()==p**(n-s)
        assert K in subgroups
        ma=max(ma,brute);checks+=1
    assert ma==N//soc.bit_count()
    return checks

if __name__=='__main__':
    groups=checks=0
    for p,maxn in [(2,6),(3,4),(5,3)]:
        for n in range(maxn+1):
            for parts in partitions(n):
                c=check(p,parts); groups+=1; checks+=c
                print(p,parts,c,flush=True)
    print(f'PASS {groups} p-groups; {checks} exact subgroup rows, optimum sizes, lift witnesses; table maxima verified')
