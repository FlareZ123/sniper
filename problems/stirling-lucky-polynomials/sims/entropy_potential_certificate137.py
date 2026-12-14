"""Exact rational certificate for the Agent 137 multicutoff potential."""
from fractions import Fraction as F
from math import factorial
R = [56208,55404,53031,49399,44981,40266,35642,31355,27520,24166,
     21269,18782,16652,14827,13258,11905,10733,9714,8823,8040,
     7350,6738,6193,5706,5268,4874,4518,4194,3899,3629,3381,
     3153,2943,2748,2568,2399,2243,2096,1959,1830,1709,1595,
     1488,1387,1291,1201,1116,1035]
eps = [F(i*i,19200) for i in range(49)]
r = [F(v,1000) for v in R]
dx = [eps[i+1]-eps[i] for i in range(48)]
lam=F(56,5); c=F(1,100); cap=F(26,125)
assert all(r[i]>=r[i+1] for i in range(47)) and r[-1]>=1
def exp_lo(x, m=24):
    assert x>=0
    return sum((x**j/F(factorial(j)) for j in range(m+1)),F(0))
def exp_hi(x,m=24):
    assert 0<=x<m+2
    return exp_lo(x,m)+x**(m+1)/factorial(m+1)/(1-x/F(m+2))
A=F(0)
for i in range(48):
    A+=dx[i]*r[i]
    B=1-eps[-1]+sum(dx[j]*r[j]**2 for j in range(i,48))
    f=eps[i]/(1-eps[i])
    assert c*A+B/r[i]/exp_lo(lam*f)<cap, i
A+=1-eps[-1]
assert c*A+(1-eps[-1])/exp_lo(lam*eps[-1]/(1-eps[-1]))<cap
logs=[]
for v in r:
    lo,hi=0,6000
    while lo<hi:
        m=(lo+hi)//2
        if exp_lo(F(m,1000))>=v: hi=m
        else: lo=m+1
    logs.append(F(lo,1000))
assert sum(d*w for d,w in zip(dx,logs)) < F(142,1000)
assert exp_hi(F(157,100)) < 1/cap
assert exp_lo(F(694,1000))>2
assert exp_lo(F(461,100))>100
assert exp_hi(F(465,100))<105
L=40
W=sum((L-2*j+1)*(F(1,j)-F(1,4*L)) for j in range(1,L//2+1))
assert W>105
assert F(157,100)-F(694,1000)-(2+F(1,256))*F(142,1000)-8*F(694,1000)/512-F(465,100)/256-2*lam/40>0
assert (F(157,100)-F(694,1000)-(2+F(1,512))*F(142,1000)-9*F(694,1000)/1024-F(465,100)/512)/lam>F(514,10000)
assert F(514,10000)*59>3
print('PASS: 49 conditional moment cells; log and drift bounds; block mass; strict n>=256 and 40(k+1); ratio 0.0514 n/(k+1) for n>=512; factor two at 59(k+1).')
