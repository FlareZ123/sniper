#!/usr/bin/env python3
"""Exact finite diagnostic for modular-product power graph formulas."""
from collections import defaultdict
from itertools import combinations
from math import gcd, prod
import sys


def factor(n):
    p = 2
    while p*p <= n:
        k = 0
        while n % p == 0:
            n //= p
            k += 1
        if k:
            yield p, k
        p += 1
    if n > 1:
        yield n, 1


def val(x, p, k):
    a = 0
    while a < k and x % p == 0:
        x //= p
        a += 1
    return a


def check(n, e, c):
    nz, z = [], []
    feasible = True
    for p, k in factor(n):
        q = p**k
        s = val(c % q, p, k)
        if s == k:
            z.append((p,k,q,(k+e-1)//e))
        elif s % e:
            feasible = False
            break
        else:
            m, u, b = s//e, p**(k-s), (c % q)//p**s
            H = {pow(h,e,u) for h in range(u) if gcd(h,p)==1}
            if b not in H:
                feasible = False
                break
            g = (u-u//p)//len(H)
            roots = sum(h*h % u == b for h in H) if m%2==0 else 0
            nz.append((p,k,q,s,m,u,b,H,g,roots))
    powers = [pow(x,e,n) for x in range(n)]
    if not feasible:
        assert all(a*b % n != c for a in powers for b in powers)
        return n*n
    T = prod((m+1)*len(H) for p,k,q,s,m,u,b,H,g,roots in nz)
    F = prod(roots for p,k,q,s,m,u,b,H,g,roots in nz)
    Q = prod(p**(s-m//2)*g for p,k,q,s,m,u,b,H,g,roots in nz) * prod(p**(k-(t+1)//2) for p,k,q,t in z)
    S = prod((m+1)*len(H)*p**(2*s-m)*g*g for p,k,q,s,m,u,b,H,g,roots in nz) * prod(p**(2*k-t)+t*(p-1)*p**(2*k-t-1) for p,k,q,t in z)
    odd = sum(t%2 for p,k,q,t in z)
    chi = max(1, 2 if T>F else 1, Q+odd if F else 1)
    Z = [tuple(val(x%q,p,k) for p,k,q,t in z) for x in range(n)]
    groups = defaultdict(list)
    keys = []
    for x in range(n):
        key = []
        for p,k,q,s,m,u,b,H,g,roots in nz:
            a = val(x%q,p,k)
            if a > m:
                key = None
                break
            key.append((a,pow((x%q)//p**a,e,u)))
        key = None if key is None else tuple(key)
        keys.append(key)
        if key is not None:
            groups[key].append(x)
    assert len(groups) == T
    def partner(key):
        return tuple((m-a,b*pow(h,-1,u)%u) for (a,h),(p,k,q,s,m,u,b,H,g,roots) in zip(key,nz))
    assert sum(partner(key)==key for key in groups)==F
    colors = [0]*n
    clique = [0]
    seen = set()
    for key, vs in groups.items():
        if key in seen:
            continue
        other = partner(key)
        seen.update((key,other))
        if key != other:
            for x in groups[other]:
                colors[x]=1
            ends = [next(x for x in groups[k0] if all(a==k for a,(_,k,_,_) in zip(Z[x],z))) for k0 in (key,other)]
            if len(clique)<2:
                clique=ends
            continue
        core = [x for x in vs if all(a >= (t+1)//2 for a,(_,_,_,t) in zip(Z[x],z))]
        assert len(core)==Q
        for i,x in enumerate(core):
            colors[x]=i
        target = {}
        C = core[:]
        for i,(p,k,q,t) in enumerate(z):
            a0=t//2
            x = next(x for x in vs if Z[x][i]==a0 and all(j==i or Z[x][j]==k1 for j,(_,k1,_,_) in enumerate(z)))
            if t%2:
                target[i]=len(C)
                C.append(x)
            else:
                assert x in core
                target[i]=colors[x]
        assert len(set(target.values()))==len(target)
        for x in vs:
            low = [i for i,(a,(_,_,_,t)) in enumerate(zip(Z[x],z)) if a < (t+1)//2]
            if low:
                colors[x]=target[low[0]]
        if len(C)>len(clique):
            clique=C
    assert len(clique)==chi and len(set(colors))==chi
    assert all(powers[x]*powers[y]%n==c for x,y in combinations(clique,2))
    assert len(clique)==len(set(clique))
    loops=edges=0
    for x in range(n):
        for y in range(x,n):
            actual=powers[x]*powers[y]%n==c
            expected=keys[x] is not None and keys[y]==partner(keys[x]) and all(a+b>=t for a,b,(_,_,_,t) in zip(Z[x],Z[y],z))
            assert actual==expected,(n,e,c,x,y)
            if actual:
                if x==y:
                    loops+=1
                else:
                    edges+=1
                    assert colors[x]!=colors[y]
    assert loops==F*Q and 2*edges+loops==S
    assert loops>0 or chi<=2
    return n*n


if __name__ == '__main__':
    max_n = int(sys.argv[1]) if len(sys.argv)>1 else 60
    max_e = int(sys.argv[2]) if len(sys.argv)>2 else 6
    cases = pairs = 0
    for n in range(1,max_n+1):
        for e in range(1,max_e+1):
            for c in range(n):
                pairs += check(n,e,c)
                cases += 1
    print(f'PASS: {cases} triples; {pairs} ordered-pair domains; explicit clique, coloring, loop and edge counts')
