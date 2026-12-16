#!/usr/bin/env python3
"""Exact integer/rational checks of prime-core literal-forcing formulas.

Small arbitrary star polynomials test the algebra (not all define PLRS).
The explicit growing-core family separately tests literal PLRS validity.
No external libraries required.
"""
from collections import Counter
from fractions import Fraction as F
from math import gcd, lcm, prod, isqrt
from random import Random
import itertools


def prime(n):
    return n >= 2 and all(n % t for t in range(2, isqrt(n)+1))


def nextprime(n):
    n += 1
    while not prime(n):
        n += 1
    return n


def phi(m):
    return sum(gcd(i, m) == 1 for i in range(1, m+1))


def mobius(n):
    k = 0
    for p in range(2, isqrt(n)+1):
        if n % p == 0:
            n //= p
            k += 1
            if n % p == 0:
                return 0
    if n > 1:
        k += 1
    return (-1)**k


def fact(q, e, uv):
    fac = Counter({q: e})
    for (p,a), (u,v) in uv.items():
        fac[p**a] += u
        fac[q*p**a] += v
    return +fac


def length(fac):
    return 1+sum(phi(m)*e for m,e in fac.items())


def product_at_one(q,e,uv):
    return q**e*prod(p**u for (p,a),(u,v) in uv.items())


def actual(fac,L):
    return +Counter({m:e-int(L%m==0) for m,e in fac.items()})


def literal_complement(fac,L,N):
    # A=(1-z^L)/((1-z)^2 R), expand via exact binomial products.
    ex = Counter({1:-2, L:1})
    for m,e in fac.items():
        for t in range(1,m+1):
            if m%t==0:
                ex[t] -= e*mobius(m//t)
    arr = [1]+[0]*(N-1)
    for t,e in sorted(ex.items()):
        if e > 0:
            for _ in range(e):
                for n in range(N-1,t-1,-1):
                    arr[n] -= arr[n-t]
        else:
            for _ in range(-e):
                for n in range(t,N):
                    arr[n] += arr[n-t]
    return arr


def conv(A,B):
    q = len(A)
    C = [0]*q
    for i,x in enumerate(A):
        if x:
            for j,y in enumerate(B):
                if y:
                    C[(i+j)%q] += x*y
    return C


def indicator(q,b,t):
    # Also supports repeated residues (when used as unnormalized probability).
    A = [0]*q
    for j in range(t):
        A[b*j%q] += 1
    return A


def imbalance(q,uv):
    w = [0]*q
    M = 1
    for (p,a),(u,v) in uv.items():
        w[pow(p,a,q)] += u-v
        w[pow(p,a-1,q)] -= u-v
        M *= p**v
    assert w[0]==sum(w)==0
    return w,M


def kernel(q,w):
    neg = [a for a in range(1,q) for _ in range(-w[a])]
    pos = [b for b in range(1,q) for _ in range(w[b])]
    assert len(neg)==len(pos)
    A = indicator(q,1,1)
    masses = []
    for a,b in zip(neg,pos):
        t = a*pow(b,-1,q)%q
        assert 1 <= t < q
        A = conv(A,indicator(q,b,t))
        masses.append(t)
    assert sum(A)==prod(masses)
    assert max(A) <= (prod(masses)//max(masses) if masses else 1)
    return A,len(neg)


def centered(A):
    av = F(sum(A),len(A))
    return [x-av for x in A]


def formula(q,e,uv,L):
    mu = 1-F(L,product_at_one(q,e,uv))
    w,M = imbalance(q,uv)
    assert (L-1+e-sum(s*w[s] for s in range(q)))%q==0
    A,K = kernel(q,w)
    signed = sum(max(0,w[s]+w[q-s]) for s in range(1,(q+1)//2)) if q>2 else 0
    if q==2: assert K==0
    assert signed<=K
    if e==0 or (e==1 and L%q==0):
        return [mu]*q,K,M
    if e==1:
        A = conv(indicator(q,1,L%q),A)
        coef = F(1,M)
        T = q**K
        Ts = q**signed
    else:
        assert e==2 and L%q==0
        coef = F(L,q*M)
        T = F(L,q)*q**max(K-1,0)
        Ts = F(L,q)*q**max(signed-1,0)
    out = [mu-coef*x for x in centered(A)]
    assert max(abs(x-mu) for x in out)<=F(T,M)
    assert max(abs(x-mu) for x in out)<=F(Ts,M)
    assert sum(out)==q*mu
    return out,K,M


def one_tower_formula(q,e,uv,L):
    paired=prod(p**min(u,v) for (p,a),(u,v) in uv.items())
    unpaired=[(p,a) for (p,a),(u,v) in uv.items() for _ in range(max(0,u-v))]
    if unpaired:
        p=unpaired[0][0]
        b=max(a for _,a in unpaired)
        if sorted(unpaired)!=[(p,a) for a in range(1,b+1)]:
            return None
        top=p**b
    else:
        top=1
    P=indicator(q,1,1)
    den=paired
    for (p,a),(u,v) in uv.items():
        for _ in range(max(0,v-u)):
            P=conv(P,indicator(q,p**(a-1),p))
            den*=p
    mu=1-F(L,product_at_one(q,e,uv))
    if e==0 or (e==1 and L%q==0):
        return [mu]*q
    t=(L if e==1 else 1)*pow(top,-1,q)%q
    A=conv(indicator(q,top,t),P)
    coef=F(1,den) if e==1 else F(L,q*den)
    out=[mu-coef*x for x in centered(A)]
    bound=F(1,paired) if e==1 else F(L,q*paired)
    assert max(abs(x-mu) for x in out)<=bound
    return out


def check_case(q,e,uv,max_period=18000):
    fac=fact(q,e,uv)
    if not fac:
        return None
    L=length(fac)
    act=actual(fac,L)
    if any(v!=1 for v in act.values()):
        return None
    period=lcm(q,*act.keys())
    if period>max_period or L>1500:
        return None
    expected,K,M=formula(q,e,uv,L)
    seq=literal_complement(fac,L,period+min(period,7))
    assert seq[:min(period,7)]==seq[period:]
    real=[F(sum(1-seq[n] for n in range(r,period,q)),period//q) for r in range(q)]
    assert real==expected,(q,e,uv,L,real,expected)
    tower=one_tower_formula(q,e,uv,L)
    if tower is not None:
        assert tower==real
    return period,tower is not None, e==2, e==1 and L%q==0, any(fac[m]>act[m] for m in fac)


def geom_mult(r,m,s):
    h=[0]*(len(r)+(m-1)*s)
    for n in range(len(h)):
        h[n]=(r[n] if n<len(r) else 0)+(h[n-s] if n>=s else 0)-(r[n-m*s] if m*s<=n<m*s+len(r) else 0)
    return h


def valid_family(k):
    ps=[5]
    while len(ps)<k: ps.append(nextprime(ps[-1]))
    q=nextprime(ps[-1])
    a=nextprime(q*ps[-1])
    b=2 if a%q!=2 else 3
    assert a<=2*q*ps[-1] and b!=a%q
    r=[1]*a
    r=geom_mult(r,q,b)
    for p in ps:
        r=geom_mult(r,p,q*p)
    L=len(r)
    assert L==a+b*(q-1)+sum(q*p*(p-1) for p in ps)
    assert r[0]==r[1]==r[-1]==1 and min(r)>=1
    assert all(r[j]<=2*r[j-1] for j in range(1,L))
    uv={(a,1):(1,0),(b,1):(0,1),**{(p,2):(1,1) for p in ps}}
    fac=fact(q,1,uv)
    act=actual(fac,L)
    assert q in act and all(q*p*p in act for p in ps)
    assert all(v==1 for v in fac.values())
    w,M=imbalance(q,uv)
    K=sum(max(x,0) for x in w)
    assert K<=1 and M==b*prod(ps)
    assert one_tower_formula(q,1,uv,L)==formula(q,1,uv,L)[0]
    assert M>=q**K
    if k==1:
        # Independent literal startup recurrence, not a series expansion.
        c=[2*r[j-1]-r[j] for j in range(1,L)]+[2*r[-1]]
        H=[1]; gaps=[0]; total=1
        for n in range(1,3*L):
            h=sum(c[i-1]*H[n-i] for i in range(1,min(n,L)+1))+(n<L)
            gaps.append(1+total-h); H.append(h); total+=h
        assert gaps==[1-x for x in literal_complement(fac,L,len(gaps))]
    print('valid family',k,'L',L,'q',q,'K',K,'M',M,'period lower',q*prod(p*p for p in ps),flush=True)
    return L


def main():
    rng=Random(1412130526)
    cases=positions=towers=repeated=canceled_q=canceled_any=0
    # Exhaustive tiny family, followed by deterministic randomized powers and multiplicities.
    for q in (2,3,5,7):
        ps=[p for p in (2,3,5,7) if p!=q][:2]
        for e in range(3):
            for pairs in itertools.product([(0,0),(1,0),(0,1),(1,1),(2,0),(0,2)],repeat=len(ps)):
                uv={(p,1):uv for p,uv in zip(ps,pairs)}
                result=check_case(q,e,uv)
                if result:
                    n,t,r,c,ca=result; cases+=1;positions+=n;towers+=t;repeated+=r;canceled_q+=c;canceled_any+=ca
    for _ in range(650):
        q=rng.choice((2,3,5,7,11,13))
        ps=rng.sample([p for p in (2,3,5,7,11,13) if p!=q],rng.randint(1,3))
        uv={(p,a):(rng.randrange(2),rng.randrange(2)) for p in ps for a in range(1,rng.randint(1,2)+1)}
        e=rng.randrange(3)
        result=check_case(q,e,uv)
        if result:
            n,t,r,c,ca=result;cases+=1;positions+=n;towers+=t;repeated+=r;canceled_q+=c;canceled_any+=ca
    print('exact small star cases',cases,'period positions',positions,'one tower',towers,'e=2',repeated,'q canceled',canceled_q,'any canceled',canceled_any,flush=True)
    coefficients=sum(valid_family(k) for k in range(1,9))
    print('valid family coefficient gates',coefficients)

if __name__=='__main__':
    main()
