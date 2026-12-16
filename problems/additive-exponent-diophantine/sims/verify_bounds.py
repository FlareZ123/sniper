#!/usr/bin/env python3
# Exact rational checks of all numerical constants in the analytic cutoff.
from fractions import Fraction as F

def log_unit(x):
    assert 0 <= x <= F(1,3)
    t = 2*sum((x**(2*j+1)/F(2*j+1) for j in range(32)), F(0))
    # all omitted denominators are >=65
    tail = 2*x**65/(65*(1-x*x))
    return t, t+tail

def log_int(n):
    k=n.bit_length()-1
    p=1<<k
    l2,u2=log_unit(F(1,3))
    l,u=log_unit(F(n-p,n+p))
    return k*l2+l,k*u2+u

def enclosed(n,lo,hi):
    a,b=log_int(n)
    assert F(lo)<a<=b<F(hi),(n,lo,hi)

for n,lo,hi in [
 (2,'0.693','0.694'), (9,'2.197','2.198'), (10,'2.302','2.303'),
 (1000000000,'20.723','20.724'), (100000000,'18.420','18.421'),
 (20000000,'16.810','16.812'), (1000000,'13.815','13.816'),
 (400000,'12.899','12.900'), (5500000,'15.520','15.600'),
 (350000,'12.765','12.770'), (150000,'11.918','11.920'),
 (1000,'6.907','6.908')]:
    enclosed(n,lo,hi)
# p-adic estimate and coarse cutoff steps
assert 4*F('36.1')/(27*F('0.693')**4)<24
assert 18*F('0.694')<F('12.5')
# exp(0.4) <= 1/(1-0.4)
assert 6*F('0.694')/(1-F('.4'))<7
assert 48/F('.693')<70
assert 70*F('20.724')**5<1000000000
assert F('20.724')/10+F('.694')/4<F('2.302')
assert 240*F('18.421')**4<100000000
assert F('18.421')/9+F('.694')/5<F('2.197')
assert 216*F('16.812')**4<20000000
# Real logarithm estimates: b' <= 4A/log(A/9).
assert F('16.810')-F('2.198')>F('14.6')
assert F(80000000)/F('14.6')<5500000
assert F('15.600')+F('.38')<16
assert F('21.1')*16**2*F('16.812')+1<91000
assert F('13.815')-F('2.198')>F('11.6')
assert F(4000000)/F('11.6')<350000
assert F('12.770')+F('.38')<14
assert F('22.1')*14**2*F('13.816')+1<60000
assert F('12.899')-F('2.198')>F('10.7')
assert F(1600000)/F('10.7')<150000
assert F('11.920')+F('.38')<F('12.4')
assert F('23.4')*F('12.4')**2*F('12.900')+1<46500
# Order-II lower-base gap and bootstrapped cutoffs
assert (2+F(91000,909000))*91000/F('13.815')<14000
assert 24*F('13.816')**4<1790000
assert (2+F(60000,340000))*60000/F('12.899')<11000
assert 24*F('12.900')**4<669000
print('All analytic numerical cutoffs verified by exact rational arithmetic.')
