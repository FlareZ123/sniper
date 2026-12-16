"""Exact finite scalar checks for the all-street separated-meter theorem.
Python standard library; no simulation or floating-point decisions.
"""
from fractions import Fraction as F
from math import factorial, comb

A, B, c = F(1,10), F(11,20), F(11,2)
C = 1/(1-A*B/(1-B))
assert C == F(90,79)
assert C <= c*(1-B)

count = 0
for l in range(2,1000):
    for D in range(l,l+(l+49)//50+21):
        v = C*(F((l+D-1)**l,factorial(l))/c**l
               + A*l*B**(D-l)/(1-B))
        if v <= 1:
            count += 1
            break
    else:
        raise AssertionError(("interval",l))
assert count == 998
print("PASS",count,"finite interval-envelope inequalities")

assert sum(F(1,factorial(i)) for i in range(7)) + F(1,factorial(7))/(1-F(1,8)) < F(87,32)
rho = F(87,32)*F(101,50)/c
assert rho < 1
assert F(21,20)*B < 1
assert C*(rho**1000+F(100,9)*20*B**20) < 1
print("PASS infinite tail and singleton")

# Polynomial operations, increasing powers of x.
def add(*ps):
    out = [F(0)]*max(map(len,ps))
    for p in ps:
        for i,v in enumerate(p):
            out[i] += v
    return out
def mul(*ps):
    out = [F(1)]
    for p in ps:
        q = [F(0)]*(len(out)+len(p)-1)
        for i,a in enumerate(out):
            for j,b in enumerate(p):
                q[i+j] += a*b
        out = q
    return out
def neg(p):
    return [-a for a in p]

u = [1,-c]       # 1-beta
v = [1,-c,-c]    # 1-beta-x*beta
p = add(mul([10],u,v),
        neg(mul([2,-8],add(mul(add([1],mul([0,8],u),[0,0,0,2*c**3]),u),
                          mul([0,0,c**3],v)))))
assert p == [8,-107,F(443,4),F(12881,8),F(22143,8),-F(43923,2)]
q = [sum(F(p[i],10**i)*comb(5-i,k-i) for i in range(k+1))
     for k in range(6)]
assert q == [8,F(293,10),F(15323,400),F(165861,8000),F(321563,80000),F(29919,400000)]
assert all(x > 0 for x in q)
assert sum(v*A**i for i,v in enumerate(p)) > 0
print("PASS strictly positive transformed hazard polynomial")
