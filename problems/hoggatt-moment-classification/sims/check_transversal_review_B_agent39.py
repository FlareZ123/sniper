#!/usr/bin/env python3
"""Exact diagnostics for reversed path-power multiplier proof and strict roots.
Analytic proofs in accompanying review; no finite test is used as proof.
Requires SymPy for rational Sturm counts and polynomial gcds.
"""
from fractions import Fraction
from math import comb,factorial,prod
from random import Random
import sympy as sp

x=sp.Symbol('x')

def poly(a):return sp.Poly.from_list(list(reversed(a)),x,domain=sp.QQ)
def rr(a,strict=False):
    p=poly(a)
    sf=p.sqf_part();assert sf.count_roots(-sp.oo,0)==sf.degree(),(a,p)
    if strict:assert sp.gcd(p,p.diff()).degree()==0,(a,p)

def path_count(m,p):
    # Deletion recurrence independent of the closed binomial formula.
    I=[[1]]
    for t in range(1,m+1):
        left=I[t-1];right=[0]+I[max(0,t-p-1)]
        I.append([(left[i] if i<len(left) else 0)+(right[i] if i<len(right) else 0)
                  for i in range(max(len(left),len(right)))])
    return I[m]

def gamma_ratio(A,B,p,q,N):
    return [Fraction(factorial(A+p*i),factorial(B+q*i)) for i in range(N+1)]

def reversed_path_factors(A,B,p,q,N):
    C=A+p*N;D=B+q*N;s=C-D
    out=[]
    for j in range(N+1):
        v=prod(C-p*j-h for h in range(s))
        for a in range(p,q):
            v*=factorial(j)*comb(D-a*j,j)
        out.append(v)
    return out

def H(d,k,l):
    return prod(Fraction(d+u+v-1,u+v-1) for u in range(1,k+1) for v in range(1,l+1))

def main():
    rng=Random(390856)
    paths=ratios=normalized=unnormalized=large=0
    for p in range(0,7):
        for m in range(0,30):
            a=path_count(m,p)
            b=[comb(m-p*(j-1),j) for j in range(len(a))]
            assert a==b
            rr(a);paths+=1
    for _ in range(180):
        p=rng.randrange(0,7);q=p+rng.randrange(1,6);N=rng.randrange(0,10)
        B=rng.randrange(0,23);A=B+(q-p)*N+rng.randrange(0,11)
        R=gamma_ratio(A,B,p,q,N)
        assert R[::-1]==reversed_path_factors(A,B,p,q,N)
        rr([comb(N,i)*R[i] for i in range(N+1)]);ratios+=1
    for _ in range(240):
        p=rng.randrange(1,7);q=p+rng.randrange(1,5);N=rng.randrange(0,9)
        k=rng.randrange(0,3*q+1);l=(q-p)*N+rng.randrange(q-p);d=rng.randrange(1,6)
        a=[H(d,k+q*i,l-(q-p)*i) for i in range(N+1)]
        for i,v in enumerate(a):
            K=k+q*i;L=l-(q-p)*i
            assert v==prod(Fraction(factorial(j)*factorial(K+L+j),factorial(K+j)*factorial(L+j)) for j in range(d))
        rr([comb(N,i)*a[i] for i in range(N+1)],True);normalized+=1
        if k<q:
            rr(a,d>=2);unnormalized+=1
    for _ in range(60):
        p=rng.randrange(1,4);q=p+rng.randrange(1,3);N=rng.randrange(2,7)
        k=rng.randrange(0,3*q+1);l=(q-p)*N+rng.randrange(q-p);M=k+l+p*N
        E=[(k+q*i)*(l-(q-p)*i) for i in range(N+1)]
        c=[Fraction(1,prod(u+v-1 for u in range(1,k+q*i+1) for v in range(1,l-(q-p)*i+1))) for i in range(N+1)]
        # Sufficient explicit bound from the proof; grow d rationally until
        # every adjacent leading-ratio lower bound exceeds 8.
        d=Fraction(max(1,M**3)*2+1,2)
        while any(c[i]**2/(c[i-1]*c[i+1])*d**(2*q*(q-p))<=8 for i in range(1,N)):d*=2
        a=[H(d,k+q*i,l-(q-p)*i) for i in range(N+1)]
        assert all(E[i]*2-E[i-1]-E[i+1]==2*q*(q-p) for i in range(1,N))
        assert all(a[i]**2>4*a[i-1]*a[i+1] for i in range(1,N))
        rr(a,True);large+=1
    print('PASS:',paths,'path recurrence cases,',ratios,'reversed factorial-ratio cases,',normalized,'strict normalized Hoggatt cases,',unnormalized,'source transversals,',large,'large real-dimension cases.')

if __name__=='__main__':main()
