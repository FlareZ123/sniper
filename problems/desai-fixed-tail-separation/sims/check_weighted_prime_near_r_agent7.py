"""Exact diagnostics for weighted prime localization and the near-r pair sign."""
from fractions import Fraction as Q
from itertools import product
from math import comb, lcm, prod
from functools import lru_cache
from check_pure_adjacent_short_offsets_agent7 import T, beta, sigma
from check_prime_cluster_agent7 import log_bounds


def grids():
    n = 0
    for N in range(1, 41):
        L = 1
        for m in range(1, 21):
            L = lcm(L, m)
            B = comb(N+m+1, m)*L
            for k in range(m+1):
                assert comb(N+m+1,m)*comb(m,k) == comb(N+k+1,k)*comb(N+m+1,m-k)
                assert B % comb(N+k+1,k) == 0
                n += 1
    return n


def beta_grid():
    n = 0
    tails = [(), (2,), (3,), (4,), (2,2), (2,3,4), (5,7), (2,2,2,3), (3,3,3)]
    for N, rho in product(range(2, 31), tails):
        W = [Q(0)]+T(rho)
        while W[-1] == 0: W.pop()
        m = len(W)-1
        B = comb(N+m+1,m)*lcm(*range(1,m+1))
        # Integer polynomial in the raw beta coordinate X=(1-Y)/2.
        for k in range(m+1):
            assert sum(W[j]*comb(j,k)*(-2)**k for j in range(k,m+1)).denominator == 1
        for h in range(N//2+1):
            z = B*beta(N,h,W)
            assert z.denominator == 1 and abs(z) <= B
            assert abs(z) <= 2*lcm(*range(1,m+1))*comb(N-h+m,m)
            n += 1
    return n


def scalar_margins():
    n = 0
    for r,L,e in product(range(5,51),range(2,61),range(2,21,2)):
        N = r*L+e+2*r-2
        if 2*(2*L+e+r+1) >= N: continue
        D = (r-2)*L+e+2*r-3
        assert (r-2)*(L+e+r) > D
        for i in range(1,4):
            assert Q(2*L+1+i, N-(2*L+1)-i+1) <= Q(2,r-2)
        if r%2: assert (r-2)*Q(2,r-2)**3 < 1
        n += 1
    return n


def folded_pairs(parts):
    # The smaller side of each complement pair. For r=4 both have size two.
    r=len(parts); N=sum(parts); allset=set(range(r))
    for i in range(r):
        for j in range(i+1,r):
            h=parts[i]+parts[j]
            if 2*h > N: continue
            if 2*h==N and r==4 and (i,j)>tuple(sorted(allset-{i,j})): continue
            yield h,sigma(parts[i])*sigma(parts[j])


def pair_signs():
    n = 0
    for r,L,e,rho in product(range(4,13),[16,24,32,49,60],range(2,11,2),[(),(2,),(3,),(2,2),(4,5)]):
        N=r*L+e+2*r-2
        if r>4 and 2*(2*L+e+r+1)>=N: continue
        if (N+r+sum(rho)+len(rho))%2!=1: continue
        W=[Q(0)]+T(rho)
        @lru_cache(None)
        def G(h): return Q(2,(N+1)*comb(N,h))*beta(N,h,W)
        alpha=[L]+[L+1]*(r-2)+[L+e+r]
        bet=[L+2]*(r-1)+[L+e]
        A=sum(s*G(h) for h,s in folded_pairs(alpha))
        B=sum(s*G(h) for h,s in folded_pairs(bet))
        assert A<0<B,(r,L,e,rho,A,B)
        if r==4:
            assert A==-2*G(2*L+1)+G(2*L+2)
            assert B==3*G(2*L+4)
        else:
            assert A==-(r-2)*G(2*L+1)+comb(r-2,2)*G(2*L+2)+(-1)**r*(G(2*L+e+r)-(r-2)*G(2*L+e+r+1))
            assert B==comb(r-1,2)*G(2*L+4)+(r-1)*G(2*L+e+2)
        n+=1
    return n


def degree_and_height_margins():
    for r,x in [(4,Q(237,1000)), (5,Q(97,500))]:
        assert r*x+x*x>1+(Q(1,(r-1)**r) if r%2 else 0)
        b=r-2
        H=b*log_bounds(1+x/b)[1]+x*log_bounds(1+Q(b)/x)[1]+x
        assert H < (Q(199,200) if r==4 else Q(19,20))
    assert Q(101,100)>1+Q(1,5**6)
    assert log_bounds(Q(6))[1]<Q(9,5)
    assert Q(101,600)*(2*Q(9,5)+2)<Q(19,20)
    assert Q(199,200)<Q(998,1000)
    return 8

if __name__=='__main__':
    print('PASS exact degree/height margins:',degree_and_height_margins())
    print('PASS raw beta denominator transfers:',grids())
    print('PASS integer weighted beta numerators:',beta_grid())
    print('PASS exact pair scalar margins:',scalar_margins())
    print('PASS literal folded pair signs:',pair_signs())
