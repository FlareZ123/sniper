#!/usr/bin/env python3
"""Exact arithmetic supplement to the analytic curvature classification.
No numerical special functions, floating point, or root search.
"""
from fractions import Fraction as Q
from math import factorial
from pathlib import Path
import json

def exp_lower(x,N):return sum((x**k/factorial(k) for k in range(N+1)),Q(0))
def mul(p,q):
    return [sum(p[i]*q[k-i] for i in range(len(p)) if 0<=k-i<len(q))
            for k in range(len(p)+len(q)-1)]

def verify():
    assert Q(22,90)/24+Q(12,270)/24==Q(13,1080)
    alo=Q(9,4)-2-Q(1,120)-Q(13,1080)
    ahi=Q(263,108)-2-Q(1,120)+Q(13,1080)
    assert alo==Q(31,135)
    assert ahi==Q(79,180)
    assert alo-Q(3,16)==Q(91,2160)>0
    assert ahi-Q(4,9)==-Q(1,180)<0
    assert (Q(70,120)+Q(100,480)+Q(24,960))/24==Q(49,1440)
    assert -Q(1,60)-Q(49,1440)==-Q(73,1440)
    assert -Q(1,60)+Q(49,1440)==Q(5,288)
    assert 1+Q(1,8)+Q(1,18)==Q(85,72)
    assert 1+Q(1,8)+Q(1,27)+Q(1,18)==Q(263,216)
    blo=Q(85,36)-Q(73,1440)
    bhi=Q(263,108)+Q(5,288)
    assert blo==Q(1109,480)
    assert bhi==Q(2119,864)
    # Polynomial certificate for negativity of gamma_1 on q>=2.
    r=mul([-Q(4,3),1],[1,6]);r[0]+=Q(1,3)
    assert r==[-1,-7,6]
    # Positive-series logarithm lower bounds.
    assert 2*Q(1,3)==Q(2,3)
    assert 2*(Q(1,3)+Q(1,3)**3/3)==Q(56,81)>Q(69,100)
    assert 2*(Q(1,2)+Q(1,2)**3/3)==Q(13,12)
    assert 2*(Q(2,3)+Q(2,3)**3/3)==Q(124,81)>Q(3,2)
    assert Q(2,3)+Q(13,12)==Q(7,4)
    assert exp_lower(Q(7,10),3)>2
    assert exp_lower(Q(11,10),5)>3
    assert exp_lower(Q(13,8),5)>5
    assert Q(7,10)+Q(11,10)==Q(9,5)
    assert exp_lower(Q(1),4)==Q(65,24)>Q(8,3)
    assert Q(24,65)**5+Q(24,65)**6<Q(1,100)
    bderiv=-Q(69,100)**2/2+(2*Q(7,10)-Q(7,10)**2)/4+Q(1,100)
    assert bderiv==-Q(11,20000)<0
    upper_logs={2:Q(7,10),3:Q(11,10),4:Q(7,5),5:Q(13,8),6:Q(9,5)}
    lower_logs={2:Q(2,3),3:Q(13,12),4:Q(4,3),5:Q(3,2),6:Q(7,4),7:Q(7,4)}
    s6upper=sum((v*v/k for k,v in upper_logs.items()),Q(0))
    s7lower=sum((v*v/k for k,v in lower_logs.items()),Q(0))
    assert s6upper==Q(10591,4800)
    assert s7lower==Q(10609,4320)
    assert blo-s6upper==Q(499,4800)>0
    assert bhi-s7lower==-Q(7,2160)<0
    report={"status":"PASS","arithmetic":"exact integers and fractions",
            "alpha_bracket":[2,3],"beta_bracket":[7,8],
            "A_positive_0_to_2_lower":"91/2160",
            "A_3_upper":"-1/180","B_7_lower":"499/4800","B_8_upper":"-7/2160",
            "A_derivative_q_ge_2_upper":"-1/(18q^2)",
            "B_derivative_2_to_e2_upper":"-11/20000",
            "scope":"Arithmetic supplement; continuity, derivative signs, and full classification are analytic proofs."}
    target=Path(__file__).with_name('curvature_classification_report16.json')
    target.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':verify()
