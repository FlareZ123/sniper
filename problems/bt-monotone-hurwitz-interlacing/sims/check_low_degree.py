"""Exact rational genus-GF checks for d<=5 in normalized variable x.
Uses the independent normalized cut-join recurrence in check_uniform.py.
No numerical roots or floating arithmetic.
"""
from fractions import Fraction as Q
from functools import lru_cache
from check_uniform import partitions, recurrence


def mul(a,b,N):
    out=[Q(0)]*(N+1)
    for i,ai in enumerate(a[:N+1]):
        if ai:
            for j,bj in enumerate(b[:N+1-i]):
                out[i+j]+=ai*bj
    return out


def inv_d(j,x,N):
    a=[Q(1)]
    for i in range(1,N+1):
        a.append(j*a[i-1]+(j*j*x*a[i-2] if i>=2 else 0))
    return a


def noones(x,N):
    # Gamma coordinate polynomials: for d=4, t(A(t+1)^2+Bt);
    # for d=5, t(t+1)(A(t+1)^2+Bt).
    d1,d2,d3,d4=(inv_d(j,x,N) for j in range(1,5))
    e4=mul(mul(mul([1]*(N+1),d1,N),d2,N),d3,N)
    e5=mul(e4,d4,N)
    ab={
        (4,):(mul(e4,[1,-1,x],N),mul(e4,[1,-2,-4*x],N)),
        (2,2):(mul(e4,[4,-6,-6*x],N),mul(mul(mul([1]*(N+1),d1,N),mul(d1,d3,N),N),[2,0,6*x],N)),
        (5,):(mul(e5,[1,-1,5*x],N),mul(e5,[3,-8,-20*x],N)),
        (2,3):(mul(e5,[6,-12,-12*x],N),mul(mul(e5,d1,N),[12,-42,24-84*x,48*x,-48*x*x],N)),
    }
    for mu,(a,b) in ab.items():
        for A,B in zip(a,b):
            assert A>0 and B>0
            assert B<=A if sum(mu)==4 else B>A
    return ab,d1,mul(d1,d2,N)


def main():
    # Rational alpha=A/q, b=(A-q)/q and x=A*q/(A-q)^2.
    # Covers both signs of b, negative x including endpoint, and x>0.
    params=[(-1,1),(-1,2),(-2,1),(-1,10),(-9,10),(0,1),
            (1,100),(1,3),(2,3),(999,1000),(1001,1000),(2,1),(3,1),(17,1)]
    N=20
    count=0
    for A,q in params:
        x=Q(A*q,(A-q)**2)
        ab,d1,d12=noones(x,N)
        assert x>=Q(-1,4)
        F=recurrence(A,q)
        @lru_cache(None)
        def predicted(G,mu):
            d=sum(mu)
            if mu[0]==1:
                L=[Q(0)]*d
                for i,s in enumerate(mu[1:]):
                    new=tuple(sorted((s+1,)+mu[1:i+1]+mu[i+2:]))
                    for j,v in enumerate(predicted(G,new)):
                        L[j]+=s*v
                return tuple(L)
            if d==2:return (Q(0),d1[G])
            if d==3:return (Q(0),d12[G],d12[G])
            a,b=(r[G] for r in ab[mu])
            return (Q(0),a,2*a+b,a) if d==4 else (Q(0),a,3*a+b,3*a+b,a)
        for G in range(N+1):
            for d in range(2,6):
                for mu in partitions(d):
                    actual=tuple(Q(v,(A-q)**G) for v in F(G,mu))
                    assert actual==predicted(G,mu),(A,q,G,mu,actual,predicted(G,mu))
                    count+=1
        F.cache_clear()
    # Test coefficient inequalities also at arbitrary rational x, not only
    # those reached by a rational alpha. Proof covers entire real domain.
    grids=[Q(i,400) for i in range(-100,101)]+[Q(1,10000),Q(10),Q(1000)]
    for x in grids:noones(x,60)
    print('PASS exact normalized recurrence/profile comparisons:',count)
    print('PASS gamma coefficient inequality grid:',len(grids),'parameters, 61 genus coefficients, 4 shapes')

if __name__=='__main__':main()
