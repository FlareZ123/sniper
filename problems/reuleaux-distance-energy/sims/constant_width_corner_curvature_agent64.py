#!/usr/bin/env python3
"""Exact rational continuum certificate for a diameter-one corner obstruction.

Inputs are T=tan(theta/2), t=tan(psi/2), d=|y-v|. See the accompanying
manuscript for the geometric domain and endpoint integral identities.
All interval endpoints and comparisons are exact fractions. No sample grid,
numerical tolerance, or third-party dependency is used.
"""
from fractions import Fraction as Q
from collections import Counter


def angles(T,t):
    b=(T*T-1)/(T*T+1)
    s=2*T/(T*T+1)
    p=(1-t*t)/(1+t*t)
    q=2*t/(1+t*t)
    return b,s,p,q


def lower_bound(box, lam, mu):
    (T0,T1),(t0,t1),(d0,d1)=box
    b0,s0,p0,q0=angles(T0,t0)
    b1,s1,p1,q1=angles(T1,t1)
    # psi <= theta/2, d <= 2 sin(psi).
    if 2*t0 > T1*(1-t0*t0) or d0 > 2*q1:
        return None
    # d >= min(1,2 cos(theta-pi/6-psi)); sqrt(3) in (1.732,1.733).
    # The lower bound of the exact cosine is attained at T1,t0.
    L=(s1-Q(1733,1000)*b1)*p0+(b1+Q(1732,1000)*s1)*q0
    if d1 < min(Q(1),L):
        return None
    d0=max(d0,min(Q(1),L))
    d1=min(d1,2*q1)
    if d0>d1:
        return None
    # theta-psi in [theta(T0)-psi(t1), theta(T1)-psi(t0)] subset (0,pi).
    # Cos decreases there, and sin is concave.
    p2lo=-b1*p0+s1*q0
    p2hi=-b0*p1+s0*q1
    a2left=s0*p1+b0*q1
    a2right=s1*p0+b1*q0
    a2lo=max(q0,min(a2left,a2right))
    a2hi=Q(1) if p2lo<=0<=p2hi else max(a2left,a2right)
    # Combined residual: sum w_i(5*p_i^2-1+d*a_i+lam*d*p_i+mu*d^2)
    # minus mu*d^4/2, where w_i=(a_i-d/2)^2.
    # mu <= 0 makes the coefficient concave in d, so its lower bound uses
    # only d0,d1; for each d, minimize the quadratic in p exactly.
    result=-mu*d0**4/2
    for a,P in (((q0,q1),(p1,p0)),((a2lo,a2hi),(p2lo,p2hi))):
        alo,ahi=a; plo,phi=P
        # Both ai-d/2 >= 0 in the geometric domain.
        wlo=max(Q(0),alo-d1/2)**2
        whi=max(Q(0),ahi-d0/2)**2
        vals=[]
        for d in (d0,d1):
            pstar=max(plo,min(phi,-lam*d/10))
            vals.append(5*pstar*pstar-1+d*alo+lam*d*pstar+mu*d*d)
        term=min(vals)
        result+=(wlo if term>=0 else whi)*term
    return result


def verify(initial, lam, mu):
    assert mu<=0
    assert initial[0][0]>1 and 0<=initial[1][0]<initial[1][1]<1
    # tan(psi) <= T and monotonicity on [0,pi/2) imply t <= 3/4.
    assert 2*initial[1][1] > initial[0][1]*(1-initial[1][1]**2)
    todo=[(initial,0)]
    accepted=Counter(); excluded=Counter(); minimum=None
    while todo:
        box,depth=todo.pop()
        v=lower_bound(box,lam,mu)
        if v is None:
            excluded[depth]+=1
            continue
        if v>0:
            accepted[depth]+=1
            minimum=v if minimum is None else min(minimum,v)
            continue
        assert depth<60, (box,v)
        # Split widest normalized coordinate. The two closed children cover
        # their parent exactly. Every terminal box must be excluded or positive.
        widths=[(hi-lo)/(b-a) for (lo,hi),(a,b) in zip(box,initial)]
        j=max(range(3),key=lambda j:widths[j])
        lo,hi=box[j]; mid=(lo+hi)/2
        for seg in ((lo,mid),(mid,hi)):
            child=list(box);child[j]=seg;todo.append((tuple(child),depth+1))
    assert minimum is not None and minimum>0
    assert sum(Q(n,2**dep) for dep,n in (accepted+excluded).items())==1
    print('PASS',initial[0], 'lambda',lam,'mu',mu)
    print(sum(accepted.values()),'positive leaves;',sum(excluded.values()),'excluded leaves; maximum depth',max(accepted.keys()|excluded.keys()))
    print('minimum rational lower bound',minimum, 'approx',float(minimum))
    print('positive depth counts',sorted(accepted.items()))
    print('excluded depth counts',sorted(excluded.items()))


if __name__=='__main__':
    assert Q(1732,1000)**2<3<Q(1733,1000)**2
    assert angles(Q(57,20),Q(0))[0]>Q(78008071,100000000)
    common=((Q(0),Q(3,4)),(Q(0),Q(1)))
    verify(((Q(1732,1000),Q(2)),)+common,Q(-2),Q(-1,6))
    verify(((Q(2),Q(57,20)),)+common,Q(-7,5),Q(-1,20))
