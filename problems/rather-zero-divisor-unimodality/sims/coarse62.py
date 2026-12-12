#!/usr/bin/env python3
"""The exact sufficient inequalities from Section 5 of full-proof-agent62.md."""
def coarse(n,p,k,T):
    X=n.bit_length();B=(T+X+1)//2+1;h=3*B
    J=(5*X+8*(T-2)+9)//10+X+4
    L=(5*J+3)//4
    A=8*p*p*T*B
    C=(k+1)**2*L*L
    G=8*p*(max(h,L)+2)**2
    return n>=max(A,C,G),max(A,C,G),(A,C,G,B,h,L)
