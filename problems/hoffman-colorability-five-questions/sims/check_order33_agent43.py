"""Order 33, three classes of size 11: complete exact spectral reduction.
Run from sims with the companion files and SymPy installed. The analytic
integer-nu case and final remaining triangle contradiction are in the proof.
"""
from collections import Counter
from math import prod
from fractions import Fraction as F
from order33_algebraic_agent43 import enumerate_d,Q
from order33_weight_profiles_agent43 import (S,P,Z,get_q_intervals,matchq,qprofiles,
    compatible_profiles,localwalk)
from check_energy_frontier_agent43 import energy_ok


def icbrt(n):
    if n<0:raise ValueError(n)
    a,b=0,1
    while b**3<=n:b*=2
    while b-a>1:
        c=(a+b)//2
        if c**3<=n:a=c
        else:b=c
    return a


def fractional_energy_ok(edges,s2,s3,R):
    if s3<=0:return True
    if min(edges)<=s2:return False
    cap=F(R**3,8*S**3);k=s3//cap;rem=s3-k*cap
    g=10**6
    def root_floor(x):
        y=x*x*g**3
        return icbrt(y.numerator//y.denominator)
    rhs=(k*root_floor(cap)+root_floor(rem))**3
    return prod(e-s2 for e in edges)*g**3>=rhs


def main():
    ms=(11,11,11);results=set();counts=[]
    for d in range(2,7):
        stats,fb,out=enumerate_d(d);counts.append(len(out))
        print('degree',d,'prefixes',dict(sorted(stats.items())),'exact fallbacks',dict(sorted(fb.items())),'candidates',len(out),flush=True)
        for p,rr in out:
            a,b=rr[-1];L=a*S//Q;R=-(-b*S//Q)
            s1=-p[1];s2=s1*s1-2*p[2];s3=s1*s2-p[2]*s1-3*(p[3] if d>=3 else 0)
            K=R**3//(4*S**3)
            if 2*s3>(11-d)*K:continue
            ints=get_q_intervals(ms,L,R)
            # Q intervals are closed and overlap at their endpoints.
            qstarts=sorted({l for _,_,ql,qr in ints for l in range(ql//100*100,qr+1,100)})
            for l in qstarts:
                r=l+100
                if not any(localwalk(ms,a,b,L,R,r) for a,b,_,_ in ints):continue
                sol,ps=matchq(ms,L,R,l,r)
                for es in sol:
                    if max(es)*S>11*R or not energy_ok(es,L):continue
                    if s3>0 and (min(es)<=s2 or prod(e-s2 for e in es)*R**3<8*s3**3*S**3):continue
                    if not fractional_energy_ok(es,s2,s3,R):continue
                    for pp in compatible_profiles(ps,es,L,R,l,r,ms):
                        sig=tuple(tuple(sorted(Counter((a,b) for a,b,_,_ in row).items())) for row in pp)
                        results.add((tuple(p),es,sig))
                qprofiles.cache_clear()
    pattern=(((2,2),1),((3,3),5),((4,4),5))
    assert counts==[10,20,2,0,0],counts
    assert results=={((1,-2,-5),(37,37,37),(pattern,)*3)},results
    # Exact rational bounds certify all strict inequalities in the final
    # triangle argument, for nu=1+sqrt(6).
    l=F(3449489,10**6);r=F(3449490,10**6)
    assert (l-1)**2<6<(r-1)**2
    ql=l*l;qr=r*r;D=F(49)/ql-4
    assert 4*ql-45>(1+2/l)**2 # low cannot have a low neighbor
    assert 4*ql-40>(2+2/l)**2 # medium cannot have a low neighbor
    assert 5*ql-49>(11/l)**2 # high with a low neighbor needs a high neighbor
    dm=(9-(2+3/l)**2)/qr # medium with a medium neighbor
    dh=1-(1/l+8/ql)**2 # high with a low and only one high neighbor
    assert min(dm,dh)>0 and 2*dm>D and 2*dh>D and dm+dh>D
    print('Only surviving profile:',results,flush=True)
    print('Final strict inequalities PASS; analytic triangle contradiction closes it.')

if __name__=='__main__':main()
