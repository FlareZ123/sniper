#!/usr/bin/env python3
"""Exact checks for odd/mixed Lucas-rank conductor parities (no float angles)."""
from fractions import Fraction
from itertools import product
from functools import lru_cache


@lru_cache(None)
def pair(n, u=1, Q=2):
    # A_n=alpha^n+beta^n; L_n=(alpha^n-beta^n)/(alpha-beta).
    a,b,l,k=2,u,0,1
    for _ in range(n): a,b,l,k=b,u*b-Q*a,k,u*k-Q*l
    return a,l


def factor(n):
    ans={};q=2
    while q*q<=n:
        while n%q==0:
            ans[q]=ans.get(q,0)+1;n//=q
        q+=1 if q==2 else 2
    if n>1:ans[n]=1
    return ans


def lucas_mod(n,u,Q,q):
    a,b=0,1
    for _ in range(n):a,b=b,(u*b-Q*a)%q
    return a


def phi3(n,u,Q): return pair(n,u,Q)[0]**2-Q**n
def phi6(n,u,Q): return pair(n,u,Q)[0]**2-3*Q**n


def check_rank(r,phi,u,Q,exception=0):
    assert phi%4==1
    fs=factor(abs(phi))
    if exception:
        assert fs.pop(3)==1
    else: assert 3 not in fs
    for q,e in fs.items():
        assert q%2 and lucas_mod(r,u,Q,q)==0
        for p in factor(r):assert lucas_mod(r//p,u,Q,q)!=0
        assert pair(r,u,Q)[1]%q**e==0
        assert pair(r,u,Q)[1]%q**(e+1)!=0
    s=sum(e for q,e in fs.items() if q%4==3)%2
    assert s==(int(phi<0)^exception)
    return len(fs)


def I3(x):
    x=x%1
    return int(Fraction(1,3)<x<Fraction(2,3))


def I6(x):
    x=x%1
    return int(Fraction(1,6)<x<Fraction(5,6))


def folded(x):
    x=x%1
    return 2*min(x,1-x)


def branch(y):
    return 0 if 3*y<1 else 1 if 3*y<2 else 2


def step(y):
    return (3*y,2-3*y,3*y-2)[branch(y)]


def W(x):return sum(I3(9**j*x)+I3(5*9**j*x) for j in range(4))%2


def main():
    terms=primes=0
    # D=7 (h=1), D=23 (h=3, A_1=3), D=31 (h=3, A_1=1).
    # Limit direct trial factorization to genuinely small cyclotomic factors.
    for u,Q in ((1,2),(3,8),(1,8)):
        for b in range(2,5):
            n=3**(b-1)
            for k,phi in ((1,phi3(n,u,Q)),(2,phi6(n,u,Q))):
                if abs(phi).bit_length()>42:continue
                exc=int(k==2 and u%3==0)
                primes+=check_rank(k*3**b,phi,u,Q,exc);terms+=1
                if exc:
                    # At q=3 exactly one new conductor exponent is born,
                    # despite its first relative rank being 2.
                    x,y=pair(k*3**b,u,Q)[1],pair(k*3**(b-1),u,Q)[1]
                    def v3(z):
                        e=0
                        while z%3==0:z//=3;e+=1
                        return e
                    assert v3(x)==v3(y)+1
            for c in range(1,4):
                d=n*5**(c-1)
                a,z=phi3(5*d,u,Q),phi3(d,u,Q)
                assert a%z==0
                phi=a//z
                if abs(phi).bit_length()>42:continue
                primes+=check_rank(3**b*5**c,phi,u,Q);terms+=1
                assert all(q%8 in (1,7) for q in factor(abs(phi)))
                assert int(phi<0)==(int(a<0)^int(z<0))
    # Rational exact coding test away from branch boundaries. It checks the
    # folded tripling map and branch sign labels, not irrationality/density.
    grid=[Fraction(a,997) for a in range(1,997)]
    for x in grid:
        y=folded(x)
        assert folded(3*x)==step(y)
        assert (I3(x),I6(x))==((0,0),(0,1),(1,1))[branch(y)]
    for a,b in zip(grid,grid[1:]):
        x,y=folded(a),folded(b)
        if branch(x)==branch(y):assert abs(step(x)-step(y))==3*abs(x-y)
    assert W(Fraction(3,21870))==1 and W(Fraction(1,21870))==0
    print(f'RANK_ITINERARY_136_PASS factors={terms} primitive_prime_occurrences={primes} rational_coding={len(grid)}')


if __name__=='__main__':main()
