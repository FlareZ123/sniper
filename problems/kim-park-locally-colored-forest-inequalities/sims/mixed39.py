#!/usr/bin/env python3
"""Exact signed tree/forest checks and reproducible Lean table source."""
from fractions import Fraction as Q
from math import comb, factorial
from pathlib import Path
import argparse

def signed(N):
    f=[1]+[0]*N;t=[0]*(N+1)
    for n in range(1,N+1):
        num=sum(f[j]*f[n-1-j] for j in range(n))+(f[(n-1)//2] if n%2 else 0)
        assert num%2==0
        t[n]=num//2
        for i in range(N,n-1,-1):
            f[i]+=sum(f[i-n*k]*comb(t[n]+k-1,k) for k in range(1,i//n+1))
    return f,t

def tree(vals,lo=0,hi=None):
    if hi is None: hi=len(vals)-1
    if lo==hi:return str(vals[lo])
    mid=(lo+hi)//2
    return f'(if n <= {mid} then {tree(vals,lo,mid)} else {tree(vals,mid+1,hi)})'

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--lean-out',type=Path);ap.add_argument('--template',type=Path,default=Path(__file__).with_name('Data39.template'));args=ap.parse_args()
    f,t=signed(301)
    d=[0]+[sum(j*t[j] for j in range(1,i+1) if i%j==0) for i in range(1,302)]
    assert f[:11]==[1,1,2,5,13,37,111,345,1105,3624,12099]
    assert t[:11]==[0,1,1,3,7,21,60,189,595,1948,6455]
    for n in range(1,302):
        assert 2*t[n]==sum(f[j]*f[n-1-j] for j in range(n))+(f[(n-1)//2] if n%2 else 0)
        assert n*f[n]==sum(f[n-k]*d[k] for k in range(1,n+1))
    assert all(f[n-1]*f[n+1]>f[n]**2 for n in range(1,300))
    assert [(n,t[n-1]*t[n+1]-t[n]**2) for n in range(2,300) if t[n-1]*t[n+1]<=t[n]**2]==[(3,-2),(5,-21),(7,-21)]
    assert [(n,t[n+2]*f[n]-t[n+1]*f[n+1]) for n in range(300) if t[n+2]*f[n]<=t[n+1]*f[n+1]]==[(0,0),(2,-1)]
    assert [(n,f[n+1]*t[n]-f[n]*t[n+1]) for n in range(1,301) if f[n+1]*t[n]<=f[n]*t[n+1]]==[(2,-1),(4,-14),(6,-279)]
    R=Q(1,3);z=4*R*R;S=z**7/(1-z);L=S*(7+z/(1-z))
    B=sum((2*n+1)*f[n]*R**(2*n+1) for n in range(7))+2*sum(n*t[n]*R**(2*n)/(1-R**n) for n in range(1,7))+R*(2*L+S)/4+L/(2*(1-R**7))
    assert B==Q(465990040533833,479692849360725)<Q(972,1000)
    r=Q(257,1000)
    g0=r*sum(f[i]*r**(2*i) for i in range(7))+2*sum(Q(t[i],j)*r**(i*j) for i in range(1,7) for j in range(2,7))
    assert r*sum((1+g0)**k/factorial(k) for k in range(6))>1
    x=Q(1,4);J=6;z=4*x*x
    G=x*sum(f[i]*x**(2*i) for i in range(J+1))+sum(t[i]*x**(2*i)/(1-x**i) for i in range(1,J+1))+x*z**(J+1)/(4*(1-z))+z**(J+1)/(4*(1-z)*(1-x**(J+1)))
    assert G==Q(3100118948109845513,8699800030921359360)<Q(3,8)
    a=Q(11,8)
    assert sum(a**k/factorial(k) for k in range(9))+a**9/factorial(9)/(1-a/10)<4
    assert Q(1000,257)>Q(19,10)**2
    assert max(Q(f[i],t[i]) for i in range(3,7))<Q(19,10)
    assert 2**36*200**5*771**200<1000**200
    assert 771*201**5<1000*200**5
    assert 800*4096*16*2<2**27 and 800*4096*16*12<2**30
    print('PASS: 597 original signs, 600 mixed comparisons, exact recurrences, radius and tail constants')
    if args.lean_out:
        src=args.template.read_text()
        for name,vals in [('FT',f),('TT',t),('DT',d)]:
            src=src.replace('@@'+name+'@@', tree(vals[:202]))
        args.lean_out.write_text(src)
if __name__=='__main__':main()
