"""Exact diagnostics for the common-target three-exception theorem.
No finite search is a premise of the analytic proof.
"""
from itertools import combinations, combinations_with_replacement
from math import gcd, lcm, isqrt
from functools import reduce
from collections import Counter


def divisors(n):
    return sorted(d for j in range(1, isqrt(n)+1) if n % j == 0
                  for d in ([j] if j*j == n else [j, n//j]))


def semigroup(ws, n):
    p = bytearray(n+1); p[0] = 1
    for w in ws:
        for j in range(w, n+1):
            p[j] |= p[j-w]
    return p


def regular(C, ws):
    a, b = Counter(), Counter()
    for w in ws:
        a.update(divisors(w)); b.update(divisors(C-w))
    return all(b[t] >= x for t, x in a.items())


def quotient(C, ws, cap):
    p = [1] + [0]*cap
    for w in ws:
        for j in range(w, cap+1): p[j] += p[j-w]
    for w in ws:
        n = C-w
        for j in range(cap, n-1, -1): p[j] -= p[j-n]
    return p


def geom_mult(p, step, count):
    # Multiply by 1+q^step+...+q^((count-1)*step), truncated to len(p).
    if count == 0: return [0]*len(p)
    q = p.copy(); length = count*step
    for j in range(step, len(q)):
        q[j] += q[j-step]
        if j >= length: q[j] -= p[j-length]
    return q


def midpoint_replay(C, E, d, v):
    W = (*E, d, d, v); assert regular(C, W)
    T = C-d; assert all(T % a == 0 for a in E)
    K = 3*C-sum(W); assert v>d
    exact = quotient(C, W, 2*K)
    assert min(exact)>=0 and exact==exact[::-1]
    out = [0]*(K+1)
    for mask in range(7): # all proper subsets of three tails
        S = [a for i,a in enumerate(E) if mask>>i & 1]
        D = sum(T-a for a in S); p = [0]*(K+1)
        if D>K: continue
        p[D]=1
        for i,a in enumerate(E):
            p=geom_mult(p,a,T//a if mask>>i&1 else T//a-1)
        for _ in range(2-len(S)):
            p=geom_mult(p,d,T//d)
        p=geom_mult(p,v,C//v-1)
        out=[x+y for x,y in zip(out,p)]
    assert out==exact[:K+1]
    return 2*K+1, K+1


def check_frobenius(N=220):
    ncases=proper=0
    for L in range(2,N+1):
        ds=divisors(L)
        for E in combinations_with_replacement(ds,3):
            a,b,c=E
            if lcm(*E)!=L: continue
            h=reduce(gcd,E); g=tuple(gcd(x,y) for x,y in combinations(E,2)); G=lcm(*g)
            X=lcm(a,b); Y=lcm(gcd(a,b),c)
            assert X*Y==L*G and X+Y<=L+G
            bounds=[lcm(x,y)+lcm(gcd(x,y),z)-sum(E)
                    for x,y,z in [(a,b,c),(a,c,b),(b,c,a)]]
            F=min(bounds); lo=max(0,(F//h+1)*h); hi=lo+min(E)-h
            p=semigroup(E,hi)
            assert all(p[j] for j in range(lo,hi+1,h))
            ncases+=1
            if all(lcm(x,y)<L for x,y in combinations(E,2)):
                assert 2*F<L; proper+=1
    return ncases,proper


def check_common(N=450):
    stats=Counter()
    for C in range(3,N+1):
        D=[d for d in divisors(C) if 2*d<C]
        for d in D:
            T=C-d
            E0=[a for a in divisors(T) if C%a and 2*a<C]
            for E in combinations_with_replacement(E0,3):
                L=lcm(*E); h=reduce(gcd,E)
                if T<2*L: continue
                stats['common triples']+=1
                assert all(2*lcm(x,y)<=T for x,y in combinations(E,2))
                if C%h==0:
                    p=semigroup(E,C)
                    assert all(p[C-a] for a in E)
                    stats['triple gcd divides C']+=1; continue
                h0=h//gcd(h,C)
                D0=[v for v in D if (C-v)%h==0]
                G=lcm(*(gcd(x,y) for x,y in combinations(E,2)))
                p=semigroup(E,C)
                for v in D0:
                    assert (C//v-1)%h0==0
                    if p[C-v]: continue
                    stats['gap targets']+=1
                    assert T==2*L and (G==L or (2*G==L and h0==2 and C//v==3))
                    assert v>d
                    for u in D0:
                        if (C-u)%G==0 and p[C-u]:
                            assert u==d
                            stats['second represented target checks']+=1
    return stats


def main():
    print('Frobenius triples, all proper pair lcms:',check_frobenius())
    print('Common-target diagnostics:',check_common())
    # Non-C2 examples at G=L and G=L/2, respectively.
    cases=[(483,(30,48,80),3,161),(75075,(2208,816,782),3,25025)]
    coeff=mid=0
    for C,E,d,v in cases:
        h=reduce(gcd,E); p=semigroup(E,C)
        assert C%h and not p[C-v] and p[C-d]
        x,y=midpoint_replay(C,E,d,v); coeff+=x; mid+=y
        print('gap witness:',C,E,d,v,'L=',lcm(*E),'G=',lcm(*(gcd(a,b) for a,b in combinations(E,2))))
    print('Full coefficients:',coeff,'midpoint identity checks:',mid)
    print('PASS')


if __name__=='__main__': main()
