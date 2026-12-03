"""Exact diagnostics for rank-two spherical-cap theorem (standard library)."""
from fractions import Fraction as Q
from itertools import permutations
from math import comb, factorial, prod
from random import Random


def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])


def add(a,b):
    return (a[0]+b[0],a[1]+b[1])


def conj(a):
    return (a[0],-a[1])


def norm(a):
    return a[0]*a[0]+a[1]*a[1]


def cycle_sum(w,d):
    n=len(w)
    K=[[add((d*d,0),mul(conj(a),b)) for b in w] for a in w]
    total=(0,0)
    for p in permutations(range(1,n)):
        order=(0,)+p+(0,)
        z=(1,0)
        for a,b in zip(order,order[1:]): z=mul(z,K[a][b])
        total=add(total,z)
    assert total[1]==0
    return total[0]


def matching_sums(ids,dots):
    if not ids: return [Q(1)]
    i,*rest=ids
    out=matching_sums(rest,dots)+[Q(0)]
    for j in rest:
        for k,v in enumerate(matching_sums([a for a in rest if a!=j],dots)):
            out[k+1]+=dots[i][j]*v
    return out


def oddfactor(k):
    return prod(range(1,2*k,2))


def F(n,q):
    return 1+q**n-Q(n,n-1)*sum(q**k/Q(comb(n-2,k-1)) for k in range(1,n))


def a(n,j):
    return Q(1,(n-1)*comb(n-2,j-1))


def A(n,j,q):
    d=n-2*j
    return j*a(n,j)*(1+q**d)-d*sum(a(n,j+l)*q**l for l in range(1,d))


def equal_latitude_formula(w,d):
    n=len(w); q=Q(norm(w[0]),d*d)
    assert all(norm(z)==norm(w[0]) for z in w)
    E=[(1,0)]+[(0,0)]*n
    for z in w:
        for k in range(n,0,-1): E[k]=add(E[k],mul(z,E[k-1]))
    e2=[Q(norm(z),d**(2*k)) for k,z in enumerate(E)]
    out=F(n,q)+sum(A(n,j,q)*e2[j] for j in range(1,(n+1)//2))
    if n%2==0: out+=n//2*a(n,n//2)*e2[n//2]
    return out


def main():
    q=Q(5,8)
    bounds={4:Q(2,3),5:Q(1,2),6:Q(3,7),7:Q(7,18),8:Q(4,11)}
    gaps={d:1+q**d-q-q**(d-1)-c*sum(q**l for l in range(2,d-1)) for d,c in bounds.items()}
    assert all(x>0 for x in gaps.values())
    assert q+q**8<Q(13,20) and Q(203,120)-Q(25,36)==Q(359,360)
    assert F(6,Q(309,500))>0>F(6,Q(619,1000))
    assert F(6,q)==Q(-4359,262144) and F(7,q)==Q(496171,6291456)
    assert Q(8,7)*(q+q**7+q*q/(6*(1-q)))<1
    assert F(3,Q(1,2))==0<F(4,Q(1,2)) and F(5,Q(1,2))>0
    for n in range(3,81):
        for j in range(1,(n+1)//2): assert A(n,j,q)>0
    rng=Random(20261203); count=0
    for n in range(2,8):
        for _ in range(20):
            d=rng.randrange(1,5)
            w=[(rng.randrange(-3,4),rng.randrange(-3,4)) for i in range(n)]
            bloch=[(Q(2*d*x,d*d+x*x+y*y),Q(2*d*y,d*d+x*x+y*y),Q(d*d-x*x-y*y,d*d+x*x+y*y)) for x,y in w]
            dots=[[sum(x*y for x,y in zip(u,v)) for v in bloch] for u in bloch]
            c=cycle_sum(w,d)
            exact=Q(c,factorial(n-1)*prod(d*d+norm(z) for z in w))
            sums=matching_sums(list(range(n)),dots)
            assert exact==Q(1,2**(n-1))*sum(v/oddfactor(k) for k,v in enumerate(sums))
            # Equal-radius case: q=5/d^2, chosen with several rational phases.
            w=[rng.choice([(1,2),(2,1),(-1,2),(-2,1),(1,-2),(2,-1),(-1,-2),(-2,-1)]) for i in range(n)]
            exact=Q(cycle_sum(w,d),factorial(n-1)*d**(2*n))
            assert exact==equal_latitude_formula(w,d)
            count+=1
    print('PASS',count,'exact Pauli and equal-latitude identities; cap bounds',gaps)


if __name__=='__main__': main()
