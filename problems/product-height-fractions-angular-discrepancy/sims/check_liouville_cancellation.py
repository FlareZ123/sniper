#!/usr/bin/env python3
"""Exact rational diagnostics for resonant sawtooth cancellation.
No claim that finite rational checks prove irrational limits or analytic bounds.
"""
from fractions import Fraction as Q
from math import gcd, lcm
from random import Random


def floor_sum(n, m, a, b):
    """Sum floor((a*i+b)/m) for 0 <= i < n; exact, signed a,b."""
    assert n >= 0 and m > 0
    qa, a = divmod(a, m)
    qb, b = divmod(b, m)
    ans = qa*n*(n-1)//2 + qb*n
    while True:
        qa, a = divmod(a, m)
        qb, b = divmod(b, m)
        ans += qa*n*(n-1)//2 + qb*n
        y = a*n + b
        if y < m:
            return ans
        n, b = divmod(y, m)
        m, a = a, m


def psi_sum(alpha, n, phase=Q(0)):
    """Sum ({alpha*j+phase}-1/2), 1 <= j <= n."""
    m = lcm(alpha.denominator, phase.denominator)
    a = int(alpha*m)
    b = int(phase*m)
    return alpha*n*(n+1)/2 + phase*n - floor_sum(n,m,a,a+b) - Q(n,2)


def difference(alpha, m, n, phase=Q(0)):
    return psi_sum(alpha,n,phase) - psi_sum(m*m*alpha,n//m,m*phase)


def difference_uv(alpha, u, v, n, phase=Q(0)):
    lam=Q(u,v)
    return psi_sum(alpha,n,phase) - psi_sum(lam*lam*alpha,v*n//u,lam*phase)


def generic_block_checks(rng):
    good=0; general=0
    for _ in range(12000):
        u=rng.randrange(2,12); v=rng.randrange(1,u)
        if gcd(u,v)!=1: continue
        s=rng.randrange(1,150); r=rng.randrange(-2*s,2*s)
        if gcd(r,s)!=1: continue
        delta=Q(rng.randrange(-100,101),rng.randrange(1,100000))
        alpha=Q(r,s)+delta
        theta=Q(rng.randrange(-200,200),rng.randrange(1,200))
        L=rng.randrange(0,100000)
        d=gcd(u*u*r,v*v*s)
        assert (u*u*v*v)%d==0
        ell=u*v*s
        c=u*v+d
        got=abs(difference_uv(alpha,u,v,L*ell,theta))
        assert got <= Q(c*L,2)+4*abs(delta)*ell*ell*L+c
        general+=1
        if d==u*v:
            assert s%u==0
            assert abs(difference_uv(alpha,u,v,L*s,theta)) <= 4*abs(delta)*s*s*L+2
            good+=1
    return general,good


def modular_checks():
    # Positive words in T(1),T(2) reach every matrix of determinant +/-1
    # over these small moduli. General proof in manuscript uses CRT.
    checked=0
    for m in range(2,16):
        I=(1,0,0,1)
        found={I}; todo=[I]
        for a,b,c,d in todo:
            for k in (1,2):
                x=((k*a+b)%m,a,(k*c+d)%m,c)
                if x not in found: found.add(x);todo.append(x)
        expected={(a,b,c,d) for a in range(m) for b in range(m)
                  for c in range(m) for d in range(m)
                  if (a*d-b*c)%m in {1%m,(-1)%m}}
        assert found==expected
        checked+=len(found)
    return checked


def convergents(m, levels):
    # [0; m(m+1), A1,m^2,A2,m^2,...], A_j=s_j^j
    p0,p1=1,0
    q0,q1=0,1
    p0,p1=p1,m*(m+1)*p1+p0
    q0,q1=q1,m*(m+1)*q1+q0
    resonant=[Q(p1,q1)]
    next_den=[]
    for j in range(1,levels+1):
        A=q1**j
        p0,p1=p1,A*p1+p0
        q0,q1=q1,A*q1+q0
        next_den.append(q1)
        p0,p1=p1,m*m*p1+p0
        q0,q1=q1,m*m*q1+q0
        resonant.append(Q(p1,q1))
    return resonant,next_den


def main():
    rng=Random(76)
    for _ in range(10000):
        n=rng.randrange(50); m=rng.randrange(1,60)
        a=rng.randrange(-200,200); b=rng.randrange(-200,200)
        assert floor_sum(n,m,a,b)==sum((a*i+b)//m for i in range(n))
    checks=0
    for _ in range(12000):
        m=rng.randrange(2,9)
        h=rng.randrange(1,80)
        if gcd(m,h)!=1: continue
        s=m*h
        r=rng.randrange(-2*s,2*s)
        if gcd(r,s)!=1: continue
        delta=Q(rng.randrange(-100,101),rng.randrange(1,100000))
        alpha=Q(r,s)+delta
        theta=Q(rng.randrange(-200,200),rng.randrange(1,200))
        L=rng.randrange(0,100000)
        got=abs(difference(alpha,m,L*s,theta))
        assert got <= 4*abs(delta)*s*s*L+2,(m,r,s,delta,L,theta,got)
        checks+=1
    rec_checks=0
    max_bits=0
    for m in range(2,8):
        rs,nd=convergents(m,5)
        alpha=rs[-1]
        for j,r in enumerate(rs[:-1]):
            s=r.denominator
            assert s%(m*m)==m
            assert abs(alpha-r) <= Q(1,s*nd[j])
            assert rs[j+1].denominator <= (m*m+1)*nd[j]
            for n in [s-1,s,s+1,nd[j]-1,nd[j],nd[j]+1,rs[j+1].denominator-1]:
                if n<0 or n>=rs[-1].denominator: continue
                for _ in range(8):
                    theta=Q(rng.randrange(-1000,1001),rng.randrange(1,1001))
                    X=n; ph=theta; bound=Q(0); depth=0
                    while X>=rs[0].denominator:
                        i=max(i for i,r in enumerate(rs[:-1]) if r.denominator<=X)
                        r=rs[i]; s=r.denominator; L=X//s
                        assert L>=1
                        delta=alpha-r
                        assert abs(delta)*s*X <= m*m+1
                        complete=difference(alpha,m,L*s,ph)
                        bound+=4*abs(delta)*s*s*L+2
                        tail=X-L*s
                        ph2=ph+alpha*L*s
                        assert difference(alpha,m,X,ph)==complete+difference(alpha,m,tail,ph2)
                        X,ph=tail,ph2;depth+=1
                    bound+=rs[0].denominator
                    assert abs(difference(alpha,m,n,theta))<=bound
                    assert bound <= (4*(m*m+1)+2)*depth+rs[0].denominator
                    max_bits=max(max_bits,n.bit_length())
                    rec_checks+=1
    general,good=generic_block_checks(rng)
    mod=modular_checks()
    print(f'PASS 10000 floor sums; {checks} complete-block bounds; {rec_checks} resonant recursive phase bounds; {general} general rational-square blocks; {good} resonant rational-square blocks; {mod} modular states; max X bits {max_bits}')

if __name__=='__main__': main()
