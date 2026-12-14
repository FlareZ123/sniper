#!/usr/bin/env python3
"""Exact diagnostics for shared/one-run L-diagram sumset formulas.
No external dependencies. The analytic divisor bounds are in the proof.
"""
from itertools import product
from math import comb, gcd
from random import Random


def B(t):
    return comb(t+3, 3) if t >= 0 else 0


def tile(d,e,p,y):
    return {(i,j) for i in range(d+p) for j in range(e+y)
            if i < d or j < e}


def rect(d,e,t):
    return B(t)-B(t-d)-B(t-e)+B(t-d-e)


def common_count(h,d,e,p,y):
    l,H=d+p,e+y
    return B(h)-B(h-l)-B(h-H)-B(h-d-e)+B(h-l-e)+B(h-H-d)


def run_count(h,d,e,p,y,J,a,b):
    N=p*e+y*d+d*e
    H=y+e
    theta=(H*b-p*a)//N
    assert (H*b-p*a)%N == 0
    s=(d*(N-a)+e*(N-b))//N
    assert (d*(N-a)+e*(N-b))%N == 0
    r=p-H+theta
    return common_count(h,d,e,p,y)+sum(rect(d,e,h-H-j*e)-rect(d,e,h-H-r-j*(e-s)) for j in range(J))


def stable_common(h,d,e,p,y):
    l,H=d+p,e+y
    N=p*e+y*d+d*e
    return ((2*h+4-l-H)*N+p*y*(d+e))//2


def cases(limit=7):
    for d,e in product(range(1,limit+1),repeat=2):
        for p,y in product(range(limit+1),repeat=2):
            l,H=d+p,e+y
            N=p*e+y*d+d*e
            if N<3 or gcd(gcd(d,e),gcd(p,y))!=1: continue
            for delta,theta in product(range(l),range(H)):
                a,b=H*delta+y*theta,p*delta+l*theta
                if not 0<a<b<N or gcd(gcd(a,b),N)!=1: continue
                if delta<=l-y and theta<=H-p:
                    yield d,e,p,y,0,a,b
                s=(d*(N-a)+e*(N-b))//N
                r=p-H+theta
                assert s>=1
                for J in range(1,p//d+1):
                    if (J-1)*s<=r<=J*s:
                        yield d,e,p,y,J,a,b


def check_case(case):
    d,e,p,y,J,a,b=case
    N=p*e+y*d+d*e
    L=tile(d,e,p,y); R=tile(d,e,p-J*d,y+J*e)
    assert len(L)==len(R)==N
    left={ (a*i+b*j)%N:a*i+b*j for i,j in L }
    right={ (a*i+b*j)%N:(N-a)*i+(N-b)*j for i,j in R }
    assert len(left)==len(right)==N
    # Verify both positive-cost diagrams over a larger finite box by reduction.
    for i,j in product(range(2*(p+d)+2),range(2*(y+(J+1)*e)+2)):
        k=(a*i+b*j)%N
        assert left[k]<=a*i+b*j
        assert right[k]<=(N-a)*i+(N-b)*j
    assert len(L-R)==len(R-L)==J*d*e
    A={0,a,b,N}
    sums={0}
    stable=max(i+j for i,j in L)+max(i+j for i,j in R)
    theta=((y+e)*b-p*a)//N
    s=(d*(N-a)+e*(N-b))//N
    r=p-(y+e)+theta
    count=0
    for h in range(stable+2):
        actual=len(sums)
        formula=run_count(h,d,e,p,y,J,a,b)
        assert formula==actual, (case,h,formula,actual)
        if h>=stable:
            m0=stable_common(h,d,e,p,y)
            C=J*r-J*(J-1)//2*s
            assert actual==m0+d*e*C
            assert (2*actual-e*p*(2*h+4-p-e))%d==0
            assert (2*actual-d*y*(2*h+4-y-d))%e==0
            if J and C>0: assert 2*C%J==0
        sums={x+t for x in sums for t in A}
        count+=1
    return count


def main():
    data=list(cases(7))
    rng=Random(66)
    rng.shuffle(data)
    by_run={}
    for c in data: by_run.setdefault(c[4],[]).append(c)
    sample=[]
    for J,cc in sorted(by_run.items()): sample.extend(cc[:min(len(cc),400)])
    evaluations=0
    for c in sample: evaluations+=check_case(c)
    print('generated',len(data),'by run', {J:len(cc) for J,cc in sorted(by_run.items())})
    print('checked shapes/patterns',len(sample),'exact hA evaluations',evaluations,'max J',max(by_run))
    # Deliberately long k=2 run; select an actual normalized pattern.
    long_case=next(c for c in cases(20) if c[4]>=10)
    ev=check_case(long_case)
    print('long case',long_case,'hA evaluations',ev)

if __name__=='__main__': main()
