#!/usr/bin/env python3
"""Independent exact arithmetic replay of the finite and analytic boundaries.
Requires Python 3 and a C++17 compiler; uses only the standard library.
"""
from fractions import Fraction as F
from math import comb, factorial
from pathlib import Path
import subprocess, tempfile


def cat(k):
    return comb(2*k, k)//(k+1)


def M(k):
    return F(cat(k), k**(k-1))


def mix_crude(k):
    m=k-1
    return m*m*(3+F(k,8))


def mix_exact(k,B=100):
    m=k-1; q=F(m,k)
    a=[F(1)]*m
    total=F(0)
    for _ in range(m*B):
        total+=min(1,sum(a))
        a=a[1:]+[sum(a)/k]
    return total + m*m*k*q**B


def generic(k):
    return 1-F(4,k)-F(12,k*(k-4))-2*M(k)*mix_crude(k)


def alt(k):
    m=k-1
    return F(1,k*k)-2*F(comb(2*m-2,m-1),k**(m-1))-2*M(k)*mix_crude(k)

assert generic(9)>0
assert alt(11)>0
k=8;m=k-1
v=1-F(4,k)-2*sum(F(comb(2*d,d),k**d) for d in range(2,m))-2*M(k)*100
assert mix_exact(k)<100 and v>0
print('analytic exact boundaries: generic k=9',float(generic(9)), 'generic k=8',float(v), 'alternating k=11',float(alt(11)))

src=Path(__file__).with_name('markov_rotation_agent19.cpp')
with tempfile.TemporaryDirectory() as tmp:
    exe=Path(tmp)/'cert'
    subprocess.run(['c++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
    for k in (4,5,6,7,9):
        m=k-1;B=100;T=m*(B+1)-1
        line=subprocess.check_output([str(exe),str(k),str(T)],text=True).strip()
        print(line)
        z=line.split(); K,TT,n,r,ties,positive,lo,S=map(int,z[:8])
        assert (K,TT,n)==(k,T,factorial(m)) and S==2**50
        if k==9:
            assert (r,ties,positive)==(1,0,1)
        else:
            assert (r,ties,positive)==(factorial(k)//2,1,factorial(k)//2-1)
        error=F(2*T*(T+1),S)+2*M(k)*m*m*k*F(m,k)**B
        assert F(lo,S)>error, (line,error)
        print('  rigorous lower bound on nonzero g:',float(F(lo,S)-error))
print('PASS: all finite boundaries and analytic scalar inequalities')
