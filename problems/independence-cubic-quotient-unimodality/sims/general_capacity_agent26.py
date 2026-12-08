#!/usr/bin/env python3
"""Exact finite diagnostics for the multipartite correction construction.

The asymptotic renewal lower bound in the manuscript is analytic; these
checks exercise the rational macro inequalities, explicit bounded-error
certificate, integer edge capacities, and final polynomial identity.
Only Python standard-library exact arithmetic is used.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import ceil, prod


def trim(p):
    p = list(p)
    while len(p) > 1 and not p[-1]:
        p.pop()
    return p or [0]


def at(p, i):
    return p[i] if 0 <= i < len(p) else 0


def add(a, b):
    return trim([at(a, i) + at(b, i) for i in range(max(len(a), len(b)))])


def scale(a, k):
    return trim([k * x for x in a])


def sub(a, b):
    return add(a, scale(b, -1))


def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    # Sparse polynomials are common in the exact period certificate.
    aa = [(i, x) for i, x in enumerate(a) if x]
    bb = [(i, x) for i, x in enumerate(b) if x]
    for i, x in aa:
        for j, y in bb:
            out[i + j] += x * y
    return trim(out)


def pmul(polys):
    out = [1]
    for p in polys:
        out = mul(out, p)
    return out


def div_z(a):
    """Exact division by z=1-y; prefix sums."""
    a = trim(a)
    assert sum(a) == 0
    out = []
    s = 0
    for x in a[:-1]:
        s += x
        out.append(s)
    return trim(out)


def div_exact(a, b):
    """Exact polynomial long division, rational arithmetic."""
    a = [Q(x) for x in trim(a)]
    b = [Q(x) for x in trim(b)]
    if len(a) < len(b):
        assert not any(a)
        return [Q(0)]
    out = [Q(0)] * (len(a) - len(b) + 1)
    for i in range(len(out) - 1, -1, -1):
        out[i] = a[i + len(b) - 1] / b[-1]
        if out[i]:
            for j, x in enumerate(b):
                a[i + j] -= out[i] * x
    assert not any(a)
    return trim(out)


def tail(x):
    return div_z(sub([sum(x)], x))


def active_polynomial(X):
    return pmul(add([1], mul([1, -1], x)) for x in X)


def defect(X):
    s = sum(map(sum, X))
    return div_z(div_z(sub(active_polynomial(X), [1 + s, -s])))


def reciprocal_prefix(x, alpha, J, rho=Q(1)):
    den = add([1], scale(mul([1, -1], x), alpha))
    assert den[0] > 0 and all(v <= 0 for v in den[1:])
    R = []
    for j in range(J + 1):
        R.append(((rho if j == 0 else 0) - sum(
            den[i] * R[j-i] for i in range(1, min(j+1, len(den)))
        )) / den[0])
    assert all(v > 0 for v in R)
    assert sum(R) < rho
    return R


def root_profile(r, m, L):
    """Exact positive coefficients of ( (1+S0*z)^(1/r)-1 )/z."""
    S0 = m**r-1
    lam = Q(S0, S0+1)
    coeff = [Q(m-1)]
    term = Q(m)
    for j in range(1, L+1):
        term *= (Q(1, r) - j + 1) * (-lam) / j
        coeff.append(coeff[-1] + term)
    assert all(x > 0 for x in coeff)
    assert all(a > b for a, b in zip(coeff, coeff[1:]))
    return coeff


def macro(X, R):
    D = defect(X)
    T = tail(R)
    K = mul(X[0], R)
    E = sub(T, D)
    J = len(R) - 1
    assert len(D) - 1 < J
    assert all(0 < at(E, q) < at(K, q) for q in range(J))
    assert at(E, J) == 0 < at(K, J)
    assert all(x == 0 for x in E[J:])
    return D, T, E, K


def correction_for(X, alpha, J):
    """Scale a reciprocal prefix enough for strict finite slack.

    This is only a finite diagnostic: no claim this chosen rho is small.
    The manuscript proves arbitrary fixed rho works for large L.
    """
    D = defect(X)
    R = reciprocal_prefix(X[0], alpha, J)
    T, K = tail(R), mul(X[0], R)
    rho = Q(1)
    for q in range(J):
        assert 0 < at(T, q) < at(K, q)
        if at(D, q) >= 0:
            rho = max(rho, 2 * at(D, q) / at(T, q))
        else:
            rho = max(rho, -2 * at(D, q) / (at(K, q)-at(T, q)))
    R = scale(R, rho)
    macro(X, R)
    return R, rho


def residue_counts(c, p):
    n = Q(c)*p
    assert n.denominator == 1 and n >= 0
    a, b = divmod(int(n), p)
    return [a+int(u < b) for u in range(p)]


def micro(x, p, t):
    assert t % p == 0
    out = []
    for c in x:
        out.extend(residue_counts(c, p) * (t//p))
    assert sum(out) == t*sum(x)
    return out


def error_bound(histograms, periods, subset, P):
    """Explicit uniform bound for z^(d-2) times the product error."""
    d = len(subset)
    den_parts = [[1]*periods[i] for i in subset]
    den = pmul(den_parts)
    q = div_exact([1]+[0]*(P-1)+[-1], mul([1,-1], den))
    bound = Q(0)
    for indices in product(*(range(len(histograms[i])) for i in subset)):
        cs = [histograms[i][j] for i, j in zip(subset, indices)]
        num = pmul(residue_counts(c, periods[i]) for i,c in zip(subset,cs))
        diff = sub(num, scale(den, prod(cs)))
        B = mul(div_z(diff), q)
        bound += 2**d * sum(abs(x) for x in B)
    return bound


def explicit_bounds(X, R, periods):
    H = X+[R]
    P = prod(periods)
    r = len(X)
    CD = sum(error_bound(H,periods,S,P) for d in range(1,r+1)
             for S in combinations(range(r),d))
    CT = error_bound(H,periods,(r,),P)
    CK = error_bound(H,periods,(0,r),P)
    return CD,CT,CK


def ideal(h,t,ell):
    q,a=divmod(ell,t)
    return (a+1)*at(h,q)+(t-1-a)*at(h,q-1)


def test_integer(X,R,periods,t,macro_data,bounds,check_literal=False):
    D,T,E,K=macro_data
    CD,CT,CK=bounds
    r=len(X)
    SA=sum(map(sum,X));SR=sum(R);S=SA+SR
    A=[micro(x,p,t) for x,p in zip(X,periods)]
    V=micro(R,periods[-1],t)
    DA,TA,KA=defect(A),tail(V),mul(A[0],V)
    EA=sub(TA,DA)
    last=max(len(DA),len(TA),len(KA),(len(R)+len(X[0])+1)*t)
    errs=[Q(0),Q(0),Q(0)]
    for ell in range(last):
        extra=max(0,t-1-ell)
        errors=[abs(at(DA,ell)-ideal(D,t,ell)+SA*extra),
                abs(at(TA,ell)-ideal(T,t,ell)-SR*extra),
                abs(at(KA,ell)-ideal(K,t,ell))]
        errs=[max(a,b) for a,b in zip(errs,errors)]
        assert all(a<=b for a,b in zip(errors,bounds))
        assert at(EA,ell)>=0
        if ell>=t:
            assert at(EA,ell)<=at(KA,ell)
    f=X[0][0]
    assert Q(f).denominator==1 and f>=1
    f=int(f)
    assert all(v==f for v in A[0][:t])
    need=max(0,max(at(EA,i)-at(KA,i) for i in range(t)))
    Z=ceil(Q(need,f))
    assert Z<=ceil((t*S+CD+CT+CK)/f)
    V[0]+=Z
    cap=mul(A[0],V)
    assert all(0<=a<=at(cap,i) for i,a in enumerate(EA))
    s=sum(map(sum,A))+sum(V)
    FB=add(active_polynomial(A),add(mul([1,-1],V),mul([1,-2,1],EA)))
    assert FB==[1+s,-s]
    W=sum(i*n for h in A+[V] for i,n in enumerate(h))
    num_edges=sum(sum(A[i])*sum(A[j]) for i in range(r) for j in range(i)) + sum(EA)
    assert W==num_edges
    if check_literal:
        # Construct literal correction edges by independent buckets; all
        # active cross edges are present by definition.  This checks the
        # pair-selection bridge for a small finite example.
        left=[w for w,n in enumerate(A[0]) for _ in range(n)]
        right=[w for w,n in enumerate(V) for _ in range(n)]
        quota=list(EA)
        chosen=[]
        for i,u in enumerate(left):
            for j,v in enumerate(right):
                q=u+v
                if q<len(quota) and quota[q]>0:
                    quota[q]-=1
                    chosen.append((i,j))
        assert not any(quota) and len(chosen)==len(set(chosen))==sum(EA)
    print(f"t={t} s={s} W={W} edges={num_edges} reservoir={Z} "
          f"error_max={tuple(str(e) for e in errs)} PASS")
    return s,W


def main():
    for r,m,L in [(3,2,4),(3,3,6),(4,2,5),(5,2,3)]:
        x=root_profile(r,m,L)
        D=defect([x]*r)
        delta=m**r-1-r*sum(x)
        assert all(at(D,q)==delta for q in range(L+1))
        R,rho=correction_for([x]*r,Q(3,4),r*(L+1))
        D,T,E,K=macro([x]*r,R)
        print(f"fractional r={r} m={m} L={L} J={len(R)-1} strict={len(R)-1} PASS")
    # Genuine fractional, coprime-period template.  The first histogram has
    # integral constant, as required for the low-block reservoir.
    X=[[Q(2)],[Q(3,2)],[Q(4,3)]]
    R=[Q(51,5),Q(52,5),Q(26,5),Q(16,5)]
    ps=[1,2,3,5]
    md=macro(X,R);cb=explicit_bounds(X,R,ps)
    print('template 1 explicit error bounds',tuple(str(x) for x in cb))
    for t in (30,60,90,120):
        test_integer(X,R,ps,t,md,cb,check_literal=(t==30))
    # Nontrivial macro weight support, with different periods on all parts.
    X=[[Q(3),Q(1,2)],[Q(4,3),Q(2,3)],[Q(6,5),Q(3,5)]]
    R0,rho=correction_for(X,Q(2,3),6)
    # Scale further to give rounding margin; choose a denominator disjoint
    # from 2,3,5.  Increase the scale if needed, checking strict inequalities.
    for factor in (2,4,8,16,32,64,128):
        R=[Q(ceil(factor*7*c),7) for c in R0]
        try:
            md=macro(X,R)
            break
        except AssertionError:
            pass
    else:
        raise AssertionError('no rounded diagnostic macro template')
    ps=[2,3,5,7]
    cb=explicit_bounds(X,R,ps)
    print('template 2 explicit error bounds',tuple(str(x) for x in cb))
    for t in (210,420,630):
        test_integer(X,R,ps,t,md,cb)
    print('ALL EXACT DIAGNOSTICS PASS (not an asymptotic numerical test)')

if __name__=='__main__':
    main()
