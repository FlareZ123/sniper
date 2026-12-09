#!/usr/bin/env python3
"""Exact parameter certificate for Agent 47's non-round construction.

Uses the four-defect identity proved in nonround-head-improvement-agent47.md,
Git blob 0140eabb7b089becd36e413b29fc7295ba12c26f. Construction credit: Agent 47.
Agent 6 contributes the stronger rational parameters and their certificate.
"""
from fractions import Fraction as F
import json


def main():
    c, rho, beta, x = F(3517, 1000), F(48761, 25000), F(18913, 25000), F(3851, 10000)
    head = (beta*beta-2*beta*rho, 3*beta*rho-beta*beta,
            (3*rho*rho-2*beta*rho+beta*beta)/2, -rho*rho)
    core = (2*c, -c, -c, 2*c)
    capacity = (F(7, 2)+3*x, F(1, 2)-x+F(3, 2)*x*x, F(1), 4-2*x)
    slack = tuple(k-q-p for k,q,p in zip(capacity,head,core))
    expected = (F(44517,625000000), F(34919,1000000000),
                F(38327,625000000), F(10121,625000000))
    assert slack == expected and min(slack)>0
    assert c>F(351,100)>F(7,2)

    # h=H*k, R=R*k, a=A*k, u=U*k, T=T2*k^2.
    H,R,A,U,T2 = map(F,(50000,97522,37826,19255,8792500000))
    assert (R/H,A/H,U/H,T2/(H*H)) == (rho,beta,x,c)
    assert 0<A<R and 0<=U<=H
    # Each tuple is (quadratic, linear, constant), derived algebraically.
    polynomials = (
        (A*A-2*A*R+2*T2-F(7,2)*H*H-3*H*U, 2*R-A-H/2-U, F(-1)),
        (-A*A+3*A*R-T2-U*U-(H-U)*(H-U)/2, -R+A-(H-U)/2, F(0)),
        ((3*R*R-2*A*R+A*A)/2-T2-H*H, (R-A)/2-U, F(0)),
        (-R*R+2*T2-4*H*H+2*H*U, R-H+2*U, F(0)),
    )
    wanted = ((F(-178068),F(112963),F(-1)),
              (F(-174595,2),F(-150137,2),F(0)),
              (F(-153308),F(10593),F(0)),
              (F(-40484),F(86032),F(0)))
    assert polynomials == wanted
    assert tuple(-s*H*H for s in slack) == tuple(q for q,l,b in polynomials)
    # For every integer k>=3: q*k^2+l*k+b <= (3*q+l)*k+b <0.
    for q,l,b in polynomials:
        assert q<0 and 3*q+l<0 and b<=0
    assert 3*T2 == 26377500000
    assert 3*R+4*H+2*U == 531076
    print(json.dumps({
        'source_proof_blob':'0140eabb7b089becd36e413b29fc7295ba12c26f',
        'c':str(c), 'upper_squared':str(1/c),
        'rational_slacks':[str(s) for s in slack],
        'polynomial_coefficients':[[str(v) for v in p] for p in polynomials],
        'universal_integer_family':'all integers k>=3',
        'status':'PASS'
    },indent=2))


if __name__=='__main__':
    main()
