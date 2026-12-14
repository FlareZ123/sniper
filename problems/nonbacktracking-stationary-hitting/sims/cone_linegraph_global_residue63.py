#!/usr/bin/env python3
"""Exact scalar certificate for the global line-graph residue obstructions.

Standard library only. The graph-theoretic residue lemmas are proved in
linegraph_global_residue_rigidity.md; this checks their finite scalar uses.
"""
from fractions import Fraction as F
from math import isqrt
import json


def valuation(value,prime):
    value=F(value)
    if not value:
        return float("inf")
    numerator,denominator=abs(value.numerator),value.denominator
    result=0
    while numerator%prime==0:
        numerator//=prime; result+=1
    while denominator%prime==0:
        denominator//=prime; result-=1
    return result


def scalars(N,r,p):
    assert N*r%2==0
    X=N*r//2; f=2*r-2; u=X-1-f; a=p-1; b=2
    assert X*a%b==0 and 3*p%u==0
    Y=X*a//b; v0=3*p//u; d=u+p; e=v0+3; s=X+Y
    assert min(u,v0)>0 and min(d,e)>=4 and d!=e
    t,w,wo,h=F(1,s),F(1,d),F(1,e),F(X,s)
    eta=1/(h*d+(1-h)*e)
    Gi,Go=1/(1-t-w),1/(1-t-wo)
    ci,co,c=1/(1-2*w),1/(1-2*wo),1/(1-w-wo)
    A0=(1-2*t)*t/(1+eta)
    U=A0+(w-t)**2
    D=(1-t-w)*(w+t-2*t*eta/(1+eta))
    Q=(1-t-w)*(h+(1-h)*w/(1-t))
    W=A0+(wo-t)**2
    Lam=Gi+(u+1)*ci+a*c
    return dict(X=X,Y=Y,f=f,u=u,a=a,b=b,v0=v0,d=d,e=e,
                Gi=Gi,Go=Go,ci=ci,co=co,c=c,U=U,D=D,Q=Q,W=W,
                Lambda=Lam,x=Lam/ci)


CASES=[(7,4,1169,641,"triangle_opposite"),
       (8,4,1272,2953,"triangle_opposite"),
       (9,8,147,29,"dense"),
       (10,6,266,29,"triangle_opposite"),
       (12,5,3129,29,"clique_constant"),
       (12,6,100,139,"triangle_equal"),
       (12,6,2225,331,"triangle_equal")]
report=[]
for N,r,p,ell,kind in CASES:
    assert ell>=2 and all(ell%d for d in range(2,isqrt(ell)+1))
    V=scalars(N,r,p)
    val=lambda value:valuation(value,ell)
    z0=val(V["Go"])
    r0=min(val(V["b"]*V["c"]+V["v0"]*V["co"]),val(V["co"]))
    gamma,alpha=val(V["c"]),val(V["ci"])
    m0=min(val(V[name]) for name in ("D","U","Q"))
    e_star=2*gamma-z0
    assert val(V["x"])>=0
    xbar=V["x"].numerator*pow(V["x"].denominator,-1,ell)%ell
    if kind=="triangle_opposite":
        assert ell>r and xbar==2
    elif kind=="clique_constant":
        assert ell>r and xbar==(2-r)%ell and N!=2*r and N<3*r+1
    elif kind=="triangle_equal":
        assert r>=4 and ell>2*r-4 and xbar==0
    elif kind=="dense":
        assert r>=4 and N<2*r and ell%2==1
    else:
        raise AssertionError(kind)
    lower=-2*z0+min(r0,2*gamma+m0)
    assert z0<r0 and e_star>alpha and lower>val(V["W"])
    assert (z0,r0,gamma,alpha,m0,e_star,lower,val(V["W"]))==(-1,0,0,0,0,1,2,0)
    report.append(dict(N=N,r=r,p=p,prime=ell,kind=kind,x_residue=xbar,
                       z_pole=z0,r0=r0,gamma=gamma,alpha=alpha,m0=m0,
                       lambda_valuation=val(V["Lambda"]),e_star=e_star,
                       opposite_lower=lower,W_valuation=val(V["W"]),
                       exact_scalars={name:str(V[name]) for name in
                         ("Go","c","ci","co","Gi","U","D","Q","W","Lambda","x")}))
print(json.dumps({"profiles":report,"excluded":len(report)},indent=2))
print("PASS: seven exact global residue gates; all listed profiles excluded")
