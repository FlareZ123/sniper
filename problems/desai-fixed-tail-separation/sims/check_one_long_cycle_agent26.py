#!/usr/bin/env python3
"""Exact ODE moment recurrence and inverse for one long cycle plus involutions."""
from fractions import Fraction as F
from math import comb
from random import Random
from check_involution_rationality_agent26 import beta_poly, beta_law, marked
from check_bounded_lengths_agent26 import solve


def moments(L,b):
    p=beta_poly((L,)+(2,)*b)
    return lambda m: sum(c/F(d+m+1) for d,c in p.items())


def rows(I,eps):
    mat=[]; rhs=[]
    for m in range(eps,eps+8,2):
        x,y=I(m),I(m+2)
        mat.append([y,(2*m+5)*y-2,-x,2-(2*m+3)*x])
        rhs.append((m+1)*(m+2)*x-(m+2)*(m+3)*y)
    return mat,rhs


def recover(I,eps):
    N2,N,b2,b=solve(*rows(I,eps))
    assert N2==N*N and b2==b*b
    return N-b,b


def verify_recurrence(L,b,eps):
    I=moments(L,b); N=L+b
    for m in range(eps,eps+20,2):
        assert (m+N+2)*(m+N+3)*I(m+2)-(m+b+1)*(m+b+2)*I(m)==2*L,(L,b,m)
    if L>=5: assert recover(I,eps)==(L,b)
    else:
        try: solve(*rows(I,eps))
        except StopIteration: pass
        else: raise AssertionError(('expected rank defect',L,b))


def laws_to_moments(mu):
    n=sum(mu); eps=sum(d%2==0 for d in mu)%2
    I=[]
    from math import prod, factorial
    for k in range(2,11):
        G,W,_=marked(n,(k,))
        q={}
        for j in range(k-1): q[j]=W.get(j,0)-q.get(j-1,0)
        assert W.get(k-1,0)==q[k-2]
        target=F(2,n*(n+1))*(beta_law(mu,(k,))*F(prod(range(n-k+1,n+1)),factorial(k-1))-G)
        I.append((target-sum(q[j]*I[j] for j in range(k-2)))/q[k-2])
    return lambda m:I[m-eps]/2


def check_rational_fixed_b(L,b):
    p=beta_poly((L,)+(2,)*b)
    for j in range(12):
        r=b+j
        want=0 if (L+r)%2==0 else 4*sum(F(comb(r,i)*2**i*(-1)**(r-i),L+i+1) for i in range(r+1))
        got=sum(2*c/F(d+j+1) for d,c in p.items() if (d+j)%2==0)
        assert want==got,(L,b,j,want,got)

if __name__=='__main__':
    count=0
    for L in range(3,81):
        for b in range(13):
            eps=(b+(L%2==0))%2
            verify_recurrence(L,b,eps)
            count+=1
    print('exact recurrence and rank/inverse checks:',count,flush=True)
    rng=Random(26122026)
    count=0
    for _ in range(80):
        L=rng.randrange(5,100); b=rng.randrange(30)
        mu=(L,)+(2,)*b+(1,)*max(0,10-L-2*b)
        eps=(b+(L%2==0))%2
        assert recover(laws_to_moments(mu),eps)==(L,b)
        count+=1
    print('full first-ten-mark reconstructions:',count,flush=True)
    count=0
    for L in range(3,65):
        for b in range(10):
            check_rational_fixed_b(L,b);count+=1
    print('explicit fixed-b rational half/full moments:',count*12,flush=True)
    print('PASS')
