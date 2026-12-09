#!/usr/bin/env python3
"""Exact diagnostics for the four-run path transfer and binary tie proof.

Uses only the Python standard library. The analytic proof is unbounded;
these finite checks are not a premise of the theorem.
"""
from fractions import Fraction as F
from itertools import accumulate, combinations
from random import Random


def prod(xs):
    z=F(1)
    for x in xs: z*=x
    return z


def literal(a,A,b,B,c,x):
    M=A[-1]+B[-1]+c
    # The cuts, left to right, are minus^L plus^P minus^Q plus^R.
    cuts=[(False,k) for k in a]+[(True,k) for k in A]
    cuts += [(False,M-k) for k in reversed(B)]
    cuts += [(True,M-k) for k in reversed(b)]
    poles={F(1):F(1)}
    for plus,k in cuts:
        p=x**(-k if plus else -M-k)
        assert p not in poles
        nxt={u:v/(1-p/u) if plus else v/(1-u/p) for u,v in poles.items()}
        if not plus: nxt[p]=sum(v/(1-p/u) for u,v in poles.items())
        poles=nxt
    Z=x**(-2*M)
    return (1-Z)*sum(v/(1-Z/u) for u,v in poles.items())


def branch(a,A,M,x):
    L0=(-1)**len(A)*x**sum(A)/prod(1-x**k for k in [M+i for i in a]+A)
    # (ratio of branch monomial to full branch monomial, coefficient)
    out=[(F(1),L0)]
    for i in a:
        w=1/prod(1-x**(h-i) for h in a if h!=i)
        out.append((x**(M+i), -x**(M+i)*w/prod(1-x**k for k in [M+i]+[M+i-j for j in A])))
    return out


def symmetric(a,A,b,B,c,x):
    M=A[-1]+B[-1]+c; Z=x**(-2*M)
    return (1-Z)*sum(u*v/(1-Z*r*s) for r,u in branch(a,A,M,x) for s,v in branch(b,B,M,x))


def mul(p,q):
    out={}
    for i,a in p.items():
        for j,b in q.items():out[i+j]=out.get(i+j,0)+a*b
    return {i:a for i,a in out.items() if a}


def fac(exps):
    out={0:1}
    for e in exps:
        assert e>0
        out=mul(out,{0:1,e:-1})
    return out


def add(*ps):
    out={}
    for p in ps:
        for i,a in p.items():out[i]=out.get(i,0)+a
    return {i:a for i,a in out.items() if a}


def shift(p,e,s=1):return {i+e:s*a for i,a in p.items()}


def numerator(a,A,b,B,c):
    """Clear the unit denominators of W/x^D in the tied S=D<T case."""
    M=A[-1]+B[-1]+c;D=a+b;S=sum(A);T=sum(B);E=T-D
    assert S==D<T
    P=fac(A);Q=fac(B);L=fac(M+a-i for i in A);R=fac(M+b-i for i in B)
    eL=(-1)**len(A);eR=(-1)**len(B)
    # common denominator P Q (1-x^2M)(1-x^(M-a))(1-x^(M-b))(1-x^D)
    def chain(*ps):
        out={0:1}
        for p in ps:out=mul(out,p)
        return out
    return add(shift(chain(L,R,fac([M-a,M-b,D])),T,eL*eR),
               shift(chain(R,P,fac([2*M,M-b,D])),E,-eR),
               shift(chain(L,Q,fac([2*M,M-a,D])),0,-eL),
               shift(chain(P,Q,fac([2*M,M-a,M-b])),0,-1))


def reduce_binary(p,d):
    out={}
    for e,a in p.items():
        k,r=divmod(e,d);out[r]=out.get(r,0)+a*(1<<k)
    return {r:a for r,a in out.items() if a}


def v2(a):return (abs(a)&-abs(a)).bit_length()-1


def leading_degree(p,d):
    """Exact x-scaled 2-adic valuation after x^d=2."""
    z=reduce_binary(p,d)
    assert z, (p,d)
    return min(d*v2(a)+r for r,a in z.items())


def critical_expected(a,A,b,B,c):
    u=A[0];v=A[1];D=a+b;E=sum(B)-D;M=A[-1]+B[-1]+c
    assert len(A)%2==0 and len(A)>=2 and len(B)>=2
    if E>v:return u,v,'E>v'
    assert len(A)==len(B)==2 and v<u+E
    if E<u:
        d=E
        return d, min(2*d,u) if u!=2*d else v,'E<u'
    if E==u:
        d=v;C=M-b
        return d,min(2*u,C) if C!=2*u else D,'E=u'
    if E<v:return u,E,'u<E<v'
    assert E==v
    C=M-b
    if C!=D:return u,min(C,D),'E=v,C!=D'
    if v!=2*u:return u,min(2*v,v+2*u),'E=v,C=D'
    # This profile is excluded at actual prime powers: u does not divide M.
    assert M%u!=0
    return None,None,'final impossible'


def main():
    rng=Random(740905);rational_count=0;critical_count=0;counts={}
    for _ in range(160):
        la,p,lb,q=[rng.randrange(1,5) for i in range(4)]
        a=list(accumulate(rng.choices(range(1,5),k=la)))
        A=list(accumulate(rng.choices(range(1,5),k=p),initial=a[-1]))[1:]
        b=list(accumulate(rng.choices(range(1,5),k=lb)))
        B=list(accumulate(rng.choices(range(1,5),k=q),initial=b[-1]))[1:]
        c=rng.randrange(1,6);x=F(rng.randrange(2,5))
        assert literal(a,A,b,B,c,x)==symmetric(a,A,b,B,c,x)
        rational_count+=1
    # Generate every (2,2) tie with u<=8, v<=2u+2, E<=v+2,
    # and all admissible a and B1,B2 in this range. Include variable c.
    profiles=[]
    for u in range(2,9):
        for v in range(u+1,2*u+3):
            D=u+v
            for a in range(1,u):
                b=D-a
                for E in range(1,v+3):
                    T=D+E
                    for w in range(b+1,(T+1)//2):
                        z=T-w
                        if w>=z:continue
                        for c in range(1,5):profiles.append((a,[u,v],b,[w,z],c))
    # Also unrestricted longer even left arms (small random masses).
    for _ in range(240):
        a=rng.randrange(1,5);P=rng.choice([2,4,6]);Q=rng.randrange(2,6)
        A=list(accumulate(rng.choices(range(1,6),k=P),initial=a))[1:]
        b=sum(A)-a;B=list(accumulate(rng.choices(range(1,6),k=Q),initial=b))[1:]
        profiles.append((a,A,b,B,rng.randrange(1,7)))
    for a,A,b,B,c in profiles:
        d,e,k=critical_expected(a,A,b,B,c);counts[k]=counts.get(k,0)+1
        if d is None:continue
        actual=leading_degree(numerator(a,A,b,B,c),d)
        assert actual==e,(a,A,b,B,c,d,e,actual,k)
        critical_count+=1
    print('PASS literal four-run rational transfer:',rational_count)
    print('PASS exact binary quotient valuation:',critical_count)
    print('profiles by proof case:',counts)


if __name__=='__main__':main()
