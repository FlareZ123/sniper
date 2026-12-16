#!/usr/bin/env python3
"""Exact rational certificates for the corrected uniform binomial-tail bound."""
from fractions import Fraction as Q
from math import comb, factorial
from pathlib import Path
import json, hashlib
if not __debug__:
    raise RuntimeError("Run without -O: verification uses assertions.")
def rational(x):return {"numerator":str(x.numerator),"denominator":str(x.denominator)}
def main():
    x=Q(1369,2500)
    exponential=sum((x**j/factorial(j) for j in range(9)),Q())+x**9/(factorial(9)*(1-x/10))
    assert exponential<Q(173,100)
    sqrt_gap=Q(887,1000)**2-Q(11,14)
    assert sqrt_gap>0
    b=Q(37,50)
    integral_upper=Q(173,100)*(Q(887,1000)+b-b**3/3+b**5/10)
    assert integral_upper==Q(2455705913683,937500000000)<Q(21,8)
    A=Q(37,25)
    moments=[Q(21,8),(A*Q(21,8)+1)/2]
    for r in range(1,4):moments.append((A*moments[-1]+r*moments[-2])/2)
    assert moments==[Q(21,8),Q(977,400),Q(62399,20000),Q(4751263,1000000),Q(409792981,50000000)]
    assert moments[4]<Q(41,5)
    assert Q(63,2)>2*A
    assert Q(63**2,8)>99
    final_constant=Q(1,50)+Q(21,8)+Q(977,400)+Q(2,3*63)*Q(41,5)
    assert final_constant==Q(15647,3024)<6
    cases=0
    for n in range(1,31):
        for k in range(n):
            literal=Q(sum(comb(n,j) for j in range(k+1,n+1)),comb(n,k))
            integral=(n-k)*sum((Q((-1)**i*comb(k,i)*comb(n-k-1,j),i+j+1) for i in range(k+1) for j in range(n-k)),Q())
            assert literal==integral,(n,k,literal,integral)
            cases+=1
    result={
       "status":"PASS",
       "scope":"Exact rational constants and finite integral-identity audit; all-parameter proof is analytic",
       "arithmetic":"Arbitrary-precision integers and fractions.Fraction; no floating-point signs",
       "exponential_upper":rational(exponential),
       "square_root_squared_gap":rational(sqrt_gap),
       "J0_upper":rational(integral_upper),
       "J0_J1_J2_J3_J4_bounds":[rational(t) for t in moments],
       "final_error_coefficient":rational(final_constant),
       "gap_below_6":rational(6-final_constant),
       "strict_tail_integral_identity_cases":cases,
       "source_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    }
    Path(__file__).with_name("checker-report.json").write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(result,indent=2))
if __name__=="__main__":main()
