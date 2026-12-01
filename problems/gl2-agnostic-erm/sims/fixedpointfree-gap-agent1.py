#!/usr/bin/env python3
"""Exact finite diagnostics for four-query Fourier identity and derandomized tag blocks."""
from fractions import Fraction
from random import Random
from itertools import product

def sign(a, b):
    return 1 - 2 * ((a & b).bit_count() & 1)

def edge_test(r, ni, nj, pi, left, right):
    Q = 1 << r
    mask = Q - 1
    I, J = Q**ni, Q**nj
    pull = [sum(((x >> (r * pi[i])) & mask) << (r*i) for i in range(ni)) for x in range(J)]
    push = []
    for beta in range(I):
        alpha, total, support = 0, 0, 0
        for i in range(ni):
            b = (beta >> (r*i)) & mask
            alpha ^= b << (r*pi[i])
            total ^= b
            support += b != 0
        push.append((alpha, total, support))
    noise_weights = [product_weight(mu, ni, r) for mu in range(I)]
    checks = 0
    for chi in range(1, Q):
        f = [sign(chi, a) for a in right]
        g = [sign(chi, a) for a in left]
        wf = [sum(f[x]*sign(alpha,x) for x in range(J)) for alpha in range(J)]
        wg = [sum(g[y]*sign(beta,y) for y in range(I)) for beta in range(I)]
        # Denominator before conditioning c: J^2 I^2 2^ni per c.
        direct_by_c = []
        for c in range(Q):
            cc = sum(c << (r*i) for i in range(ni))
            direct = 0
            for x, xx, y, mu in product(range(J),range(J),range(I),range(I)):
                yy = y ^ pull[x] ^ pull[xx] ^ cc ^ mu
                direct += f[x]*f[xx]*g[y]*g[yy]*sign(chi,c)*noise_weights[mu]
            direct_by_c.append(direct)
        for nonzero in (False, True):
            direct = sum(direct_by_c[int(nonzero):])
            predicted = sum(wf[a]**2 * wg[b]**2 * (1 << (ni-w)) *
                            ((Q-1 if t == chi else -1) if nonzero else (Q if t == chi else 0))
                            for b,(a,t,w) in enumerate(push))
            assert direct == predicted, (r,ni,nj,pi,chi,nonzero,direct,predicted)
            if not nonzero:
                assert predicted >= 0
            checks += 1
    return checks


def product_weight(mu, ni, r):
    Q = 1 << r
    return (Q+1)**sum(((mu >> (r*i)) & (Q-1)) == 0 for i in range(ni))


def digit_dot(x, y, p):
    out = 0
    while x and y:
        out += (x % p)*(y % p)
        x //= p
        y //= p
    return out % p


def ceil_frac(x):
    return (x.numerator+x.denominator-1)//x.denominator


def tag_partition(p, m, delta):
    """Graph of g: F_p^k -> F_p^d, exact conditional expectations."""
    T= p
    while T <= m:
        T *= p
    eta = delta/(2*(p-1))
    target = Fraction(1,p)+eta
    lam = target*(p-1)/(1-target)
    a,b = lam.numerator,lam.denominator
    M = p
    while True:
        K=M*(T-1)*p
        threshold=ceil_frac(M*target)
        if a**threshold*(p*b)**M > b**threshold*K*(a+(p-1)*b)**M:
            break
        M *= p
    forms=[(alpha,beta) for alpha in range(M) for beta in range(1,T)]
    counts=[[0]*p for _ in forms]
    weights=[a**i*b**(M-i) for i in range(M+1)]
    dotsA=[[digit_dot(alpha,x,p) for alpha in range(M)] for x in range(M)]
    dotsB=[[digit_dot(beta,t,p) for beta in range(T)] for t in range(T)]
    graph=[]
    for x in range(M):
        da=dotsA[x]
        t=min(range(T),key=lambda t:sum(weights[counts[i][(da[alpha]+dotsB[t][beta])%p]]
                                      for i,(alpha,beta) in enumerate(forms)))
        graph.append(t)
        for i,(alpha,beta) in enumerate(forms):
            counts[i][(da[alpha]+dotsB[t][beta])%p]+=1
    # Every form with nonzero tag component obeys the strict upper bound.
    # The L1 deviation dominates absolute complex-character bias.
    worst=Fraction(0)
    for alpha,beta in forms:
        actual=[0]*p
        for x,t in enumerate(graph):
            actual[(digit_dot(alpha,x,p)+digit_dot(beta,t,p))%p]+=1
        assert max(actual)<threshold
        dev=sum(abs(Fraction(c,M)-Fraction(1,p)) for c in actual)
        assert dev<=delta
        worst=max(worst,dev)
    # Graph translates partition the full product under digitwise addition.
    for x in range(M):
        assert len({digit_add(graph[x],t,p) for t in range(T)}) == T
    return (p,m,M,T,str(worst),len(forms))


def digit_add(a,b,p):
    out,s=0,1
    while a or b:
        out+=((a%p+b%p)%p)*s
        a//=p;b//=p;s*=p
    return out


def main():
    rng=Random(170279)
    total=0
    for r,ni,nj,rep in [(1,2,2,12),(1,3,2,8),(2,2,1,6),(2,2,2,4),(3,1,1,5)]:
        Q=1<<r
        for _ in range(rep):
            pi=[rng.randrange(nj) for _ in range(ni)]
            left=[rng.randrange(Q) for _ in range(Q**ni)]
            right=[rng.randrange(Q) for _ in range(Q**nj)]
            total+=edge_test(r,ni,nj,pi,left,right)
    print('Exact Fourier numerator identities:',total)
    for p,m,d in [(2,3,Fraction(3,4)),(2,7,Fraction(1,2)),(3,3,Fraction(3,4))]:
        print('Tag partition (p,m,M,T,max L1,forms):',tag_partition(p,m,d))

if __name__=='__main__':main()
