#!/usr/bin/env python3
"""Exact rational support for the sharp uniform parabolic asymptotic.
The analytic all-parameter theorem is proved in the accompanying manuscript.
"""
from fractions import Fraction as Q
from math import factorial, isqrt
from pathlib import Path
import hashlib, json
if not __debug__:
    raise RuntimeError('Run without -O: assertions are part of this certificate.')

def rat(x):
    return {'numerator':str(x.numerator),'denominator':str(x.denominator)}

def atan_sum(x,n):
    return sum(((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n+1)),Q())

def exp_bounds(x,n=10):
    lo=sum((x**j/factorial(j) for j in range(n+1)),Q())
    assert 0<x<n+2
    hi=lo+x**(n+1)/(factorial(n+1)*(1-x/(n+2)))
    return lo,hi

def sqrt_bounds(lo,hi,scale=10**14):
    l=Q(isqrt((lo*scale**2).numerator//(lo*scale**2).denominator),scale)
    u=Q(isqrt((hi*scale**2).numerator//(hi*scale**2).denominator)+1,scale)
    assert l*l<=lo and u*u>hi
    return l,u

def j_bounds(w,pi_lo,pi_hi):
    sl,su=sqrt_bounds(pi_lo*w/4,pi_hi*w/4)
    il=sum(((-1)**j*Q(1,2)**(2*j+1)/(w**j*factorial(j)*(2*j+1)) for j in range(10)),Q())
    iu=sum(((-1)**j*Q(1,2)**(2*j+1)/(w**j*factorial(j)*(2*j+1)) for j in range(11)),Q())
    el,eu=exp_bounds(1/(4*w))
    assert 0<il<iu
    return el*(sl+il),eu*(su+iu)

def add(a,b):
    return [(a[i] if i<len(a) else Q())+(b[i] if i<len(b) else Q()) for i in range(max(len(a),len(b)))]

def mul(a,b):
    out=[Q() for _ in range(len(a)+len(b)-1)]
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out

def main():
    pi_lo=16*atan_sum(Q(1,5),11)-4*atan_sum(Q(1,239),10)
    pi_hi=16*atan_sum(Q(1,5),10)-4*atan_sum(Q(1,239),11)
    assert 3<pi_lo<pi_hi<Q(22,7)
    endpoints=[]
    for w,sign in [(Q(17,10),1),(Q(8661,5000),1),(Q(17323,10000),-1)]:
        jl,ju=j_bounds(w,pi_lo,pi_hi)
        p=-4*w*w+4*w+1
        assert p<0
        fl=p*ju+w*(2*w+1)
        fu=p*jl+w*(2*w+1)
        assert fl>0 if sign==1 else fu<0
        scale=10**12
        lower_scaled=(jl*scale).numerator//(jl*scale).denominator
        upper_scaled=-((-ju*scale).numerator//(-ju*scale).denominator)
        rounded_fl=p*Q(upper_scaled,scale)+w*(2*w+1)
        rounded_fu=p*Q(lower_scaled,scale)+w*(2*w+1)
        assert rounded_fl>0 if sign==1 else rounded_fu<0
        endpoints.append({'w':rat(w),'J_lower':rat(jl),'J_upper':rat(ju),'F_lower':rat(fl),'F_upper':rat(fu),'J_lower_times_10_to_12':lower_scaled,'J_upper_times_10_to_12':upper_scaled,'sign':sign})
    low,high=Q(8661,5000),Q(17323,10000)
    def d(w):return 4*w*w-4*w-1
    max_derivative_lo,max_derivative_hi=1/d(high),1/d(low)
    c_lo=Q(1,2)+Q(3,2)*max_derivative_lo
    c_hi=Q(1,2)+Q(3,2)*max_derivative_hi
    assert Q(868,1000)<c_lo<c_hi<Q(869,1000)
    assert Q(1,2)+Q(3,2)/d(Q(17,10))==Q(169,188)<Q(9,10)
    A,c=Q(37,25),Q(12,25)
    P=[Q(),Q(),Q(1,2),4*A/9,Q(2,3)]
    V=[Q(),Q(1),Q(87,50)]
    U=add(V,[x/63 for x in P])
    W=add(P,[x/2 for x in mul(U,U)])
    poly=add(W,[Q(1)])
    poly=add(poly,[Q(),Q(),Q(8)])
    poly=add(poly,[Q()]+[2*x for x in V])
    poly=add(poly,[Q(64,63)*x for x in V])
    assert all(x>=0 for x in poly)
    assert A*A/(4*c)==Q(1369,1200)
    _,expu=exp_bounds(Q(1369,1200),8)
    assert expu<4
    assert Q(22,7)/c<Q(11,4)**2
    moments=[Q(11),(A*11+1)/(2*c)]
    for j in range(1,len(poly)-1):moments.append((A*moments[-1]+j*moments[-2])/(2*c))
    uniform=sum((x*y for x,y in zip(poly,moments)),Q())
    assert uniform==Q(91462673018386352189,51197920542720000)<1800
    assert c_hi+Q(1800,60000)<Q(9,10)
    stress_lo=Q(1,2)+Q(79,58)*max_derivative_lo
    stress_hi=Q(1,2)+Q(79,58)*max_derivative_hi
    assert Q(834,1000)<stress_lo<stress_hi<Q(835,1000)
    assert stress_lo>Q(39,50)
    # Elementary lower certificate at w=2, without a numerical optimizer.
    j2_lower=Q(9,8)*(Q(6,5)+Q(23,48))
    assert Q(6,5)**2<Q(3,2) and j2_lower>Q(9,5)
    derivative2_lower=(3*Q(9,5)-2)/16
    assert derivative2_lower==Q(17,80)
    stress2_lower=Q(1,2)+Q(79,58)*derivative2_lower
    assert stress2_lower-Q(39,50)==Q(219,23200)
    assert Q(219,23200)-Q(1800,200000)==Q(51,116000)>0
    result={
      'status':'PASS',
      'scope':'Exact rational endpoint and uniform remainder constants; all-parameter estimates are analytic, not finite search.',
      'pi_interval':[rat(pi_lo),rat(pi_hi)],
      'stationary_sign_certificates':endpoints,
      'max_J_derivative_interval':[rat(max_derivative_lo),rat(max_derivative_hi)],
      'sharp_global_asymptotic_constant_interval':[rat(c_lo),rat(c_hi)],
      'sharp_stress_asymptotic_constant_interval':[rat(stress_lo),rat(stress_hi)],
      'gaussian_polynomial_coefficients':[rat(x) for x in poly],
      'gaussian_moment_upper_bounds':[rat(x) for x in moments],
      'uniform_remainder_bound':rat(uniform),
      'clean_uniform_remainder_bound':1800,
      'corrected_nine_tenths_threshold':60000,
      'stress_w2_constant_lower_bound':rat(stress2_lower),
      'stress_39_over_50_failure_threshold_m':200000,
      'stress_failure_gap_in_scaled_defect':rat(Q(51,116000)),
      'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    }
    Path(__file__).with_name('checker-report.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({'status':'PASS','sign_certificates':len(endpoints),'uniform_remainder_upper':str(uniform),'C_interval':[str(c_lo),str(c_hi)],'stress_interval':[str(stress_lo),str(stress_hi)],'source_sha256':result['source_sha256']},indent=2))
if __name__=='__main__':main()
