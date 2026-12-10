#!/usr/bin/env python3
"""Finite certificates for complete odd noncyclic primary singleton theorem.

Uses the pinned noncyclic_inside81.py exact arithmetic and character formula.
The manuscript's analytic reductions prove all unlisted parameters.
"""
from collections import Counter
from itertools import product
import random
from noncyclic_inside81 import C, low, coeff, char_contrast, add, neg, scale, sieve as inside_sieve


def outside_sieve(p, s, r):
    return (r == 0 and s % p == 0) or (r in (p - 2, p - 1) and s % p == p - 1)


def outside_profiles():
    for p in (3, 5, 7, 11):
        H, h = 2, p * p
        while h < 2048:
            for E in range(2, H + 1):
                for s in range(p - 1, (h - 1) // 2 + 1):
                    if (p >= 5 and h >= 140 and s >= 10) or (p == 3 and h >= 243 and s >= 12):
                        continue
                    for r in range(p):
                        if outside_sieve(p, s, r) and p * s + r <= (p * h - 3) // 2:
                            yield p, h, H, E, s, r
            H, h = H + 1, h * p


def comparator(p, h, E, s, r):
    n, P, k = p * h, p ** E, p * s + r
    return sum(coeff(n, P, k - i) for i in range(1, min(k, P - 1) + 1) if i % p)


def higher_proper(p, h, E, s, r):
    n, k = p * h, p * s + r
    # E=2 with unique maximal factor: eta has nonmaximal component, J=0.
    # For >=2 maximal factors, h>=p^3; include this stronger upper bound.
    if E == 2 and h == p * p:
        return 0
    nu = n // p ** max(E, 3)
    return sum(nu * p ** (j - 1) * sum(coeff(n, p ** j, k - u * p ** (j - 1))
                                       for u in range(1, p)) for j in range(2, E + 1))


def higher_rank2(p, h, H, E, s, r):
    n, k, e = p * h, p * s + r, H + 1 - E
    return sum(p ** (j - 1 + min(j - 1, e)) * sum(coeff(n, p ** j, k - u * p ** (j - 1))
                                                   for u in range(1, p)) for j in range(2, E + 1))


def gap(p, h, s, r):
    return (p - 2) * (C(h - 3, s - 1) + C(h - 3, s - 2 if r == 0 else s))


def inside_small_profiles():
    for case in (1, 2):
        for p in (3, 5, 7, 11):
            h = p * p
            for s in range(2, (h - 1) // 2 + 1):
                if case == 2 and s < p:
                    continue
                for r in range(p):
                    if inside_sieve(p, s, r) and p * s + r <= (p * h - 3) // 2:
                        yield case, p, s, r


def finite_margins():
    proper, rank2, ip = [], [], []
    for p, h, H, E, s, r in outside_profiles():
        V = abs(low(p, h, s, r))
        J, Cg = higher_proper(p, h, E, s, r), comparator(p, h, E, s, r)
        proper.append(((p, h, H, E, s, r), V > J + 2 * Cg))
        if H + 1 - E <= E:
            rank2.append(((p, h, H, E, s, r), gap(p, h, s, r) > 2 * higher_rank2(p, h, H, E, s, r)))
    for case, p, s, r in inside_small_profiles():
        h, k = p * p, p * s + r
        V, Cg = abs(low(p, h, s, r)), comparator(p, h, 2, s, r)
        J = 0 if case == 1 else p * p * sum(coeff(p * h, p * p, k - u * p) for u in range(1, p))
        ip.append(((case, p, s, r), 15 * V > 15 * J + 16 * Cg))
    f1 = [t for t, ok in proper if not ok]
    f2 = [t for t, ok in rank2 if not ok]
    f3 = [t for t, ok in ip if not ok]
    assert len(proper) == 366 and f1 == [(3,9,2,2,2,1),(3,9,2,2,2,2)], f1
    assert len(rank2) == 289 and f2 == [(3,9,2,2,2,1),(3,9,2,2,2,2),(3,9,2,2,3,0)], f2
    assert len(ip) == 178 and f3 == [(1,3,2,1),(1,3,2,2),(2,3,3,0),(2,3,3,1)], f3
    print('outside proper-span margins',len(proper),'failures',f1)
    print('outside full rank-two margins',len(rank2),'failures',f2)
    print('inside rank-two exponent-p^2 margins',len(ip),'failures',f3)


def fcarry(s, D):
    return C(s-D+2, 2)


def projected_rank2(p, s, r, u, v):
    if v == 0:
        return 0
    tau = pow(v, -1, p)
    d = (-tau*u) % p
    i = ((r-tau+d)*pow(2,-1,p)) % p
    j = ((r-tau-d)*pow(2,-1,p)) % p
    D = (tau+i+j-r)//p
    assert D in (0,1,2)
    return fcarry(s,D)


def projected_rank1(p, s, r, v):
    if v == 0:
        return 0
    tau = pow(v,-1,p)
    q = s-(tau>r)
    return (q+1)*(2*(r-tau+(p if tau>r else 0)+1)+p*q)//2


def projection_checks():
    rng = random.Random(8191)
    count=0
    for p in (3,5,7,11,13,17):
        for _ in range(180):
            s,r,u,v = rng.randrange(0,4*p+1),rng.randrange(p),rng.randrange(p),rng.randrange(p)
            k=p*s+r
            direct2=direct1=0
            for t in range(1,k+1):
                if t%p==0 or (t*v-1)%p:
                    continue
                direct1+=k-t+1
                direct2+=sum((t*u+k-t-2*j)%p==0 for j in range(k-t+1))
            assert direct2==projected_rank2(p,s,r,u,v)
            assert direct1==projected_rank1(p,s,r,v)
            count+=2
    print('literal quotient carry comparisons',count)
    count=0
    for p in (3,5,7,11):
        for E in (2,3,4):
            q=p**(E-1)
            for m in (1,2,3):
                mu=p**m
                for _ in range(30):
                    s=rng.randrange(1,(q*mu-1)//2+1)
                    J=s//q
                    B=(-1)**J*C(mu-1,J)
                    for d in (0,1):
                        W=sum((-1)**l*C(mu,l)*(s-q*l+d) for l in range(J+1))
                        assert (mu-1)*W==B*((mu-1)*(s+d)-q*mu*J)
                        assert W!=0
                        count+=1
    print('signed first-moment nonvanishing comparisons',count)
    count=0
    for p in (3,5,7,11,13,17):
        for _ in range(100):
            h=p**rng.randrange(2,4)
            s,r=rng.randrange(1,min(8*p,(h-1)//2)+1),rng.randrange(p)
            k=p*s+r
            B0,B,B2=C(h-3,s),C(h-3,s-1),C(h-3,s-2)
            cs=[]
            for i in range(1,p):
                d=k-i
                literal=(-1)**s*sum((-1)**l*C(h-1,l)*(d-p*l+1) for l in range(d//p+1))
                expected=(r-i+1)*(B0+B)-p*B if i<=r else (i-r-1)*(B+B2)-p*B
                assert literal==expected,(p,h,s,r,i,literal,expected)
                cs.append(expected); count+=1
            if r in (0,p-2,p-1):
                assert max(cs)-min(cs)==gap(p,h,s,r)
    print('signed low-coefficient and gap comparisons',count)


def literal_c9_c3():
    p,es,mods,n=3,(2,1),(9,3),27
    G=list(product(range(9),range(3)))
    index={x:j for j,x in enumerate(G)}
    zero=(0,0);maxk=(n-3)//2
    # Every nonzero direction is automorphic to one of these three.
    candidates=tuple(dict.fromkeys(((1,0),(0,1),(2,0),(1,1),(2,1),(0,2))+tuple(G)))
    cases=checks=0;worst=0;worst_remainder=0
    for a in ((1,0),(0,1),(3,0)):
        allowed=[y for y in G if y not in (a,neg(a,mods))]
        dp=[[0]*n for _ in range(maxk+1)];dp[0][0]=1
        for y in allowed:
            sh=[index[add(x,neg(y,mods),mods)] for x in G]
            for k in range(maxk,0,-1):
                for j,jj in enumerate(sh):
                    dp[k][j]+=dp[k-1][jj]
        assert all(sum(dp[k])==C(n-2,k) for k in range(maxk+1))
        inc={}
        for y in allowed:
            sh=[index[add(x,neg(y,mods),mods)] for x in G]
            rem=[[0]*n for _ in range(maxk)];rem[0][0]=1
            for k in range(1,maxk):
                rem[k]=[dp[k][j]-rem[k-1][jj] for j,jj in enumerate(sh)]
                assert min(rem[k])>=0
            inc[y]=[[rem[k-1][sh[j]] for j in range(n)] for k in range(2,maxk+1)]
        for k in range(2,maxk+1):
            for x in G:
                j=index[x]
                vals=[inc[y][k-2][j] for y in allowed]
                assert sum(vals)==k*dp[k][j]
                assert min(vals)<max(vals),(a,k,x)
                f0=char_contrast(p,es,k,a,x,zero)
                witness=next((y for y in candidates if y in allowed and char_contrast(p,es,k,a,x,y)!=f0),None)
                assert witness is not None,(a,k,x)
                worst=max(worst,candidates.index(witness))
                if 7 <= k <= 10: worst_remainder=max(worst_remainder,candidates.index(witness))
                for y in allowed:
                    assert char_contrast(p,es,k,a,x,y)-f0==n*(-1)**(k-1)*(inc[y][k-2][j]-inc[zero][k-2][j])
                    checks+=1
                cases+=1
    assert cases==891 and checks==22275
    print('C9 x C3 all directions/targets',cases,'nonuniform profiles',checks,'exact DP/character checks; max witness indices',worst,worst_remainder)


if __name__=='__main__':
    finite_margins()
    projection_checks()
    literal_c9_c3()
