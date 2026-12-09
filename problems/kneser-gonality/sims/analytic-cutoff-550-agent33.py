#!/usr/bin/env python3
"""Exact endpoint certificate for the k>=550 Kneser threshold refinement.
Only Python standard library. All comparisons use Fraction, not floats.
See ../im-results/analytic-cutoff-550-agent33.md for mathematical dependencies and monotonicity.
"""
from fractions import Fraction as F
from math import factorial

K = 550

def q(x):
    return F(str(x))

def log_unit(x, terms=80):
    assert 1 <= x <= 2
    y = (x-1)/(x+1)
    t = y
    s = F(0)
    for i in range(terms):
        s += 2*t/(2*i+1)
        t *= y*y
    tail = 2*t/((2*terms+1)*(1-y*y))
    return s, s+tail

LN2 = log_unit(F(2))

def log_bounds(x):
    x = F(x)
    assert x>0
    m=0
    while x<1:
        x*=2; m-=1
    while x>2:
        x/=2; m+=1
    lo, hi=log_unit(x)
    if m>=0:
        return lo+m*LN2[0], hi+m*LN2[1]
    return lo+m*LN2[1], hi+m*LN2[0]


def linear_log(terms):
    lo=hi=F(0)
    for coef,x in terms:
        a,b=log_bounds(x)
        if coef<0: a,b=b,a
        lo+=coef*a; hi+=coef*b
    return lo,hi


def H(x):
    return linear_log([(1+x,1+x),(-x,x)])


def J(x):
    return linear_log([(2+x,2+x),(-2*(1+x),1+x),(x,x)])


def D(c,z):
    return linear_log([(c,c),(-z,z),(-(c-z),c-z)])


def rate(c):
    return linear_log([(3*(c-1),c-1),(-2*(c-2),c-2),(-c,c)])


def exp_positive(x, terms=400):
    """Strictly certified lower/upper interval for exp(x), x>=0."""
    x=F(x)
    assert 0<=x<terms+2
    s=t=F(1)
    for i in range(1,terms+1):
        t=t*x/i
        s+=t
    next_t=t*x/(terms+1)
    tail=next_t/(1-x/(terms+2))
    return s,s+tail


def exp_upper(x):
    x=F(x)
    if x>=0: return exp_positive(x)[1]
    return 1/exp_positive(-x)[0]


def exp_lower(x):
    x=F(x)
    if x>=0: return exp_positive(x)[0]
    return 1/exp_positive(-x)[1]


def check(name, cond):
    if not cond: raise AssertionError(name)
    print('PASS', name)


def main():
    # Coarse rational logs, all using strict interval bounds.
    check('log 1.37 > .314',log_bounds(q('1.37'))[0]>q('.314'))
    check('log 1.4 > .336',log_bounds(q('1.4'))[0]>q('.336'))
    check('log 1.7 > .53',log_bounds(q('1.7'))[0]>q('.53'))
    check('log 2 > .69',LN2[0]>q('.69'))
    check('log 3 > 1.095',log_bounds(F(3))[0]>q('1.095'))
    check('log 2.5 > .90',log_bounds(q('2.5'))[0]>q('.90'))
    check('J(.4) > .792',J(q('.4'))[0]>q('.792'))
    check('J(.37) < .82',J(q('.37'))[1]<q('.82'))
    check('H(.49) > .94',H(q('.49'))[0]>q('.94'))
    check('D(2.4,.205) < .701',D(q('2.4'),q('.205'))[1]<q('.701'))
    check('D(2.4,.05) < .245',D(q('2.4'),q('.05'))[1]<q('.245'))
    check('rate(2.37) < -.015',rate(q('2.37'))[1]<q('-.015'))
    check('rate(2.4) > .045',rate(q('2.4'))[0]>q('.045'))
    k=K
    # p/(r-r^3) <= 1.3: p0=r/(1+r), r in [1/4,11/15].
    check('rounding prefactor',F(3375,2704)+F(16,3*2**k)<F(13,10))
    check('ratio denominator lower endpoint',F(3,4)*F(5,4)**2>=F(2704,3375))
    # General local spectral estimates.
    check('local initial spectral factor',2*(3*k+1)*exp_upper(-q('.027')*k)<q('.01'))
    local_delta=q('1.3')*q('1.01')*exp_upper(-q('.064')*k)
    check('local rounding',1000*q('2.4')*k*local_delta<1)
    check('local projection refinement',2*q('2.4')*k*(9*q('2.4')*k*local_delta+F(1,2**(2*k)))<1)
    U1=2*local_delta+F(1,2**k)
    check('local E(U1)<1/5',U1*(q('2.4')*k)**5/factorial(5)+F(100,137)**6<F(1,5))
    check('local E(U2)<1/1000',51*exp_upper(-q('.085')*k)+exp_upper(-q('.0155')*k)<F(1,1000))
    check('local E(6b)<1/32',6*(3*k+1)*exp_upper(-q('.091')*k)+exp_upper(-q('.064')*k)<F(1,32))
    check('local shadow hypothesis',exp_lower(q('.12')*k)>25*(q('1.5')*k+1)*(2*k+1))
    # ceil-free charge bound: k=550 may not be a multiple of 20.
    # For all k>=550, floor(k/20)+1 > k/20.
    check('charge logarithm',log_bounds(F(3,2))[0]/20>q('.015'))
    check('charge coefficient',F(24,k)+F(1,20)+9*(k+1)*exp_upper(-F(k,20)*log_bounds(F(3,2))[0])<1)
    check('rho<=.3',q('.4')*k/(q('1.4')*k-1)<q('.3'))
    check('short multiplicity <=8',q('.35')/(q('.37')**2/q('1.4')-q('.05'))<8)
    check('long shadow ratio <=2/3',q('.4')*k<=F(k,2)-3)
    check('bad neighbor charging',F(1,1)/(5*q('1.4')*q('.001'))-1>139)
    check('first-stage good bound',F(150,7)<25)
    # Each row uses E(ceil(b/2)) <= A exp(-s k).
    # c_lo,c_hi, initial z, D upper, J lower, decay s, factor A, second l, margin.
    rows=[('2.4','2.7','.13','.522','.627','.043','1.01',3,'.09'),
          ('2.7','3','.1','.439','.523','.053','1.01',2,'.09'),
          ('3','4','.05','.269','.339','.0345','1.01',2,'.125'),
          ('4','5','.033','.199','.252','.036','1.5',1,'0.055')]
    for clo,chi,z,du,jl,s,A,l,margin in rows:
        clo,chi,z,du,jl,s,A,margin=map(q,(clo,chi,z,du,jl,s,A,margin))
        name=f'[{clo},{chi}]'
        check(name+' entropy D',D(chi,z)[1]<du)
        check(name+' entropy J',J(chi-2)[0]>jl)
        check(name+' eigenvalue exponent',z*log_bounds(clo-1)[0]>s)
        check(name+' initial factor',(chi*k+1)*exp_upper(-(jl-du-s)*k)<A-1)
        delta=q('1.3')*A*exp_upper(-s*k)
        check(name+' rounding',1000*chi*k*delta<1)
        check(name+' projection refinement',2*chi*k*(9*chi*k*delta+F(1,2**(2*k)))<1)
        rlo=1/(chi-1); rhi=1/(clo-1)
        # r/2 - r^(l+1) is concave, so its minimum is at an endpoint.
        check(name+' margin',min(rlo/2-rlo**(l+1),rhi/2-rhi**(l+1))>=margin)
        check(name+' second spectral projection',(2*delta+F(1,2**k))*(chi*k)**l/factorial(l)<margin)
    # Global low and high R bounds.  The square-root factors are handled
    # symbolically in the proof; these endpoint comparisons suffice.
    check('low prefactor < 3',q('1.5')/(q('.36')*2)*exp_upper(F(1,3*k))<3)
    check('low R < 1/2',3*exp_upper(-q('.015')*k)<F(1,2))
    check('high c rounding',q('2.4')+F(1,k)<q('2.402'))
    check('high Robbins correction',F(1,6*k)+1/(6*q('.4')*k)+1/(12*q('2.4')*k)<q('.002'))
    check('high prefactor > 1',q('1.3')*exp_lower(-q('.002'))/(q('.402')*F(18,7))>1)
    check('high R > 25',exp_lower(q('.09')*k)>625*k)
    # Monotonicity check: the largest degree of each polynomial-exponential
    # factor is 5, and the smallest exponent used with a nonconstant
    # polynomial is .015; 5/550 < .015. (The ratio bound e^.09k/k
    # and growing shadow ratio are increasing by the same calculation.)
    check('polynomial-exponential monotonicity',F(5,k)<q('.015'))
    print('ALL EXACT ENDPOINT CHECKS PASSED; analytic cutoff k >=',k)

if __name__=='__main__': main()
