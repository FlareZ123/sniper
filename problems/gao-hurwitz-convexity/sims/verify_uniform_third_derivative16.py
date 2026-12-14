#!/usr/bin/env python3
"""Exact arithmetic supplement; not an end-to-end analytic formalization."""
from fractions import Fraction as Q
from math import factorial
import json
from pathlib import Path

def mul(p,q):
    return [sum(p[i]*q[k-i] for i in range(len(p)) if 0<=k-i<len(q))
            for k in range(len(p)+len(q)-1)]
def power(p,n):
    out=[Q(1)]
    for _ in range(n):out=mul(out,p)
    return out

def verify():
    assert Q(1,16)-Q(1,30)==Q(7,240)<Q(1,30)
    assert sum((Q(1,factorial(k)) for k in range(5)),Q(0))==Q(65,24)
    assert Q(65,24)>Q(8,3)
    assert 12*Q(24,65)**2<Q(41,25)
    assert 9*Q(3,8)**7<Q(1,100)
    # P(s)=(s)_4 and its derivatives, coefficient order increasing.
    P=[0,6,11,6,1]
    derivatives=[P]
    for _ in range(3):
        p=derivatives[-1]
        derivatives.append([(i+1)*p[i+1] for i in range(len(p)-1)])
    numerator=[Q(0)]*5
    for derivative,denom_power,weight in [(3,3,1),(2,2,3),(1,1,6),(0,0,6)]:
        term=mul(derivatives[derivative],power([3,1],denom_power))
        for k,c in enumerate(term):numerator[k]+=weight*c
    expected=[1674,3456,2532,792,90]
    assert numerator==expected
    left=[Q(267,8)*c-Q(expected[i]) for i,c in enumerate(power([3,1],4))]
    right=[Q(3,8)*c for c in mul(mul([1,-1],[3,1]),[915,742,151])]
    assert left==right
    assert Q(267,8)/720==Q(89,1920)
    baseline=6*(Q(1,16)+Q(1,81)+Q(1,256)+Q(1,375))-Q(1,120)-Q(89,1920)
    loss=(Q(41,25)+Q(1,100))/4
    assert baseline==Q(46853,108000)
    assert loss==Q(33,80)
    assert baseline-loss==Q(2303,108000)>Q(1,48)
    assert baseline-loss-Q(1,48)==Q(53,108000)
    # Quadratic discriminant in the sign analysis of f_s''.
    lhs=[9*x for x in power([1,2],2)]
    rhs=[0,24,24]
    assert [a-b for a,b in zip(lhs,rhs)]==[9,12,12]
    report={"status":"PASS","arithmetic":"exact integers and fractions",
            "remainder_third_bound":"89/1920","unshifted_third_lower":"46853/108000",
            "translated_loss_upper":"33/80","result_lower":"1/48",
            "strict_rational_margin":"53/108000",
            "scope":"Arithmetic supplement to the analytic all-q,0<s<1 theorem; no Lean claim."}
    target=Path(__file__).with_name('uniform_third_derivative_report16.json')
    target.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':verify()
