#!/usr/bin/env python3
"""Exact certificates for MO 511756's failed uniform lower bound.

Uses integer arithmetic and fractions.Fraction only.
The infinite-family disproof is analytic; this script checks its numerical
constants, the source parameter formulas, and explicit finite witnesses.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from math import comb, factorial
from pathlib import Path


if not __debug__:
    raise RuntimeError("Run without -O: assertions are part of this exact verifier.")


def frac(q):
    q = Q(q)
    return {"numerator":str(q.numerator),"denominator":str(q.denominator)}


def positive_exp_upper(x, degree=8):
    """For x>=0 with x<degree+2, upper bound exp(x) by positive series."""
    x=Q(x)
    assert 0<=x<degree+2
    return (sum((x**j/factorial(j) for j in range(degree+1)),Q(0))+
            x**(degree+1)/factorial(degree+1)/(1-x/(degree+2)))


def odd_taylor_integral(a,mu,B,degree):
    """Integral on[0,B] of the odd Taylor polynomial in (a*x-x*x)/mu."""
    a,mu,B=map(Q,(a,mu,B))
    assert degree>=1 and degree%2==1 and mu>0 and B>0
    return sum((Q((-1)**i*comb(j,i),factorial(j)) *
                a**(j-i)*B**(j+i+1)/(mu**j*(j+i+1))
                for j in range(degree+1) for i in range(j+1)),Q(0))


def literal_tail_numerator(n,k):
    assert 0<=k<n
    return sum(comb(n,j) for j in range(k+1,n+1))


def symmetric_tail_numerator(n,k):
    assert 0<=k<n and 2*k<n
    center=n//2
    stop=center+1 if n%2 else center
    num=(1<<(n-1)) if n%2 else ((1<<n)+comb(n,center))//2
    if k+1<stop:
        term=comb(n,k+1)
        for j in range(k+1,stop):
            num+=term
            if j+1<stop:
                term=term*(n-j)//(j+1)
                assert term==comb(n,j+1)
    return num


def finite_witness(m,c,d0,h,lower_I,upper_R_over_m,C,require_stress=False):
    assert m>=1 and h>=1
    assert 2*m<=c and 25*c<=62*m
    assert m*m<=d0 and 5*d0<=9*m*m
    n=2*d0+2*h-c+2-m
    k=d0+h-c+1
    assert 0<=k<n
    lam,mu=Q(c,m),Q(d0,m*m)
    if require_stress:
        assert m>=63
        assert Q(54,25)<=lam<=Q(12,5)
        assert Q(32,25)<=mu<=Q(36,25)
    numerator=symmetric_tail_numerator(n,k)
    denominator=comb(n,k)
    if n<=3000:
        assert numerator==literal_tail_numerator(n,k)
    q=Q(upper_R_over_m)
    comparison=m*denominator*q.numerator-numerator*q.denominator
    assert comparison>0
    margin=Q(lower_I)-q-Q(C,m)
    assert margin>0
    return {
        "m":m,"c":c,"d0":d0,"h":h,"n":n,"k":k,
        "lambda":frac(lam),"mu":frac(mu),"proposed_C":frac(C),
        "lower_I":frac(lower_I),"upper_R_over_m":frac(q),
        "strict_failure_margin_beyond_C_over_m":frac(margin),
        "stress_window":require_stress,
        "tail_numerator_hex":hex(numerator),
        "binomial_denominator_hex":hex(denominator),
        "upper_bound_integer_comparison_hex":hex(comparison),
        "numerator_bits":numerator.bit_length(),
        "denominator_bits":denominator.bit_length(),
    }


def run():
    # Entire closed stress interval, not a sampled parameter check.
    exp_stress=positive_exp_upper(Q(49,128))
    assert exp_stress<Q(1467,1000)
    assert Q(1011,1000)**2>Q(143,140)
    t,v=Q(7,10),Q(13,10)
    stress_upper=Q(1467,1000)*(Q(1011,1000)+t-t**3/(3*v)+t**5/(10*v*v))
    assert stress_upper==Q(4048573299,1690000000)<Q(12,5)
    numerator_upper=Q(16,25)*Q(12,5)-Q(224,125)
    assert numerator_upper==-Q(32,125)
    denominator_upper=4*Q(13,10)**2
    derivative_upper=numerator_upper/denominator_upper
    assert derivative_upper==-Q(32,845)
    stress_gap=-derivative_upper*(Q(13,10)-Q(32,25))
    assert stress_gap==Q(16,21125)>0

    # Broad-box integral separation.
    lower_broad=odd_taylor_integral(Q(37,25),1,3,15)
    assert lower_broad==Q(
        465930059947484611515500398693249611147,
        178518095767974853515625000000000000000)
    assert lower_broad>Q(13,5)
    exp_broad=positive_exp_upper(Q(1369,5000))
    assert exp_broad<Q(263,200)
    assert Q(627,500)**2>Q(11,7)
    t=Q(37,50)
    broad_shifted_upper=Q(263,200)*(Q(627,500)+t-t**3/6+t**5/40)
    assert broad_shifted_upper==Q(19054450432073,7500000000000)<Q(51,20)
    assert Q(51,20)<Q(13,5)

    # A finite certificate in the stated m>=63 stress window.
    lower_stress=odd_taylor_integral(Q(7,5),Q(32,25),Q(9,2),35)
    assert lower_stress>Q(47591,20000)
    witnesses=[
        finite_witness(25,62,625,625,Q(13,5),Q(253,100),Q(9,10)),
        finite_witness(75,186,5625,5625,Q(13,5),Q(127,50),Q(9,10)),
        finite_witness(100,240,12800,1200,Q(47591,20000),Q(296459,125000),
                       Q(39,50),require_stress=True),
    ]

    # Symbolic family formulas reconstructed at representative integer scales.
    for t in (7,10,100,1000):
        m,c,d0,h=10*t,24*t,128*t*t,2*t*t
        assert Q(c,m)==Q(12,5)
        assert Q(d0,m*m)==Q(32,25)
        assert Q(h,m*m)==Q(1,50)
        n,k=2*d0+2*h-c+2-m,d0+h-c+1
        assert n==260*t*t-34*t+2
        assert k==130*t*t-24*t+1
        assert 0<=k<n and n-2*k==14*t

    return {
        "status":"PASS",
        "scope":"Exact finite witnesses and rational constants; analytic local-limit proof in manuscript",
        "arithmetic":"Arbitrary-precision integers and fractions.Fraction; no floating-point signs",
        "source_url":"https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling",
        "source_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "stress_exp_upper":frac(exp_stress),
        "stress_integral_upper":frac(stress_upper),
        "stress_derivative_upper":frac(derivative_upper),
        "stress_positive_limit_gap":frac(stress_gap),
        "broad_integral_Taylor_lower":frac(lower_broad),
        "broad_shifted_exp_upper":frac(exp_broad),
        "broad_shifted_integral_upper":frac(broad_shifted_upper),
        "stress_integral_Taylor_lower":frac(lower_stress),
        "witnesses":witnesses,
    }


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    result=run()
    if args.output:
        args.output.write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    summary={k:v for k,v in result.items() if k!="witnesses"}
    summary["witnesses"]=[
        {k:v for k,v in row.items() if not k.endswith("_hex")}
        for row in result["witnesses"]
    ]
    print(json.dumps(summary,indent=2,sort_keys=True))


if __name__=="__main__":
    main()
