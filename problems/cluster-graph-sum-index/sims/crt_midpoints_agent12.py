"""Exact diagnostics for CRT + interval missing-midpoint construction."""
from itertools import product, combinations
from math import prod, gcd


def centers(limit):
    out = [0]
    while 2*out[-1]+1 <= limit:
        out.append(2*out[-1]+1)
    return out


def low_color(length, E):
    col = [-1]*length
    col[0] = 0
    for e in E[1:]:
        assert 2*e < length and col[e] == -1
        col[e] = 0
        for x in range(e):
            y = 2*e-x
            if col[x] == -1 and col[y] == -1:
                col[x], col[y] = 0, 1
            elif col[x] == -1:
                col[x] = 1-col[y]
            elif col[y] == -1:
                col[y] = 1-col[x]
            else:
                assert col[x] != col[y]
    return [max(c, 0) for c in col]


def modular_color(L):
    assert L >= 3 and L % 2 == 1
    h = (L-1)//2
    E = centers(h//4)
    a = E[-1]
    col = low_color(h+1, E)
    col += [1+(x%2) if x <= h+2*a else 2 for x in range(h+1,L)]
    return E, col


def odd_primes(count):
    ps = []
    p = 3
    while len(ps) < count:
        if all(p % q for q in range(2, int(p**0.5)+1)):
            ps.append(p)
        p += 2
    return ps


def floor_root(t, d):
    lo, hi = 0, t+1
    while hi-lo > 1:
        m = (lo+hi)//2
        if m**d <= t:
            lo = m
        else:
            hi = m
    return lo


def construction(d, t, moduli=None, Q=None):
    m = floor_root(t,d)
    if moduli is None:
        moduli = []
        for p in odd_primes(d-1):
            L = p
            assert L <= m
            while L*p <= m:
                L *= p
            moduli.append(L)
    if Q is None:
        Q = 2*(m//2)
    assert len(moduli)==d-1 and Q >= 2 and Q%2==0
    assert all(gcd(x,y)==1 for x,y in combinations(moduli,2))
    M = prod(moduli)
    N = Q*M
    assert N <= t
    moddata = [modular_color(L) for L in moduli]
    Etop = centers(Q//2-1)
    top = low_color(Q,Etop)
    groups = [[] for _ in range(4*d)]
    for x in range(N):
        j = next((2*i+col[x%L]-1 for i,(L,(_,col)) in enumerate(zip(moduli,moddata)) if col[x%L]), 2*(d-1)+top[x//M])
        groups[2*j+x%2].append(x)
    next_label = [N, N+1]
    for j,A in enumerate(groups):
        p = j%2
        while len(A) < t:
            A.append(next_label[p]); next_label[p] += 2
    assert next_label == [4*d*t,4*d*t+1]
    inv = [M//L * pow(M//L,-1,L) for L in moduli]
    R = {sum(x*w for x,w in zip(rs,inv))%M for rs in product(*(E for E,_ in moddata))}
    E = {q*M+r for q in Etop for r in R}
    assert len(E)==len(Etop)*prod(len(F) for F,_ in moddata)
    assert all(2*c<N for c in E)
    return groups,E,moddata


def check(d,t,moduli=None,Q=None,full=False):
    groups,E,_ = construction(d,t,moduli,Q)
    assert sorted(x for A in groups for x in A)==list(range(4*d*t))
    nchecks = 0
    for j,A in enumerate(groups):
        assert len(A)==t and all(x%2==j%2 for x in A)
        if full:
            for x,y in combinations(A,2):
                assert (x+y)//2 not in E
                nchecks += 1
        else:
            S=set(A)
            for e in E:
                for x in A:
                    y=2*e-x
                    assert y==x or y not in S
                    nchecks += 1
    return len(E),nchecks


def main():
    modchecks=0
    for L in range(3,2000,2):
        E,col=modular_color(L)
        for e in E:
            assert col[e]==0
            for x in range(L):
                y=(2*e-x)%L
                assert x==y or col[x]!=col[y]
                modchecks+=1
    cnt=checks=0
    for d in range(1,4):
        for t in range(max(2, (2 if d==1 else odd_primes(d-1)[-1])**d), min(600, max(2, (2 if d==1 else odd_primes(d-1)[-1])**d)+150)):
            _,c=check(d,t,full=True)
            cnt+=1;checks+=c
    # Nontrivial modular center products with independently selected coprime moduli.
    for d,mods,Q in [(2,[17],16),(2,[33],32),(3,[17,19],16),(3,[33,35],32),(4,[17,19,23],16)]:
        t=prod(mods)*Q+7
        # All old labels lie below t; new labels cannot restore a center.
        # Avoid quadratic enumeration on the larger padded instances.
        groups,E,_=construction(d,t,mods,Q)
        assert len(E)>1
        N=prod(mods)*Q
        for A in groups:
            old={x for x in A if x<N}
            for e in E:
                for x in old:
                    assert 2*e-x==x or 2*e-x not in old
                    checks+=1
        cnt+=1
        print('d,t,missing',d,t,len(E))
    print('PASS modular incidences',modchecks,'constructions',cnt,'checks',checks)


if __name__=='__main__':
    main()
