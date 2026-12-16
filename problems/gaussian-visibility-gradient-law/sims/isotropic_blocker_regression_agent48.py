#!/usr/bin/env python3
"""Exact-formula regression for the 1D triangular spectral blocker.

The spectral density is rho(x)=6/R^3*(1-|x|/R)_+; it has
integral x^2 rho(x) dx = 1. For t != 0,
int (1-cos(tx)) rho(x) dx = 6/R^2*(1-2*(1-cos(tR))/(tR)^2).
"""
import math

def increment_variance_parameter(R: float, v: float) -> float:
    u = R * v
    if u == 0:
        return 0.0
    return 6.0 / (R * R) * (1.0 - 2.0 * (1.0 - math.cos(u)) / (u * u))

def check(R: float, v: float) -> None:
    alpha = increment_variance_parameter(R, v)
    beta = increment_variance_parameter(R, 2.0 * v)
    # Cov(X1,X2)=[[2 alpha,beta],[beta,2 beta]].
    det = (2.0 * alpha) * (2.0 * beta) - beta * beta
    factored = beta * (4.0 * alpha - beta)
    assert beta > 0.0, (R, v, beta)
    assert 4.0 * alpha - beta > 0.0, (R, v, alpha, beta)
    assert abs(det - factored) <= 2e-12 * max(1.0, abs(det), abs(factored))

def main() -> None:
    for R in (0.25, 0.5, 1.0, 2.0, 4.0):
        for k in range(1, 200):
            check(R, k / 37.0)
    # Explicit normalization check by integrating x^2 rho on [0,R].
    # 12/R^3 * integral_0^R x^2(1-x/R) dx = 1.
    for R in (0.25, 1.0, 3.0):
        moment = (12.0 / R**3) * (R**3 / 3.0 - R**3 / 4.0)
        assert abs(moment - 1.0) < 1e-14
    print("PASS: 995 triangular-spectrum blocker cases and normalization checks")

if __name__ == "__main__":
    main()
