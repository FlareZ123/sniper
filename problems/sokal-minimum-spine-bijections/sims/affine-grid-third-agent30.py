#!/usr/bin/env python3
"""Exact small-instance diagnostic of the stochastic-grid third-index proof.
The unbounded theorem is analytic; no finite-minor inference is used.
All coefficient comparisons here are Fraction arithmetic.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import factorial, prod
from random import Random


def mul(a,b):
    z=[F(0)]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):z[i+j]+=c*d
    return tuple(z)
def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,c in enumerate(a):z[i]+=c
    for i,c in enumerate(b):z[i]+=c
    return tuple(z)
def scale(a,c):return tuple(c*v for v in a)
def polyprod(fs):
    r=(F(1),)
    for f in fs:r=mul(r,f)
    return r
def le(a,b):
    n=max(len(a),len(b));return all((a[i] if i<len(a) else 0)<=(b[i] if i<len(b) else 0) for i in range(n))
def ev(a,x):
    v=F(0)
    for c in reversed(a):v=v*x+c
    return v

def check(ell,s,q,ms,L):
    """Clear the common grid denominator and compare exact polynomials."""
    h=len(ms);e=[m-q for m in ms];assert min(e)>=L>=4*q
    # q+1 levels: two copies of x+e, then x+e+1,...,x+e+q-1.
    eta=[0,0]+list(range(1,q));assert len(eta)==q+1
    grid={(j,k):(F(e[j]+eta[k]),F(1)) for j in range(h) for k in range(q+1)}
    D=polyprod(grid.values())
    def cleared(visited,num=(F(1),),scalar=F(1)):
        return scale(mul(num,polyprod(v for p,v in grid.items() if p not in visited)),scalar)
    # Normalized stochastic walk: vertical moves are success moves at last level;
    # horizontal departure from the last column fails.
    S=(F(0),);U=(F(0),);paths=0
    def walk(j,k,visited,num):
        nonlocal S,U,paths
        pos=(j,k);visited=visited|{pos};den=grid[pos]
        if k<s+1:
            pn=(F(q),F(1));hn=(den[0]-q,)
        else:
            pn=(F(2*q),);hn=(den[0]-2*q,F(1))
        assert all(c>=0 for c in hn)
        if k==q:S=add(S,cleared(visited,mul(num,pn)));paths+=1
        else:walk(j,k+1,visited,mul(num,pn))
        if j==h-1:U=add(U,cleared(visited,mul(num,hn)));paths+=1
        else:walk(j+1,k,visited,mul(num,hn))
    walk(0,0,set(),(F(1),))
    assert add(S,U)==D
    assert le(S,D)
    # Exact high-cardinal divided-difference expression, after normalization by
    # (H/G) U_q and multiplication by D.  The two constant levels are s,ell.
    # Each nondecreasing list of q+2 transition columns represents one term.
    C=(F(0),);term_count=0
    for cols in combinations_with_replacement(range(h),q+2):
        visited=set();constant=1;left=0
        for k,right in enumerate(cols):
            for j in range(left,right+1):
                if k<=q:visited.add((j,k))
                else:constant*=ms[j]-s
            left=right
        for j in range(left,h):constant*=ms[j]-ell
        C=add(C,cleared(visited,scalar=F(prod(e),constant)))
        term_count+=1
    low=polyprod([(F(q-ell),F(-1)),(F(q-s),F(-1))]+[(F(v),F(1)) for v in range(1,s)])
    # G=(prod(x+v))/(s-1)!; include the rising factorial ratio.
    R=scale(mul(C,low),F(factorial(q-1),factorial(s-1)))
    B=F(factorial(q-1),factorial(s-1))*F(1,2*q)**(q-s)*F(L,L-2*q)**(h-1)*F(h,L)
    assert le(tuple(abs(v) for v in R),scale(D,B)),(ell,s,q,ms,L)
    # Compare normalized expression with direct Lagrange cardinal formula.
    nodes=[ell,s]+list(ms)
    for x in (F(1,3),F(3,2),F(q+1)):
        bv=F(0)
        for m in ms:
            lc=prod(F(q-x-n,m-n) for n in nodes if n!=m)
            bv+=factorial(q-1)*lc/prod(x+m-q+i for i in range(q))
        g=prod(1+x/v for v in range(1,s));uq=prod(1+x/v for v in e)
        assert ev(R,x)/ev(D,x)==g*bv/uq
    return paths,term_count


def main():
    rng=Random(301247);n=paths=terms=0
    for h in range(1,5):
        for s in range(1,5):
            for q in range(s,6):
                for _ in range(3):
                    ell=rng.randrange(s);L=max(4*q,6*h*(s+1))
                    ms=tuple(q+L+v for v in sorted(rng.sample(range(3*h+5),h)))
                    p,t=check(ell,s,q,ms,L);n+=1;paths+=p;terms+=t
    print('exact grid configurations',n,'stochastic paths',paths,'divided-difference terms',terms,'PASS')
    # The explicit scalar theorem uses the analytic geometric sum. These exact
    # rational finite cut sums independently check the weaker intermediate
    # bounds, on a representative grid of ranks and small/large low indices.
    checks=0
    for r in [3,4,5,8,12,20,40,64]:
        h=r-2;Q=3*r-1
        for s in sorted({1,2,3,4,5,Q//2,Q-1}):
            if s>=Q:continue
            L=max(4*Q,6*h*(s+1));A=F(0)
            for q in range(s,Q+1):
                A+=F(factorial(q-1),factorial(s-1))*F(1,2*q)**(q-s)*F(L,L-2*q)**(h-1)*F(L+q-s,L)**h*F(h,L)
            assert A+F(h,L)<=F(1,s),(r,s,L,A)
            checks+=1
    print('exact scalar checks',checks,'PASS')
if __name__=='__main__':main()
