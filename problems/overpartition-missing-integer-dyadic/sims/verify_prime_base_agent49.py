#!/usr/bin/env python3
"""Exact standard-library regression for the prime-base Deuring strip.

No numerical class-number oracle: small exact-order cases are checked by
independent primitive reduced-form counts.  Synthetic tests cover arbitrary
birth exponents and all character signs, not an infinite-tail assertion.
"""
from functools import lru_cache
from itertools import product
from math import gcd, isqrt, lcm, prod
import argparse
import random


def factor(n):
    assert n >= 1
    ans = {}
    q = 2
    while q*q <= n:
        while n % q == 0:
            ans[q] = ans.get(q, 0) + 1
            n //= q
        q = 3 if q == 2 else q + 2
    if n > 1:
        ans[n] = ans.get(n, 0) + 1
    return ans


def divisors(n):
    ds = [1]
    for q, e in factor(n).items():
        ds = [d*q**i for d in ds for i in range(e+1)]
    return sorted(ds)


def mu(n):
    f = factor(n)
    return 0 if any(e > 1 for e in f.values()) else (-1)**len(f)


def leg(a, p):
    z = pow(a % p, (p-1)//2, p)
    assert z in (0, 1, p-1)
    return -1 if z == p-1 else z


def jac(a, b):
    assert b > 0 and b % 2
    return prod(leg(a, p)**e for p, e in factor(b).items())


def geom(p, e):
    return sum(p**i for i in range(e+1))


def triangle(e):
    return (e*(e+1)//2) % 2


def liouville(f):
    return (-1)**sum(f.values())


def tau(f):
    return sum(triangle(e) for e in f.values()) % 2


def is_special(p, q):
    return q % 8 == 1 and leg(-p, q) == -1


def mob(n, fun):
    return sum(mu(n//d)*fun(d) for d in divisors(n))


def power_indices(n):
    f = factor(n)
    assert set(f) <= {3, 5}
    return f.get(3, 0), f.get(5, 0)


def aeps(eps, u):
    return 1 if u == 0 else (eps-1)*eps**(u-1)


def jac_mob(D, X1, n):
    u, v = power_indices(n)
    z = jac(D, X1)*aeps(jac(3, D), u)*aeps(jac(5, D), v)
    if D == 7:
        z = -z + 2*jac(D, X1)*mu(n)
    return z


def lam_mob(n, fs):
    """Four-corner formula: fs(d) is the factor dictionary of X(d)."""
    u, v = power_indices(n)
    if not u and not v:
        return liouville(fs(1))
    if not u or not v:
        ell = 3 if u else 5
        lower = liouville(fs(n//ell))
        top = liouville(fs(n))
        return lower*(top*lower-1)
    l = liouville(fs(n//15))
    a = liouville(fs(n//5))*l
    b = liouville(fs(n//3))*l
    c = liouville(fs(n))*l*a*b
    return l*((a-1)*(b-1)+a*b*(c-1))


def prim_factors(n, fs):
    """Recover exactly the primitive rank-n prime powers by Mobius."""
    result = {}
    for d in divisors(n):
        for q, e in fs(d).items():
            result[q] = result.get(q, 0) + mu(n//d)*e
    assert all(e >= 0 for e in result.values())
    return {q:e for q,e in result.items() if e}


def hprime8(p):
    assert p % 8 == 7
    return sum(leg(a, p) for a in range(1, (p-3)//4 + 1)) % 8


def factmod(n, p):
    z = 1
    for a in range(1, n+1):
        z = z*a % p
    return z


def hprime4(p):
    return -leg(factmod((p-1)//2, p), p) % 4


def hcomp8(D):
    """A139 semiprime and triple formulas, without class-number enumeration."""
    ps = sorted(factor(D))
    w = len(ps)
    if w >= 4:
        return 0
    if w == 2:
        p, q = sorted(ps, key=lambda x: x % 8, reverse=True)
        assert p % 8 == 7 and q % 8 == 1
        chi = leg(p, q)
        s = (q-1)//4
        z = pow(p, -s, q)
        if chi == -1:
            z = -z*factmod((q-1)//2, q) % q
        assert z in (1, q-1), (D, z)
        z = 1 if z == 1 else -1
        return 2*(-(chi == -1)*leg(factmod((p-1)//2, p), p)+1-z) % 8
    assert w == 3
    neg = [p for p in ps if p % 8 == 7]
    if len(neg) == 1:
        p, = neg
        q, r = [x for x in ps if x != p]
        x, y, z = (leg(p,q)==-1), (leg(p,r)==-1), (leg(q,r)==-1)
        eta = (x*y+x*z+y*z) % 2
    else:
        assert len(neg) == 3
        eta = (1 + sum(prod(leg(q,p)==-1 for q in ps if q != p) for p in ps)) % 2
    return 4*eta


@lru_cache(None)
def hforms(m):
    """Number of primitive positive reduced forms of discriminant -m.

    This is independent of the Dirichlet/character arithmetic used above.
    Count the boundary only for b >= 0.
    """
    assert m % 8 == 7
    z = 0
    for a in range(1, isqrt(m//3)+1):
        for b in range(-a if a % 2 else -a+1, a+1, 2):
            if (m+b*b) % (4*a):
                continue
            c = (m+b*b)//(4*a)
            if c < a or ((abs(b)==a or a==c) and b<0):
                continue
            if gcd(gcd(a, abs(b)), c) == 1:
                z += 1
    return z


@lru_cache(None)
def fields(t):
    """Cumulative norm rows D -> maximum conductor |V_D(t)|."""
    result = {}
    norm = 1 << (t+2)
    for x in range(1, isqrt(norm-1)+1, 2):
        fac = factor(norm-x*x)
        D = prod(p for p,e in fac.items() if e%2)
        f = prod(p**(e//2) for p,e in fac.items())
        assert D % 8 == 7 and D not in result, (t,D)
        result[D] = f
    return result


@lru_cache(None)
def orders(t):
    return frozenset(D*f*f for D,V in fields(t).items() for f in divisors(V))


def exact_orders(t):
    return orders(t).difference(*(orders(d) for d in divisors(t) if d<t))


def field_data(D, t):
    h = next(d for d in divisors(t) if D in fields(d))
    V1 = fields(h)[D]
    ram = {p: factor(V1).get(p,0) for p in factor(D)}
    M = prod(p**e for p,e in ram.items())
    R = prod(geom(p,e) for p,e in ram.items())
    N = prod(e+1 for e in ram.values())
    def fs(d):
        V = fields(h*d)[D]
        assert all(factor(V).get(p,0)==e for p,e in ram.items())
        return factor(V//M)
    return h, R, N, fs


def direct_prime_field(D, t, ms):
    z = 0
    for m in ms:
        f = factor(m)
        if prod(q for q,e in f.items() if e%2) != D:
            continue
        H = hforms(m)
        assert H % t == 0
        z += H//t-2**(len(f)-1)
    return z % 8


def prime_field_formula(p, t, h, R, N, fs):
    n = t//h
    pf = prim_factors(n, fs)
    C = tau({q:e for q,e in pf.items() if not is_special(p,q)})
    mj = jac_mob(p,prod(q**e for q,e in fs(1).items()),n)
    ml = lam_mob(n,fs)
    return (t*hprime8(p)*(R%2)*mj - N*ml + 4*(R%2)*C) % 8


def prime_unweighted(t, D, h, N, fs):
    n = t//h
    return N*(lam_mob(n,fs)+4*tau(prim_factors(n,fs))) % 8


def comp_weighted(t, D, h, R, fs):
    n = t//h
    return t*hcomp8(D)*R*jac_mob(D,prod(q**e for q,e in fs(1).items()),n) % 8


def deuring(t):
    return mob(t, lambda d: 1 << d)


def direct_test(ts):
    cases = 0
    for t in ts:
        ms = exact_orders(t)
        E = 0
        S = 0
        W = 0
        Wdirect = 0
        E_direct = 0
        S_direct = 0
        Htot = 0
        for m in ms:
            fac = factor(m)
            D = prod(q for q,e in fac.items() if e%2)
            H = hforms(m)
            assert H%t == 0, (m,t,H)
            Htot += H
            if len(factor(D)) == 1:
                S_direct += 2**(len(fac)-1)
                E_direct += H//t-2**(len(fac)-1)
            else:
                Wdirect += H//t
        for D in fields(t):
            h,R,N,fs = field_data(D,t)
            n = t//h
            X = lambda d:prod(q**e for q,e in fs(d).items())
            assert jac_mob(D,X(1),n)==mob(n,lambda d:jac(D,X(d))), (D,t)
            assert lam_mob(n,fs)==mob(n,lambda d:liouville(fs(d))), (D,t)
            if len(factor(D))==1:
                assert hprime8(D)==hforms(D)%8
                assert hprime4(D)==hforms(D)%4
                e=prime_field_formula(D,t,h,R,N,fs)
                assert e==direct_prime_field(D,t,ms), (D,t,e)
                E += e
                S += prime_unweighted(t,D,h,N,fs)
            else:
                assert hcomp8(D)==hforms(D)%8, (D,hcomp8(D),hforms(D))
                W += comp_weighted(t,D,h,R,fs)
            cases+=1
        assert E%8==E_direct%8
        assert S%8==S_direct%8
        assert W%8==Wdirect%8
        if t>1:
            assert Htot==deuring(t), (t,Htot,deuring(t))
            assert E%8==(t*deuring(t)-W-S)%8
        print(f't={t}: {len(fields(t))} cumulative fields, {len(ms)} exact orders; '
              f'prime excess {E%8}, prime genus sum {S%8}, composite weighted {W%8}')
    return cases


def field_strip_direct(B, i, mixed, eps, delta, w):
    """One composite field, w=H_D R_D J_D(1) mod 8 even."""
    z=0
    for b in range(B,B+7,2):
        if b<i:
            continue
        u=b-i
        if not mixed:
            z += 2*pow(3,b,8)*w*aeps(eps,u)
            z += pow(3,b,8)*5*w*aeps(eps,u)*(delta-1)
        else:
            z += pow(3,b,8)*5*w*aeps(eps,u)
    return z%8


def field_strip_boundary(B,i,mixed,eps,delta,w):
    S={B,B+2,B+4,B+6}
    L={B,B+1,B+4,B+5}
    if not mixed:
        return 4*(i in S)*(delta==1)*((w//2)%2)
    return (5*pow(3,B,8)*w*(i in S)+4*(i in L)*(eps==-1)*((w//2)%2))%8


def synthetic_tests():
    # All local valuation residues, both q classes and character signs.
    count=0
    for e, qmod, j in product(range(64),[1,7],[-1,1]):
        chi=(1 if qmod==1 else -1)*j
        g=sum(pow(qmod,i,8) for i in range(e))
        weighted=(1+(qmod-chi)*g)%8
        special=(qmod==1 and chi==-1)
        assert weighted==(j**e*(1+4*special*triangle(e)))%8
        assert (1+2*e)%8==((-1)**e+4*triangle(e))%8
        count+=1
    # Product-level checks, including pair and higher-support interactions.
    opts=list(product(range(4),[1,7],[-1,1]))
    pc=0
    for vals in product(opts, repeat=3):
        weighted=1; unweighted=1; J=1; lam=1; P=0; T=0
        for e,qmod,j in vals:
            chi=(1 if qmod==1 else -1)*j
            weighted*=1+(qmod-chi)*sum(pow(qmod,i,8) for i in range(e))
            unweighted*=1+2*e
            J*=j**e; lam*=(-1)**e
            P+=(qmod==1 and chi==-1)*triangle(e)
            T+=triangle(e)
        assert weighted%8==(J+4*P)%8
        assert unweighted%8==(lam+4*T)%8
        pc+=1
    wc=0
    for B,i,mixed,eps,delta,w in product(range(2,34),range(0,43),[False,True],[-1,1],[-1,1],[0,2,4,6]):
        assert field_strip_direct(B,i,mixed,eps,delta,w)==field_strip_boundary(B,i,mixed,eps,delta,w), (B,i,mixed,eps,delta,w)
        wc+=1
    # Arbitrary signs at four corners, no number-theoretic independence needed.
    for l,a,b,c in product([-1,1],repeat=4):
        assert l*(a*b*c-a-b+1)==l*((a-1)*(b-1)+a*b*(c-1))
    print(f'{count} local valuations, {pc} triple products, {wc} boundary cases, 16 sign corners PASS')


def rank_layer_tests():
    # Synthetic local factors satisfy r | q-chi but need not arise from one
    # actual number field. Direct enumeration of conductors is independent of
    # Mobius extraction and of the compressed sign/triangular formula.
    rng=random.Random(651749)
    for _ in range(4096):
        n=rng.choice([1,3,5,9,15,45])
        ds=divisors(n)
        a=rng.randrange(8)
        H=rng.randrange(1,16,2)
        h=rng.choice([1,3,5,9])
        t=h*n
        N=a+1
        R=geom(7,a)
        vals=[]
        for k in range(4):
            r=rng.choice(ds); e=rng.randrange(1,5)
            qmod=rng.choice([1,7]); j=rng.choice([-1,1])
            chi=(1 if qmod==1 else -1)*j
            q=qmod+8*(100*k+1)
            while (q-chi)%r:
                q+=8
            vals.append((r,e,q,j,chi))
        S=0; W=0
        for es in product(*(range(e+1) for r,e,q,j,chi in vals)):
            if lcm(*(r if i else 1 for i,(r,e,q,j,chi) in zip(es,vals)))!=n:
                continue
            S+=N*2**sum(i>0 for i in es)
            W+=H*R*prod(q**(i-1)*(q-chi) if i else 1 for i,(r,e,q,j,chi) in zip(es,vals))
        # t is a unit modulo 8; h is the maximal-order ideal-class order.
        S2=N*mob(n,lambda d:prod(1+2*e for r,e,q,j,chi in vals if d%r==0))
        W2=H*R*mob(n,lambda d:prod(1+(q-chi)*geom(q,e-1) for r,e,q,j,chi in vals if d%r==0))
        assert (S,W)==(S2,W2)
        J=mob(n,lambda d:prod(j**e for r,e,q,j,chi in vals if d%r==0))
        L=mob(n,lambda d:prod((-1)**e for r,e,q,j,chi in vals if d%r==0))
        T=sum(triangle(e) for r,e,q,j,chi in vals if r==n)
        C=sum(triangle(e) for r,e,q,j,chi in vals if r==n and not(q%8==1 and chi==-1))
        assert S%8==(N*(L+4*T))%8
        assert (t*W-S)%8==(t*H*(R%2)*J-N*L+4*(R%2)*C)%8
    print('4096 direct synthetic rank-lcm conductor enumerations PASS')


def class_tests(limit):
    c=0
    for p in range(7,limit,8):
        if len(factor(p))!=1 or next(iter(factor(p).values()))!=1:
            continue
        H=hforms(p)
        assert H%8==hprime8(p) and H%4==hprime4(p), (p,H)
        c+=1
    print(f'{c} prime fundamental reduced-form checks below {limit} PASS')


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--prime-limit',type=int,default=20000)
    ap.add_argument('--orders',type=int,nargs='+',default=[1,3,5,9,15])
    args=ap.parse_args()
    synthetic_tests()
    rank_layer_tests()
    class_tests(args.prime_limit)
    cases=direct_test(args.orders)
    print(f'{cases} field-level checks PASS; finite regression only.')


if __name__=='__main__':
    main()
