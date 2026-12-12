#!/usr/bin/env python3
"""Exact Euclid coefficients and shifted finite-difference experiment (A99)."""
from fractions import Fraction

def step(f, limit=None):
    n = 2*(len(f)-1) if limit is None else min(2*(len(f)-1), limit)
    g = [0]*(n+1)
    g[:min(len(f),len(g))] = f[:len(g)]
    for i in range(1,len(f)):
        for j in range(1,min(len(f),n-i+1)):
            g[i+j] += f[i]*f[j]
    return g

def main():
    f = [0,1]
    checks = 0
    for t in range(12):
        assert len(f) == 2**t+1 and f[-1] == f[1] == 1
        for j in range(2,len(f)-1):
            assert f[j]**2 > f[j-1]*f[j+1], (t,j)
            checks+=1
        if t!=11: f=step(f)
    print('strict LC positive-part comparisons:',checks)
    N=100
    gaps=[];f=[0,1]
    for t in range(2*N+10):
        a=(f+[0]*(N+2))[:N+2]
        gaps.append([a[j]**2-a[j-1]*a[j+1] for j in range(1,N+1)])
        f=step(f,N+1)
    count=0
    for j in range(2,N+1):
        v=[g[j-1] for g in gaps[j.bit_length()-1:]]
        for k in range(2*j):
            assert v[0]>=0,(j,k)
            count+=1
            v=[b-a for a,b in zip(v,v[1:])]
    print('nonnegative shifted finite differences:',count)
    p=Fraction(1); f=1
    for _ in range(6):
        p*=Fraction(2*f+1,2*(f+1)); f*=f+1
    lower=p*(1-Fraction(1,f))
    assert Fraction(57344999758,10**11)<lower<=p<Fraction(57344999759,10**11)
    print('modal fraction bracket:',float(lower),float(p))
if __name__=='__main__':main()
