#!/usr/bin/env python3
"""Exact Bernstein replay of the improved arbitrary four-mark factor 28/43."""
import sympy as S
from four_neighbor_general_agent18 import cert

def main():
    s,u,p,q,t,z,v,x=S.symbols("s u p q t z v x")
    lam=S.Rational(43,15)
    B,A,C=1-u+q,1-s+p,2-3*s+4*p
    P1=S.Rational(5,4)*p*C*B-2*(lam*(s+u)*A*B-(1-p))
    P2=S.Rational(5,4)*v/4*C*B*(s*s+u*u)-2*(lam*(s+u)*A*B-(1-p)*(1-q))
    for j,(P,n) in enumerate([(P1,2),(P2,14)],1):
        P=S.factor(P.subs(q,u*u/4).subs(p,s*s*v/4).subs({s:t*z,u:t*(1-z)}))
        cert(P,(t,z,v),"cap"+str(j),n)
    Z=S.symbols("Z")
    P3=(1-lam*Z)*(3-Z)**2+(S.Rational(3,8)+S.Rational(5,8)*Z)*3*Z*(3-Z)+3*Z**2
    cert(P3,(Z,),"triple",4)
    M=1-q-lam*(u+x)*(1-x)*B
    P4=C*M-(lam*(s+u)*A*B-(1-p))
    P5=C*M*(s*s+u*u)-s*s*(lam*(s+u)*A*B-(1-p)*(1-q))
    for j,(P,n) in enumerate([(P4,5),(P5,20)]):
        P=S.factor(P.subs(q,u*u/4).subs(p,s*s*v*(1-v)).subs(x,s*v).subs({s:t*z,u:t*(1-z)}))
        if j: P=S.cancel(P/t**2)
        cert(P,(t,z,v),"badpair"+str(j+1),n)
    print("ALL PASS: five exact certificates, 45 terminal boxes")
if __name__=="__main__": main()
