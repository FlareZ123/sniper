#!/usr/bin/env python3
"""Exact diagnostics for imported-prefix excursions (Agent19).
No external libraries. E is a passive pair import into a still-live prefix.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial, prod


def R(a, k):
    return prod(a+2*j for j in range(k))


def P(a, k):
    return prod(a+j for j in range(k))


def compositions(n, z):
    if z == 1:
        yield (n,)
    else:
        for a in range(n+1):
            for b in compositions(n-a, z-1):
                yield (a,)+b


def multinomial(v):
    return factorial(sum(v))//prod(factorial(x) for x in v)


def vector_count(h, u):
    m, ans = 0, Fraction(1)
    for a, v in zip(h, u):
        ans *= Fraction(R(a+1, v)*R(2*m+a, v), 2**v*factorial(v))
        m += a+v
    assert ans.denominator == 1
    return ans.numerator


def G_vector(z, e, u):
    return sum(multinomial(v)*prod(R(2 if i == 0 else 1, x)
                                 for i, x in enumerate(v))
               * vector_count(tuple(2*x+(i==0) for i,x in enumerate(v)), b)
               for v in compositions(e,z) for b in compositions(u,z))


def G_double(z, e, u):
    W=e+u
    ans=Fraction(0)
    for s in range(W+1):
        scale=comb(W,s)*R(1,s)*R(z-1,W-s)
        for v in range(max(0,e-W+s),min(e,s)+1):
            ans += (scale*comb(s,v)*comb(W-s,e-v)*factorial(e)
                    *Fraction(P(1+s+e,W-s-e+v),P(Fraction(1,2),v)*P(1+s,W-s)))
    assert ans.denominator==1
    return ans.numerator


def transitions(h, op):
    i=next((i for i,x in enumerate(h) if x),len(h))
    if i==len(h):
        return
    if op=='D':
        q=list(h);q[i]-=1
        yield tuple(q),1,i
    elif op in 'BE':
        for j in range(i,len(h)):
            q=list(h)
            if op=='B':q[i]-=1
            q[j]+=2
            wt=h[j]+(op=='E' or j!=i)
            assert wt>0
            yield tuple(q),wt,j
    else: raise ValueError(op)


def literal(z, word):
    dp={(1,)+(0,)*(z-1):1}
    for op in word:
        nd=defaultdict(int)
        for h,c in dp.items():
            for q,w,_ in transitions(h,op):nd[q]+=c*w
        dp=nd
    return dp.get((0,)*z,0)


def words_BD(u,d):
    for loc in combinations(range(u+d),u):
        loc=set(loc)
        yield ''.join('B' if j in loc else 'D' for j in range(u+d))


def check_local():
    checks=0
    for z in range(1,5):
        for h in product(range(4),repeat=z):
            for op in 'BD':
                for a,c,j in transitions(h,op):
                    for b,d,k in transitions(a,'E'):
                        matches=[(p,wt1*wt2) for q,wt1,j1 in transitions(h,'E') if j1==k
                                 for p,wt2,j2 in transitions(q,op) if j2==j]
                        assert len(matches)==1 and matches[0][0]==b and matches[0][1]>=c*d
                        checks+=1
    return checks


def check_patterns():
    patterns=literal_checks=0
    for z in range(1,4):
        for e in range(3):
            for u in range(4):
                d=1+u+2*e; L=u+d
                bds=list(words_BD(u,d))
                g=sum(literal(z,'E'*e+b) for b in bds)
                assert g==G_vector(z,e,u)==G_double(z,e,u)
                for spots in combinations(range(L+e),e):
                    spots=set(spots); total=0
                    for b in bds:
                        it=iter(b)
                        word=''.join('E' if i in spots else next(it) for i in range(L+e))
                        v=literal(z,word)
                        assert v<=literal(z,'E'*e+b)
                        total+=v;literal_checks+=1
                    assert total<=g
                    patterns+=1
    return patterns,literal_checks


def main():
    c=check_local()
    v,p=0,0
    for z in range(1,6):
        for e in range(5):
            for u in range(7):
                if z<=4 and e+u<=7:
                    assert G_vector(z,e,u)==G_double(z,e,u);v+=1
                W=e+u;g=G_double(z,e,u)
                left=g*R(1,e);right=comb(W,e)*R(2,e)*R(z,W)
                assert left<=right
                if z==1 or e==0:assert left==right
                if z>1 and e>0:assert left<right
                p+=1
    pattern,lit=check_patterns()
    print(f'PASS local swaps {c}; vector/double {v}; sharp scalar bounds {p}; '
          f'fixed E schedules {pattern}; literal chronological words {lit}')

if __name__=='__main__':main()
