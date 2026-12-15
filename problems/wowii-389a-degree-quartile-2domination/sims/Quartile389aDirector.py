#!/usr/bin/env python3
"""Exact arithmetic for the fixed-size and disjoint-repair bounds, no graph search."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def fixed_bound(M, q, a, k, s):
    H = 4*M*(q-k+1)+3*a
    den = choose(H,s)
    assert den and s >= 2
    return F((a+s)*den + sum(min(M,H-M*(d-k)) *
             (choose(H-1-d,s)+d*choose(H-1-d,s-1))
             for d in range(k,k+(H+M-1)//M)),den)


def pair_data(k, D, prob):
    # prob(total specified, number selected); endpoints always unselected.
    f = {d:prob(d+1,0)+d*prob(d+1,1) for d in range(k,D+2)}
    b = {}
    current = F(1)
    for j in range(k,D+1):
        current = min(current,f[j])
        for i in range(k,j+1):
            # Nonadjacent, c common neighbors; need an unselected common witness.
            for c in range(1,i+1):
                L = i+j-c+2
                val = (i-c)*(j-c)*prob(L,2)
                if c>=2:
                    val += c*prob(L,1)
                current = min(current,val)
            # Adjacent: both bad with exactly one R-neighbor; choose either endpoint.
            for c in range(i):
                L = i+j-c
                val = (i-1-c)*(j-1-c)*prob(L,2)+c*prob(L,1)
                current = min(current,val)
        b[j] = current
    b[D+1] = F(0)
    # Required monotone fill/shift inequalities.
    assert all(f[d]>=b[d]/2 and f[d]-f[d+1]>=(b[d]-b[d+1])/2
               for d in range(k,D+1)), (k,D)
    return f,b


def paired_bound(q,k,prob,seed_cost,D=None):
    N=4*(q-k+1)
    D=k+N-1 if D is None else min(D,k+N-1)
    f,b=pair_data(k,D,prob)
    baseline=seed_cost+sum(prob(d+1,0)+d*prob(d+1,1) for d in range(k,k+N))
    savings=sum((b[d]-b[d+1])*max(F(0),F(sum(i+1 for i in range(k,d+1))-N,2*(d+1)))
                for d in range(k,D+1))
    return baseline-savings,baseline,savings


def bernoulli_bound(q,p):
    @lru_cache(None)
    def prob(L,r):return p**r*(1-p)**(L-r)
    return paired_bound(q,4,prob,p*4*(q-3))


def fixed_paired_bound(M,q,s):
    N=4*(q-3);H=M*N;den=choose(H,s)
    @lru_cache(None)
    def prob(L,r):return F(choose(H-L,s-r),den)
    return paired_bound(q,4,prob,F(s,M))


def main():
    q3=fixed_bound(2,3,4,3,7)
    assert q3<14
    print('q=3 last case:',q3,float(q3))
    for q,p in [(8,F(7,25)),(12,F(11,50))]:
        net,base,save=bernoulli_bound(q,p)
        assert net<q
        print('all M delta>=4 q',q,'p',p,'bound',float(net),'slack',float(q-net))
    # Explicit s witnesses; the first four use fixed alteration alone.
    fixed={9:[12,18,24,31],10:[13,20,27,34],11:[14,21,29,36]}
    paired={9:[35,42,49,55,61],10:[40,47,53],
            11:[41,49,58,65,72,80,87,94,101,109,116,123]}
    finite=0
    for q,ss in fixed.items():
        for M,s in enumerate(ss,2):
            assert fixed_bound(M,q,0,4,s)<M*q,(q,M,s)
            finite+=1
    for q,ss in paired.items():
        for M,s in enumerate(ss,6):
            net,_,_=fixed_paired_bound(M,q,s)
            assert net<q,(q,M,s)
            finite+=1
        print('finite delta>=4 q',q,'M<=',5+len(ss))
    # These are the two small-M exceptions to the new all-a regimes.
    low=0
    for M,a in [(4,3),(3,4)]:
        for q in range(4,19):
            target=M*(q+a)
            H=4*M*(q-2)+3*a
            # Finite exact search for a witness s. No graph enumeration.
            assert any(fixed_bound(M,q,a,3,s)<target
                       for s in range(2,min(H,target-a))), (M,a,q)
            low+=1
    print('PASS:',finite,'finite degree-four cases;',low,
          'forced-low cases; 2 all-multiplicity inequalities; q=3 exceptional case')

if __name__=='__main__':main()
