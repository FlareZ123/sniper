"""Exact diagnostics for shared-path shallow-leaf transfer.
Import staircase_corner53.py in the same directory. Standard library only.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, prod
from staircase_corner53 import count, parts, size, moves, particle, shifted_pl


def successors(a, U):
    return tuple(b for b in range(1<<U) if a in moves(b))


def limit_laplace(alpha):
    """Finite shifted-Plancherel recursion; alpha[u-1] = k_u/N."""
    U=len(alpha)
    @lru_cache(None)
    def H(a):
        if a.bit_length()>=U:return F(1)
        q=sum((u+1)*alpha[u-1] for u in range(a.bit_length()+1,U+1))
        bs=successors(a,U)
        ps=[F(2**(1+len(parts(a))-len(parts(b)))*count(b),(size(a)+1)*count(a)) for b in bs]
        assert sum(ps)==1
        return sum(p*H(b) for b,p in zip(bs,ps))/(1+q)
    return H(0)


def finite_joint(h, offsets):
    """Exact normalized transfer probability using separate leaf columns."""
    rs=tuple(h-u+1 for u in offsets)
    zs=tuple(u+1 for u in offsets)
    full=(1<<h)-1
    @lru_cache(None)
    def H(a,z):
        qs=tuple(particle(a,r) for r in rs)
        if any(q>0 and v<=q for q,v in zip(qs,z)):return 0
        if not any(qs):
            return count(a)*factorial(size(a)+sum(z))//(factorial(size(a))*prod(factorial(v) for v in z))
        return sum(H(b,z) for b in moves(a))+sum(H(a,z[:j]+(v-1,)+z[j+1:]) for j,v in enumerate(z) if v)
    n=size(full)
    return F(H(full,zs),count(full)*factorial(n+sum(zs))//(factorial(n)*prod(factorial(v) for v in zs)))


if __name__=='__main__':
    for h in range(1,9):
        n=h*(h+1)//2
        for k in range(1,5):
            assert finite_joint(h,[1]*k)==F(n,n+2*k)
    print('Exact repeated offset-one formula PASS (32 cases)')
    for h in range(2,7):
        for u in range(1,h+1):
            for v in range(u,h+1):
                assert finite_joint(h,[u,v])>=finite_joint(h,[u])*finite_joint(h,[v])
    print('Two-leaf positive association PASS (55 cases)')
    for i in range(1,8):
        a,b,c=F(i,3),F(i+1,4),F(i+2,5)
        assert limit_laplace([a])==1/(1+2*a)
        assert limit_laplace([a,b])==1/((1+2*a+3*b)*(1+3*b))
        assert limit_laplace([a,b,c])==(F(2,3)/(1+4*c)+F(1,3)/(1+4*c)**2)/((1+2*a+3*b+4*c)*(1+3*b+4*c))
    print('Critical Laplace transforms U=1,2,3 PASS (21 cases)')
    for U in range(1,9):
        print('all alpha=1, U=',U,'Laplace=',limit_laplace([F(1)]*U))
