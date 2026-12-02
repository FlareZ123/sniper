#!/usr/bin/env python3
"""Exact arithmetic witnesses for the physical radial region and inverse-cubic obstruction."""
from fractions import Fraction as F

def coefficient(nodes, r, K):
    c = list(map(F, nodes))
    ans = [F(0)] * (K + 1)
    for j, x in enumerate(c):
        p = [F(1)] + [F(0)] * K
        for i, y in enumerate(c):
            if i == j:
                continue
            d = (1-r)*y + r*x
            q = d*d + d*x + x*x
            a = 3*(d+x)
            z = [d/q]
            if K:
                z.append((a*z[0]-1)/q)
            for k in range(2, K+1):
                z.append((a*z[k-1]-3*z[k-2])/q)
            p = [sum(p[l]*z[k-l] for l in range(k+1))/(y-x)
                 for k in range(K+1)]
        ans = [a+b for a,b in zip(ans,p)]
    return ans[K]

def margin(tau, W):
    rho = tau/(1+tau/2)
    mu = (F(1,5)-F(5,8)*rho*rho/(12+rho*rho))/(1+rho*rho/12)
    return mu/(3*(1+tau/2)) - F(25,384)*W/(1-W/16)

if __name__ == "__main__":
    v = coefficient((1,100,300,1200,2400,3000), F(3,5), 5)
    assert -F(4,10**35) < v < -F(3,10**35)
    assert margin(F(3,8), F(3,4)) == F(45677,15154230)
    assert margin(F(3,4), F(9,14)) == F(1291,9917520)
    print("PASS exact cubic witness and both physical positivity margins")
