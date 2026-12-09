"""Standard-library exact replay; pass the TSV from the C++ graph census."""
from math import isqrt
from functools import lru_cache
from fractions import Fraction as F
from itertools import combinations
import sys

@lru_cache(None)
def divisors(n):
    n=abs(n)
    assert n>0
    d=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0:d.update((i,n//i,-i,-(n//i)))
    return sorted(d)

def quadratic_factors(p):
    k=next(i for i,v in enumerate(p) if v)
    a=p[k]
    h=sum(v*(-1)**i for i,v in enumerate(p))
    assert h
    for c in divisors(a):
        for t in divisors(h):
            b=t-1-c
            D=b*b-4*c
            if D>=0 and isqrt(D)**2==D:continue
            u=v=0
            for z in reversed(p):
                u,v=z-c*v,u+b*v
            if u==v==0:yield b,c

def census(path):
    qset=set(); seen=set()
    for line in open(path):
        g,*p=map(int,line.split())
        assert len(p)==9 and p[-1]==1 and tuple(p) not in seen
        seen.add(tuple(p))
        for b,c in quadratic_factors(p):
            qset.add((b,c))
            assert b>0 and b<=c and 2*c<=b*b+b,(g,b,c)
    assert len(seen)==1954 and len(qset)==34
    print('small graphs:',len(seen),'polynomials;',len(qset),'quadratics; no violation')
    print(sorted(qset))

def ratios(b,c):
    # q^2+b*q+c=0; multiply by 1-q repeatedly.
    a,d=1,0
    for l in range(1,85):
        a,d=a+c*d,-a+(b+1)*d
        u=a-1
        norm=u*u-b*u*d+c*d*d
        assert norm>0
        yield l,F(u-b*d,norm),F(-d,norm)

def arm_lp():
    count=0; equal=[]; pairs=0; singles=0
    for b in range(1,43):
        for c in range(b*b//4+1,42-b):
            # b>=1, 4c>b^2, c+b+1<=42.
            count+=1
            rs=list(ratios(b,c))
            for i,a,d in rs:
                if d==0 and a<0:
                    singles+=1
                    cost=-i/a
                    assert cost>=84,(b,c,i,cost)
                    if cost==84:equal.append((b,c,i,-1/a))
            for (i,a,d),(j,e,f) in combinations(rs,2):
                det=a*f-e*d
                if not det:continue
                m=-f/det;n=d/det
                if m>0 and n>0:
                    pairs+=1
                    cost=i*m+j*n
                    assert cost>84,(b,c,i,j,m,n,cost)
    assert count==260 and equal==[(1,7,3,F(28))]
    print('arms:',count,'quadratics;',singles,'single supports;',pairs,'positive independent pair supports; sole optimum',equal)

if __name__=='__main__':
    census(sys.argv[1]);arm_lp()
