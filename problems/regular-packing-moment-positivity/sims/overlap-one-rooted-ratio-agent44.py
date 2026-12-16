#!/usr/bin/env python3
"""Exact certificates for rooted quotient obstruction and large-gap tangent.
All computations use integer or Fraction arithmetic. No numerical determinants.
"""
from fractions import Fraction as Q
from math import comb, factorial, lcm, prod
from itertools import product


def moments(a,b,c,N):
    d=a+b+c
    F=[1]; A=[1]
    for j in range(1,N+1):
        # reverse the tail index: c prefix sums = binomial convolution
        v=[F[h]*comb(j*d-h-b+a,a) for h in range(len(F))][::-1]+[0]*b
        for _ in range(c):
            for k in range(1,len(v)): v[k]+=v[k-1]
        F=[v[j*b-h]*comb(h+b,b) for h in range(j*b+1)]
        A.append(sum(F))
    return A


def rooted(a,c,N):
    A=[1]
    for i in range(1,N+1): A.append(A[-1]*comb((a+c)*i+a,a))
    return A


def ratios(a,b,c,N):
    A=moments(a,b,c,N);B=rooted(a,c,N);C=rooted(b,c,N)
    return [Q(x,y*z) for x,y,z in zip(A,B,C)]


def bareiss_first(m,n,shift=0):
    # Scale the entire matrix by one positive integer, then perform exact
    # symmetric Bareiss elimination. At stage k the pivot is the (k+1)
    # leading principal determinant of the scaled integer matrix.
    D=lcm(*(x.denominator for x in m))
    M=[[int(D*m[i+j+shift]) for j in range(n)] for i in range(n)]
    prev=1
    for k in range(n):
        pivot=M[k][k]
        if pivot<=0: return k+1,(pivot>0)-(pivot<0)
        for i in range(k+1,n):
            for j in range(i,n):
                x=M[i][j]*pivot-M[i][k]*M[k][j]
                M[i][j],rem=divmod(x,prev)
                assert not rem
                M[j][i]=M[i][j]
        prev=pivot
    return None


def top_two(v):
    n=len(v)-1
    for k in range(n-1):v=[b-a for a,b in zip(v,v[1:])]
    lo=Q(v[0],factorial(n-1));hi=Q(v[1]-v[0],factorial(n))
    return hi,lo-comb(n,2)*hi


def check_tangent():
    count=0
    for a,b,r in product(range(1,4),range(1,4),range(1,7)):
        n=(a+b)*r
        A=[moments(a,b,c,r)[-1] for c in range(n+1)]
        B=[rooted(a,c,r)[-1]*rooted(b,c,r)[-1] for c in range(n+1)]
        ah,al=top_two(A);bh,bl=top_two(B)
        S=2*r-(r+1)*sum(Q(1,j*j) for j in range(1,r+1))
        assert ah==bh==Q(factorial(r)**(a+b),(factorial(a)*factorial(b))**r)
        assert (al-bl)/bh==a*b*S
        count+=1
    return count


def gamma_bridge(a,b,c,r):
    # Independent expansion of each linear gamma sum into monomials.
    # X index 0; G_1,...,G_{r+1} indices 1,...,r+1; Y index r+2.
    d=r+3; p={(0,)*d:1}
    for i in range(1,r+1):
        for choices in [tuple(range(i+1))]*a+[tuple(range(i+1,d))]*b:
            q={}
            for e,w in p.items():
                for j in choices:
                    f=e[:j]+(e[j]+1,)+e[j+1:]
                    q[f]=q.get(f,0)+w
            p=q
    shape=[a+1]+[c]*(r+1)+[b+1]
    def rise(x,n):return prod(range(x,x+n))
    return Q(sum(w*prod(rise(s,k) for s,k in zip(shape,e)) for e,w in p.items()),(factorial(a)*factorial(b))**r)


def main():
    cases=[(1,4),(2,5),(3,7),(4,10),(5,13),(6,18),(7,25),(8,34),(9,47)]
    for c,n in cases:
        assert bareiss_first(ratios(1,1,c,2*n-2),n)==(n,-1)
        print(f'a=b=1,c={c}: first negative ordinary leading minor size {n}',flush=True)
    # Additional nonrooted exact counterexamples for critical rooted factor.
    for a,b in [(1,2),(2,2),(3,3),(1,5),(1,10)]:
        assert bareiss_first(ratios(a,b,3,12),7)==(7,-1)
    print('5 additional c=3 rooted-quotient counterexamples',flush=True)
    assert check_tangent()==54
    print('54 exact polynomial leading-two-coefficient identities',flush=True)
    for a,b,c,r in product(range(1,3),range(1,3),range(0,4),range(1,4)):
        assert gamma_bridge(a,b,c,r)==moments(a,b,c,r)[-1]
    print('48 independent gamma monomial checks; PASS',flush=True)


if __name__=='__main__':main()
