#!/usr/bin/env python3
"""Exact certificate checks for exact-p3-budget-agent47.md.

Standard library only. The prefix potential and all-length construction have
their own checkers; this file verifies the new unrestricted-tail reduction,
the center contradiction, and the final algebraic scalar covering.
"""

from fractions import Fraction as F

from half_lower_bound_agent47 import A, B, C, multiset_words, tail_defects
from sharp_budget_lower_agent47 import trace, add, scale, mul, derivative, evaluate


def weights(alpha,kappa):
    p=2*(1-alpha)
    q=p+kappa
    r=2*(1-kappa)
    s=3*(1-kappa)-alpha*alpha
    e=s-r
    bulk=6-2*alpha-2*kappa-2*alpha*alpha
    return p,q,r,s,e,bulk


def main():
    quartic=[1013,-3924,3104,648,36]
    lo,hi=F(3850974126,10**10),F(3850974127,10**10)
    assert evaluate(quartic,lo)>0>evaluate(quartic,hi)
    assert evaluate(derivative(quartic),F(39,100))<0
    assert all(c>0 for c in derivative(derivative(quartic)))
    an=[-5,26,6]; ad=[26,-28]
    alpha=lambda x:evaluate(an,x)/evaluate(ad,x)
    alo,ahi=alpha(lo),alpha(hi)
    alpha_derivative_numerator=add(mul(derivative(an),ad),scale(mul(an,derivative(ad)),-1))
    assert alpha_derivative_numerator==[536,312,-168]
    assert F(19,50)<alo<ahi<F(2,5)
    assert F(19,50)<lo<hi<F(39,100)
    assert F(21,4)-F(9,2)*hi>F(703,200)
    assert (1-2*alo*alo)/3<F(6,25)<alo
    assert 1-2*ahi*ahi>0

    # The quartic is exactly the common equality of every kappa dual.
    cp=[F(21,4),-F(9,2)]
    a0=add([22,-2,3],scale(cp,-6))
    a1=add([-8,-4,-3],scale(cp,2))
    a2=add([-4,2],scale(cp,2))
    identity=add(add(mul(a0,mul(ad,ad)),mul(a1,mul(an,ad))),mul(a2,mul(an,an)))
    assert add(scale(identity,4),mul(quartic,ad))==[0]
    assert add([-F(21,2),9],scale(cp,2))==[0]

    # Rational covering constants and valid parameter conditions.
    ar=kr=F(7,25)
    assert 3*kr+2*ar*ar==F(623,625)<1
    p,q,r,s,e,bulk=weights(ar,kr)
    assert bulk==F(2952,625)
    n=[F(20633,1250),-F(277,625),F(54,25)]
    assert evaluate(n,F(1,3))/bulk==F(62245,17712)
    assert evaluate(n,F(1,3))>evaluate(n,0)
    assert F(62245,17712)<F(703,200)
    assert 2*(s-p)+kr==F(977,625)
    assert 2*p-kr==F(13,5)
    assert F(977,625)-F(13,15)>0
    assert -1+7*F(19,50)-2*F(2,5)**2-F(17,4)*F(6,25)==F(8,25)>0
    assert F(31,45)-F(19,50)==F(139,450)<F(1,3)
    assert F(16,5)/2-F(2,5)==F(6,5)>F(3,4)
    assert F(51891,15004)<F(7,2)

    # Center-first exact square completion, including inversion allowance.
    center_cases=0
    for ia in range(17):
        a=F(ia,16)
        for ib in range(17):
            b=F(ib,16)
            ca=F(5,2)+b-a-a*b-a*a/2
            cc=F(5,2)+a-b-a*b-b*b/2
            f0=(2+a+b)**2/2
            score=113*ca+66*cc+82*f0+16*(1-b)
            polynomial=F(1255,2)+117*a+195*b-F(31,2)*a*a-97*a*b+8*b*b
            assert score==polynomial
            gap=F(31,2)*(a-F(20,31))**2+(1-b)*(195-97*a+8*(1+b))
            assert F(51891,62)-score==gap>=0
            center_cases+=1

    parameters=[(F(7,25),F(7,25)),(F(2,5),F(1,5)),
                (F(19,50),F(0)),(F(19,50),(1-2*F(19,50)**2)/3)]
    joint_cases=cross_cases=algebra_cases=0
    for alpha_value,kappa in parameters:
        p,q,r,s,e,bulk=weights(alpha_value,kappa)
        assert 0<=kappa<=alpha_value<=F(1,2)
        assert 3*kappa+2*alpha_value**2<=1
        assert q>=e and p>=kappa and s>=p
        for h in range(1,4):
            for d in range(h+1):
                nc=h+d
                bound=(p+2*r+kappa)*h*(h+1)/2+e*nc*(nc+1)/2+(p+r+kappa)*h*nc
                attained=False
                for word in multiset_words((0,h,nc)):
                    seen=0
                    score=F(0)
                    for t,owner in enumerate(word):
                        position=h+nc-t
                        if owner==B:
                            score+=(p+r+kappa)*position
                        else:
                            seen+=1
                            score+=(e+r*(seen>d))*position
                    assert score<=bound
                    attained |= score==bound
                    joint_cases+=1
                assert attained
        for h in (1,2):
            for u in range(h+1):
                for d in range(1,h+1):
                    v=u+d
                    if 3*h+u+v>10: continue
                    for word in multiset_words((h,h+u,h+v)):
                        _,excursion=tail_defects(word,h)
                        hb,ub=trace(word,B,C,v)
                        hc,vc=trace(word,C,B,u)
                        b=c=0
                        for t,owner in enumerate(word):
                            b+=owner==B
                            c+=owner==C
                            if owner!=A: continue
                            bp,cp=min(b,u),min(c,v)
                            bd,cd=b-bp,c-cp
                            future=2*h+u+v-b-c
                            charge=ub[t]+vc[t]-hb[t]-hc[t]
                            actual=p*future+(p+r+kappa)*bd+kappa*bp+r*cd-e*vc[t]-r*charge
                            baseline=p*(2*h+2*u+d)+r*(h-d)
                            if b<u:
                                if d>excursion:
                                    assert actual<=baseline+(kappa-2*p)*b+(s-p)*excursion
                            else:
                                assert actual<=baseline-(2*p-kappa)*u+kappa*h+(s-p)*(c-u)
                            cross_cases+=1
        for ix in range(25):
            x=F(ix,32)
            z=1-x
            ncanon=q*(F(7,2)+3*x)+p*(F(1,2)-x+F(3,2)*x*x)+r+s*(4-2*x)
            nparam=(22-8*alpha_value-4*alpha_value**2-F(21,2)*kappa
                    +(-2-4*alpha_value+2*alpha_value**2+9*kappa)*x
                    +(3-3*alpha_value)*x*x)
            endpoint=(6*p+3*r+F(5,2)*kappa+2*e+(2*p+3*kappa)*x
                      +(kappa-p/2)*x*x
                      +(kappa-(2*p-kappa)*x)*z+(s-p)*2*z)
            assert ncanon==nparam==endpoint
            algebra_cases+=1
    print({"status":"PASS", "quartic_root":"exact rational isolation",
           "common_dual_equality":"exact polynomial identity",
           "three_interval_cover":"exact rational inequalities",
           "center_square_cases":center_cases,"joint_BC_scores":joint_cases,
           "general_A_cross_scores":cross_cases,"tail_polynomial_cases":algebra_cases})


if __name__=="__main__":
    main()
