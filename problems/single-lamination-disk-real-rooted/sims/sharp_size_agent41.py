#!/usr/bin/env python3
"""Exact rational diagnostics for parity-sharp disk realization size."""
from fractions import Fraction as Q
from random import Random
from math import prod
from inverse_spectral_agent41 import add, scale, mul, squared_weights

def shear(A,B,c,old,new,side=Q(1)):
    if c=='B': return A,scale(add(scale(B,new),[Q(0)]+scale(A,side)),1/old)
    return scale(add(scale(A,new),scale(B,side)),1/old),B

def strip(word,x,initial=(Q(1),Q(1)),side=None):
    A,B=[initial[0]],[initial[1]]
    if side is None: side=[Q(1)]*len(word)
    for i,c in enumerate(word): A,B=shear(A,B,c,x[i],x[i+1],side[i])
    return A if word[-1]=='A' else B

def rho(P):
    d=len(P)-1; T=P[-2]/P[-1]; Lambda=P[0]/P[-1]
    return Lambda/T**d

def lower(P,d):
    assert len(P)==d+1 and all(t>0 for t in P)
    assert P[0]**4 >= rho(P)**(d+2)

def odd_realize(P):
    d=len(P)-1; assert d%2
    u=squared_weights(P); m=2*d-1
    x=[Q(1),u[0]]
    for i in range(2,m+1): x.append(u[i-1]/x[i-2])
    S=prod(x[i]/x[i-1] for i in range(1,m+1,2))
    x[0]=S/P[0]
    for i in range(2,m+1): x[i]=u[i-1]/x[i-2]
    assert strip('BA'*(d-1)+'B',x)==P
    return x

def main():
    rng=Random(410786); cases=0; odd=0
    R=lambda: Q(rng.randint(1,20),rng.randint(1,20))
    for d in range(2,13,2):
        word='BA'*(d-1)+'B'; m=len(word)
        for _ in range(80):
            x=[R() for _ in range(m)]+[Q(1)]
            lower(strip(word,x),d); cases+=1
            for k in range(m+3):
                y=x.copy(); A=B=Q(1); ell=[Q(1)]*m
                if k==0:A=R()
                elif k==1:B=R()
                elif k==2:y[-1]=R()
                else:ell[k-3]=R()
                lower(strip(word,y,(A,B),ell),d); cases+=1
            y=[R() for _ in range(m+1)]+[Q(1)]
            for k in range(m):
                w=word[:k]+word[k]+word[k:]
                lower(strip(w,y),d); cases+=1
            lower(strip('A'+word,y),d); cases+=1
            lower(strip(word+'A',y),d); cases+=1
            v=R(); lower(strip(word,x,(Q(1),(1+x[0])/v)),d); cases+=1
            v=R(); A=B=[Q(1)]
            for i,c in enumerate(word[:-1]): A,B=shear(A,B,c,x[i],x[i+1])
            new=scale(add(B,[Q(0)]+scale(A,v)),1/x[-2])
            P=scale(add(B,new),1/v)
            lower(P,d); cases+=1
    for d in range(1,14,2):
        for _ in range(20):
            P=[R()]
            for lam in rng.sample(range(1,200),d): P=mul(P,[Q(1),Q(1,lam)])
            odd_realize(P); odd+=1
    print(f'PASS: {cases} exact parity-size lower-bound strip checks; {odd} exact odd-degree one-ear inverse realizations')
if __name__=='__main__':main()
