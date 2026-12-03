#!/usr/bin/env python3
"""Exact finite obligations and diagnostics for the endpoint-spectrum companion."""
from fractions import Fraction as Q
from fibonacci_record_law_agent33 import F,R,per,weights,constants,log_interval


def finite_margins():
    constants()
    assert log_interval(Q(5,3))[0]>Q('0.5')
    assert (R[9]*Q('.693')+R[7]*Q('.223')+R[5]*Q('.076')+R[3]*Q('.016'))/R[11]>Q('.29')
    assert Q('.29')*7>2
    assert F[8]>=2*(6+1)
    assert Q('.0378')*R[11]>2
    assert Q('.0454')*R[12]>2
    assert Q('.169875')*R[12]+Q('.390')>2
    assert Q('.127')*27>2 and Q('.279')*10>2 and Q('.716')*3>2
    assert 4*Q('1.008')-2*Q(4,61)-2*Q('.303')>2
    assert Q(986,985)*(Q('2.04')+Q(4,10**6)-Q('.29'))<Q('1.8')
    assert 2*Q('.916')>5*Q('.303')
    # all constants exact, no float comparisons


def exact_second_best():
    # per(n) has integral values, even though the intermediate weights are rational.
    checked=0
    for j in range(12,16):
        nstar=R[j]-1
        pstar=per(nstar)
        assert pstar.denominator==1
        for n in range(R[j-1]+1,nstar):
            v=per(n)
            assert v.denominator==1
            assert int(pstar)**n>int(v)**nstar,(j,n,nstar)
            checked+=1
    j=11
    assert int(per(R[j]-2))**(R[j]-1)>int(per(R[j]-1))**(R[j]-2)
    return checked


def exact_unique_sizes():
    x={5:3,6:5}
    for s in range(7,22):x[s]=F[s]-1-x[s-2]
    for s,n in x.items():
        assert F[s-1]<=n<F[s] and 2*n<F[s+1]
        assert per(n)==1
    return len(x)


def ratio_diagnostics():
    states=constants()
    def Z(l,m,v):
        A,B,C=states[m]
        X=states[m-1][1]
        return per(v,weights([(l+2,X),(l+1,A),(l,B)]))/(X**(F[l-1]+1)*per(R[l],weights([(l+1,A),(l,B),(l-1,C)])))
    checked=0
    for m in range(1,5):
        A,B,C=states[m]
        X=states[m-1][1]
        for l in range(5,11 if m<=3 else 9):
            for u in range(1,F[l-1]//2):
                assert Z(l,m,R[l+1]-u)==(A/X)**(2+2*u)*Z(l-2,m+1,R[l-1]-u),(l,m,u)
                checked+=1
    return checked

if __name__=='__main__':
    finite_margins()
    print('PASS exact companion rational margins')
    print('PASS',exact_second_best(),'strict cross-power comparisons; failure at j=11')
    print('PASS',exact_unique_sizes(),'exact unique-size constructions')
    print('PASS',ratio_diagnostics(),'exact adjacent-scale ratio identities')
