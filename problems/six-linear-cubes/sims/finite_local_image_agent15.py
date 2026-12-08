#!/usr/bin/env python3
"""Exact modular replay for the finite local-image theorem, no dependencies."""
from itertools import product
import random


def vp(x, p):
    if x == 0:
        return 10**9
    z = 0
    while x % p == 0:
        x //= p
        z += 1
    return z


def cutoff(p, h):
    return 30*h + 8*(vp(6,p)) + 6*(2 if p == 3 else 1) + 7


def precision(p, slopes, n):
    return 2*(sum(vp(a,p) for a in slopes) + vp(6,p) + n)+1


def det2(a,b,c,d):
    return a*d-b*c


def newton2(p, x, ij, equations, jacobian, P):
    """Lift an approximate two-equation zero to modulus p**P."""
    mod = p**P
    x = [v%mod for v in x]
    i,j = ij
    for _ in range(P+2):
        f,g = equations(x)
        K = min(vp(f,p),vp(g,p))
        if K >= P:
            return x
        u,v = jacobian(x)
        a,b,c,d = u[i],u[j],v[i],v[j]
        D = det2(a,b,c,d)
        beta = vp(D,p)
        assert K > 2*beta
        power = p**beta
        inv = pow(D//power, -1, mod)
        di,dj = (b*g-d*f), (c*f-a*g)
        assert di%power == dj%power == 0
        x[i] = (x[i]+di//power*inv)%mod
        x[j] = (x[j]+dj//power*inv)%mod
        assert min(vp(y,p) for y in equations(x)) > K
    raise AssertionError('Newton failed to converge')


def gauge(a,b,p,P):
    """Put unit slopes first, gauge b0=0, eliminate b1 modulo p**P."""
    perm=sorted(range(6),key=lambda j:vp(a[j],p))
    a=[a[j] for j in perm]
    b=[b[j] for j in perm]
    M=p**P
    lam=b[0]*pow(a[0],-1,M)%M
    b=[(v-lam*w)%M for v,w in zip(b,a)]
    return a,b[2:]


def eliminated(a,p,P,N):
    """Q,F-N and gradients using integer representatives of unit inverses.
    Exact evaluations are congruent to the p-adic polynomials mod p**P.
    """
    M=p**P
    k=pow(a[1]**2,-1,M)
    t=[-k*w*w for w in a[2:]]
    def eq(x):
        b2=sum(u*v for u,v in zip(t,x))
        return a[1]*b2*b2+sum(w*v*v for w,v in zip(a[2:],x)), b2**3+sum(v**3 for v in x)-N
    def jac(x):
        b2=sum(u*v for u,v in zip(t,x))
        return ([2*(a[1]*b2*u+w*v) for u,w,v in zip(t,a[2:],x)],
                [3*(b2*b2*u+v*v) for u,v in zip(t,x)])
    return eq,jac


def best_minor(p,x,jac):
    u,v=jac(x)
    return min(((i,j) for i in range(len(x)) for j in range(i+1,len(x))),key=lambda ij:vp(det2(u[ij[0]],u[ij[1]],v[ij[0]],v[ij[1]]),p))


def pointwise_replay(a,b,p):
    assert sum(v**3 for v in a)==0
    assert sum(w*w*v for w,v in zip(a,b))==0
    assert sum(w*v*v for w,v in zip(a,b))==0
    N=sum(v**3 for v in b)
    if not N: return False
    n=vp(N,p)
    K=precision(p,a,n)
    P=K+7
    a,x=gauge(a,b,p,K)
    # The low-precision vector is also a root for a perturbed target modulo p**K.
    T=N+p**K*(1+p)
    eq,jac=eliminated(a,p,P,T)
    assert all(v%p**K==0 for v in eq(x))
    i,j=best_minor(p,x,jac)
    u,v=jac(x)
    assert vp(det2(u[i],u[j],v[i],v[j]),p) <= (K-1)//2
    y=newton2(p,x,(i,j),eq,jac,P)
    assert all(v%p**P==0 for v in eq(y))
    return True


def pair_tangent(w,block,p,h):
    pairs=[(i,j) for i in block for j in block if i<j]
    for i,j in pairs:
        g=p**min(vp(w[i],p),vp(w[j],p))
        z=[0]*6
        z[i]=w[j]//g
        z[j]=-w[i]//g
        q=sum(a*v*v for a,v in zip(w,z))
        if q and vp(q,p)<=3*h+vp(2,p):
            assert sum(a*v for a,v in zip(w,z))==0
            return z,q
    raise AssertionError('no bounded tangent pair')


def near_binary_replay(a,p,S):
    # S is an exact zero-sum subset here. The proof only needs p**T | s.
    w=[x**3 for x in a]
    assert sum(w)==0
    h=max(vp(x,p) for x in a)
    v2,v3=vp(2,p),vp(3,p)
    c=2 if p==3 else 1
    E=3*h+v2+v3+c
    T=9*h+3*(v2+v3)+3*c+4
    s=sum(w[i] for i in S)
    assert vp(s,p)>=T
    comp=set(range(6))-set(S)
    block=S if len(S)>=3 else comp
    z,q=pair_tangent(w,block,p,h)
    d=vp(q,p)
    sign=1 if block==S else -1
    i=min(S,key=lambda j:vp(w[j],p))
    j=min(comp,key=lambda j:vp(w[j],p))
    assert vp(w[i],p)+vp(w[j],p)<=3*h
    u=[int(i in S) for i in range(6)]
    def eq(x):
        return sum(a*v for a,v in zip(w,x)),sum(a*v*v for a,v in zip(w,x))
    def jac(x):
        return w,[2*a*v for a,v in zip(w,x)]
    checked=0
    for e in range(E,E+3):
        n=v3-v2+2*e+d
        P=max(T,n+c+5)
        for t in (1,2,3,4,5):
            if t%p==0: continue
            x=[u0+p**e*t*z0 for u0,z0 in zip(u,z)]
            y=newton2(p,x,(i,j),eq,jac,P)
            F=sum(a*v**3 for a,v in zip(w,y))
            lead=3*sign*q*p**(2*e)*t*t
            assert vp(F,p)==n
            assert vp(2*F-lead,p)>=v2+n+c
            assert n<cutoff(p,h)
            checked+=1
    return checked


def main():
    rng=random.Random(151212)
    point=near=0
    for p in (2,3,5,7,11,13,19):
        for _ in range(24):
            A,B,C=[rng.randint(1,25) for _ in range(3)]
            if all(x%p==0 for x in (A,B,C)): continue
            a=[A,-A,B,-B,C,-C]
            u,v=rng.randint(-5,5),rng.randint(-5,5)
            s1=B*B*u+C*C*v
            s2=-A*A*u
            s3=-A*A*v
            b=[s1,s1,s2,s2,s3,s3]
            point+=pointwise_replay(a,b,p)
            # Exact opposite pair is an ordinary binary subset with a >=3 complement.
            S={0,1}
            near+=near_binary_replay(a,p,S)
    # Nonpaired actual witness from the preceding coercivity manuscript.
    a=[1,80,-27,-45,-57,-60]
    b=[0,477,-160,-268,-340,-358]
    for p in (2,3,5,7,11,13,19,211):
        point+=pointwise_replay(a,b,p)
    print(f'PASS {point} pointwise lifts; {near} binary perturbation lifts')


if __name__=='__main__':
    main()
