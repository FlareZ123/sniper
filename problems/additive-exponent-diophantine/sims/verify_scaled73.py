#!/usr/bin/env python3
# Exact rational verification of both t=1 and t=2 logarithmic constants.
from fractions import Fraction as Q

def enclosure_unit(a,b):
    z=Q(a,b)
    assert 0<=z<=Q(1,3)
    s=2*sum((z**(2*j+1)/(2*j+1) for j in range(40)),Q(0))
    return s,s+2*z**81/(81*(1-z*z))

def enclosure(n):
    k=n.bit_length()-1;p=1<<k
    l,u=enclosure_unit(1,3);v,w=enclosure_unit(n-p,n+p)
    return k*l+v,k*u+w

def interval(n,lo,hi):
    a,b=enclosure(n);assert Q(lo)<a<=b<Q(hi)
    return Q(lo),Q(hi)

lo2,hi2=interval(2,'0.693','0.694')
lo9,hi9=interval(9,'2.197','2.198')
lo10,hi10=interval(10,'2.302','2.303')
logs={n:interval(n,l,u) for n,l,u in [
 (10**9,'20.723','20.724'), (10**8,'18.420','18.421'),
 (20_000_000,'16.810','16.812'), (1_000_000,'13.815','13.816'),
 (400_000,'12.899','12.900'), (5_500_000,'15.520','15.600'),
 (350_000,'12.765','12.770'),(150_000,'11.918','11.920'),
 (11_000_000,'16.210','16.220'), (700_000,'13.450','13.460'),
 (300_000,'12.610','12.620')]}
assert 4*Q('36.1')/(27*lo2**4)<24
assert 18*hi2<Q('12.5') and 6*hi2/(1-Q('.4'))<7
assert 48/lo2<70 and 70*logs[10**9][1]**5<10**9
assert logs[10**9][1]/10+hi2/4<lo10
assert 240*logs[10**8][1]**4<10**8
assert logs[10**8][1]/9+hi2/5<lo9
assert 216*logs[20_000_000][1]**4<20_000_000
# t=1 and t=2 B' bounds and Laurent constants
for t,rows in [
 (1,[(20_000_000,5_500_000,'21.1',16,91000),
     (1_000_000,350_000,'22.1',14,60000),
     (400_000,150_000,'23.4',Q('12.4'),46500)]),
 (2,[(20_000_000,11_000_000,'20.3',18,91000),
     (1_000_000,700_000,'22.1',14,60000),
     (400_000,300_000,'22.1',14,46500)])]:
    for M,B,C,H,D in rows:
        l,u=logs[M];assert Q(4*t*M)/(l-hi9)<B
        assert logs[B][1]+Q('.38')<=H
        assert (Q(C)*H*H*u+1)/t<D
# Both t share the weaker e_even<24 L^2 max(L,12.5)^2 bound.
assert (2+Q(91000,909000))*91000/logs[1_000_000][0]<14000
assert 24*logs[1_000_000][1]**4<1790000
assert (2+Q(60000,340000))*60000/logs[400_000][0]<11000
assert 24*logs[400_000][1]**4<669000
# 32 terms, fixed scale 2^86: <9/8 unit recurrence error, <17/8
# after each term floor; twice the sum plus tail <200.
S=2**86
assert 2*Q(1,3)**65*S/(65*(1-Q(1,9)))<1
assert 2*32*Q(17,8)+1<200
assert 200*(18+1)<4096
# All fixed-point products fit 128 bits; actual a<=N/2, b<=2N.
N=400_000
assert S*(N//2)**2<2**128
assert 2*N*13*S<2**127
print('All original and scaled t=2 cutoff and fixed-point constants passed exact rational checks.')
