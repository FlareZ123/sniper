#!/usr/bin/env python3
"""Exact replay of Markov optimal-predecessor separation and small minimax."""
from fractions import Fraction as F
from math import comb, factorial, ceil
from pathlib import Path
import subprocess, tempfile


def cat(k):
    return comb(2*k,k)//(k+1)


def M(k):
    return F(cat(k),k**(k-1))


def E1(k):
    m=k-1
    if k==8:
        return F(2,k)+sum(F(comb(2*d,d),k**d) for d in range(2,m))+M(k)*100
    return F(2,k)+F(6,k*(k-4))+M(k)*m*m*(3+F(k,8))

for k in (8,9):
    assert 2*E1(k)<1-F(2,factorial(k-1))
    print('analytic nonpredecessor gap at k=',k,':',float(1-F(2,factorial(k-1))-2*E1(k)))

expected={4:('1423','2143'),5:('21354','23145'),6:('341265','435126'),7:('2364517','3247561')}
src=Path(__file__).with_name('markov_optimal_agent19.cpp')
with tempfile.TemporaryDirectory() as tmp:
    exe=Path(tmp)/'cert'
    subprocess.run(['c++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
    for k in range(4,8):
        m=k-1;B=100;T=m*(B+1)-1;S=2**50
        error=ceil(F(T*(T+1),2)+S*M(k)*m*m*k*F(m,k)**B)
        z=subprocess.check_output([str(exe),str(k),str(T),str(error)],text=True).split()
        K,TT,E,reps,ut,ue,multi,mc=map(int,z[:8])
        assert (K,TT,E)==(k,T,error)
        assert reps==ut==factorial(k)//2 and ue+multi==reps and mc==1
        assert (z[8],z[9])==expected[k]
        l,ld,u,ud=map(int,z[10:]);assert F(l,ld)<=F(u,ud)
        print('k=',k,'reps=',reps,'unique edge=',ue,'parallel pair=',multi,'minimax=',z[8],z[9],float(F(l,ld)),float(F(u,ud)))
print('PASS: all pairs, exact optimal predecessor classes, small minimax')
