#!/usr/bin/env python3
"""Exact scalar bounds for the uniform middle-negative interval."""
from fractions import Fraction as Q
R=Q(2,5); T=Q(9,5); I=Q(8,25); J=Q(33,100)
e=lambda j:(j-1)*(j-2)//2

def tail(s,u):
    assert s**7*u<1
    return s**21*u**8/(1-s**7*u)

def check_scalar():
    checks={}
    def lt(name,a,b):
        a,b=Q(a),Q(b);assert a<b,(name,a,b);checks[name]=(a,b)
        print(name,':',a,'<',b)
    lt('tail_ratio',R**7*T,1)
    lt('fixed_boundary',R+sum(R**e(j)*T**j for j in range(3,8))+tail(R,T),T*T+T)
    lt('ray_lower_corr',sum(R**(e(j)-3)*T**(j-4) for j in range(5,8))+tail(R,T)/(R**3*T**4),1)
    lt('ray_upper_corr',sum(R**e(j)*T**(j-1) for j in range(4,8))+tail(R,T)/T,Q(43,100))
    v=Q(143,100);f=lambda x:R-x/2-x*x/2+R*x**3
    err=sum(R**e(j)*v**j for j in range(6,8))+tail(R,v)
    lt('ray_convex',1,6*R)
    lt('ray_real_left',f(Q(1))+err,0)
    lt('ray_real_right',f(v)+err,0)
    lt('arg_lower',Q(1,10),Q(1,8)/(1+Q(1,8)**2)) # atan(x)>=x/(1+x^2)
    lt('arg_upper',Q(7,10),Q(3,4)) # atan(.35/.5)<=.7<.75
    lt('sin_angle_high',3*Q(7,10),3-Q(1,5))
    lt('cut_modulus',Q(3,8),I/Q(17,20))
    lt('cut_mass',Q(3,100000),(J-I)*Q(3,8)**3*Q(1,10)/(4*J))
    v=Q(7,25)
    lt('outer_lower',v+v*v+sum(R**e(j)*v**j for j in range(3,8))+tail(R,v),R)
    lt('outer_bound',(R/v)**3,3)
    lt('tail_ratio_growth',1,R/J)
    lt('tail_60',3,Q(3,100000)*(R/J)**60)
    return checks

if __name__=='__main__':check_scalar()
