"""Exact diagnostics for universal modular invisibility; Python standard library."""
from itertools import product, combinations
from math import comb, gcd, lcm, prod
from random import Random
from collections import Counter


def elems(shape):
    return list(product(*(range(n) for n in shape)))


def torsion(shape, d):
    return prod(gcd(n, d) for n in shape)


def counts(shape, n, edges):
    E = elems(shape)[1:]
    count = 0
    for labels in product(E, repeat=len(edges)):
        w = [[0] * len(shape) for _ in range(n)]
        for (u, v), a in zip(edges, labels):
            for i, x in enumerate(a):
                w[u][i] = (w[u][i] + x) % shape[i]
                w[v][i] = (w[v][i] + x) % shape[i]
        count += all(w[u] != w[v] for u, v in edges)
    return count


def star_formula(shape, d):
    h = prod(shape)
    Q = h - 1
    a = [0]
    for m in range(d):
        a.append(Q ** m - a[-1])
    return Q ** d + sum((-1) ** j * comb(d, j) * (
        Q * a[d-j] + (-1) ** (d-j) * (torsion(shape, j-1)-1))
        for j in range(1, d+1))


def primary_indices(h):
    q = 2
    while q*q <= h:
        if h % q == 0:
            x = 1
            while h % q == 0:
                h //= q
                x *= q
                yield x
        q += 1
    if h > 1:
        yield h


def torsion_gcd(a,b):
    h=prod(a)
    assert h==prod(b)
    return gcd(*(torsion(a,d)-torsion(b,d) for d in primary_indices(h)))


def connected(nbs, mask):
    if not mask: return False
    seen = todo = mask & -mask
    while todo:
        t=todo & -todo; todo-=t
        z=nbs[t.bit_length()-1] & mask & ~seen
        seen |= z; todo |= z
    return seen==mask


def nsis_profile(nl, nr, edges):
    """Bivariate profile by number of removed vertices on each side."""
    n=nl+nr; nbs=[0]*n
    for u,v in edges:
        nbs[u]|=1<<v; nbs[v]|=1<<u
    L=(1<<nl)-1; R=(1<<nr)-1; full=(1<<n)-1
    p=Counter()
    for a in range(L+1):
        ban=0; s=a
        while s:
            t=s & -s; s-=t; ban |= nbs[t.bit_length()-1]>>nl
        avail=R & ~ban; b=avail
        while True:
            if connected(nbs,full^(a|(b<<nl))):p[a.bit_count(),b.bit_count()]+=1
            if not b:break
            b=(b-1)&avail
    return p


def leading_profile(a,b,nl,nr,edges):
    D=torsion_gcd(a,b); scale=D & -D
    return sum(c*((torsion(a,abs(nl-nr-i+j))-torsion(b,abs(nl-nr-i+j)))//scale)
               for (i,j),c in nsis_profile(nl,nr,edges).items())%2


def cubic_profiles():
    rng=Random(70); num=0
    for n in range(3,13):
        for trial in range(8):
            E={(i,n+(i+j)%n) for i in range(n) for j in range(3)}
            for _ in range(160):
                (a,b),(c,d)=rng.sample(sorted(E),2)
                if a!=c and b!=d and (a,d) not in E and (c,b) not in E:
                    E.remove((a,b));E.remove((c,d));E.update(((a,d),(c,b)))
            p=nsis_profile(n,n,E)
            assert all((c-p[j,i])%2==0 for (i,j),c in p.items())
            num+=1
    return num


def parity_checks():
    a,b=(9,),(3,3); scale=2; num=0
    for nl,nr in [(1,4),(2,3),(2,2),(1,3),(3,2)]:
        n=nl+nr; E=list(product(range(nl),range(nl,n)))
        for mask in range(1,1<<len(E)):
            edges=[e for j,e in enumerate(E) if mask>>j&1]
            if len(edges)>5:continue
            delta=counts(a,n,edges)-counts(b,n,edges)
            assert delta%scale==0
            assert (delta//scale)%2==leading_profile(a,b,nl,nr,edges)
            num+=1
    return num


def run():
    groups=[(4,), (2,2), (8,), (4,2), (2,2,2), (9,), (3,3),
            (12,), (6,2), (16,), (8,2), (4,4), (4,2,2), (2,2,2,2),
            (18,), (6,3), (36,), (18,2), (12,3), (6,6), (6,3,2)]
    star_checks=graph_checks=gcd_checks=family_checks=0
    for a in groups[:7]:
        for d in range(1,6):
            assert counts(a,d+1,[(0,i) for i in range(1,d+1)]) == star_formula(a,d)
            star_checks+=1
    for a,b in combinations(groups,2):
        h=prod(a)
        if h!=prod(b):continue
        D=torsion_gcd(a,b)
        if D==0: continue
        assert gcd(*(torsion(a,d)-torsion(b,d) for d in range(1,h+1))) == D
        assert gcd(*(star_formula(a,d)-star_formula(b,d) for d in range(1,h+2))) == D
        gcd_checks+=1
        if h<=9:
            for n in range(2,5):
                E=list(combinations(range(n),2))
                for mask in range(1,1<<len(E)):
                    edges=[e for j,e in enumerate(E) if mask>>j&1]
                    assert (counts(a,n,edges)-counts(b,n,edges))%D==0
                    graph_checks+=1
            for edges in [[(0,1)]*3,[(0,1)]*2+[(1,2),(0,2)],[(0,1)]*2+[(1,2)]*2]:
                assert (counts(a,3,edges)-counts(b,3,edges))%D==0
                graph_checks+=1
    for q in (2,3,5,7,11):
        for k in range(1,7):
            for L in range(1,9):
                a=(q**k,)*(2*L)
                b=(q**(k-1),)*L+(q**(k+1),)*L
                D=q**((2*k-1)*L)*(q**L-1)
                for j in range(k+4):
                    assert torsion(a,q**j)-torsion(b,q**j)==(D if j==k else 0)
                family_checks+=1
            for B in (2,4,8,16,32,64):
                L=lcm(*range(1,B+1))
                # Avoid computing enormous q**L; use exact modular powers.
                for p in range(2,B+1):
                    if any(p%d==0 for d in range(2,p)):continue
                    assert pow(q,(2*k-1)*L,p)*(pow(q,L,p)-1)%p==0
    print(f'PASS {star_checks} literal stars, {graph_checks} literal graph pairs, '
          f'{gcd_checks} exact gcd reconstructions, {family_checks} primary families, bounded-prime obstructions')
    print(f'PASS {parity_checks()} literal bipartite leading-layer counts, {cubic_profiles()} cubic parity profiles')

if __name__=='__main__': run()
