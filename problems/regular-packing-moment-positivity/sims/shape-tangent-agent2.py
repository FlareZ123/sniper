#!/usr/bin/env python3
"""Exact replay for shape-tangent-agent2.md; Python 3 + SymPy, GMP C++ compiler.
Compile:
  g++ -O3 -std=c++17 pack_horizontal_agent2.cpp -o /tmp/pack_horizontal_agent2 -lgmpxx -lgmp
Run:
  python3 shape-tangent-agent2.py /tmp/pack_horizontal_agent2
Optional --scan executes the 115-vector integer Hausdorff scan.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial
import subprocess, sys
import sympy as sp

def tangent(a,c,N):
    d=[F(0) for _ in range(N+1)]
    for l in range(a*(N+2)+1):
        for m in range(c*(N+2)+1):
            k=(l+a-1)//a+(m+c-1)//c
            if 2 <= k <= N+2:
                d[k-2]+=F(comb(l+m,l),l+m)
    return d

def direct(a,b,c,r):
    """Independent paired ballot transfer, valid also for rational b."""
    if r==0: return F(1)
    k=r-1
    @lru_cache(None)
    def W(l,m):
        t=F(1)
        for i in range(l+m): t*=b+i
        return t/F(factorial(l)*factorial(m))
    def boundary(x,a):
        return sum((W(l,0) for l in range(x+a+1)),F(0))
    p={(x,0):boundary(x,a) for x in range(a*k+1)}
    for j in range(k):
        q={}
        for (x,y),v in p.items():
            for X in range(max(0,x-a),a*(k-j-1)+1):
                for Y in range(y+c+1):
                    q[X,Y]=q.get((X,Y),0)+v*W(X-x+a,y+c-Y)
        p=q
    return sum((v*boundary(y,c) for (x,y),v in p.items()),F(0))

def moments(exe,a,b,c,R):
    if b==0: return [1]*(R+1)
    out=subprocess.check_output([exe,str(a),str(b),str(c),str(R),"moments"],text=True)
    assert out.startswith("PASS ")
    return [int(line.split()[1]) for line in out.splitlines()[1:]]

b=sp.Symbol("b")
def interp(v):
    res=sp.Poly(0,b,domain=sp.QQ); basis=sp.Poly(1,b,domain=sp.QQ)
    v=list(v)
    for k in range(len(v)):
        res+=v[0]*basis
        v=[v[i+1]-v[i] for i in range(len(v)-1)]
        basis=sp.Poly(basis*sp.Poly(b-k,b)/(k+1),b,domain=sp.QQ)
    return res

def detpoly(m):
    m=[list(row) for row in m]; n=len(m)
    prev=sp.Poly(1,b,domain=sp.QQ)
    for k in range(n-1):
        pivot=m[k][k]
        assert not pivot.is_zero
        for i in range(k+1,n):
            for j in range(k+1,n):
                m[i][j]=(pivot*m[i][j]-m[i][k]*m[k][j]).exquo(prev)
        prev=pivot
    return m[-1][-1]

def main(exe):
    ncheck=0
    for a in range(1,4):
        for c in range(1,a+1):
            for B in range(1,4):
                M=moments(exe,a,B,c,4)
                for r in range(5):
                    assert direct(a,F(B),c,r)==M[r]
                    ncheck+=1
    print("PASS independent paired/integer transfer:",ncheck)
    d=tangent(5,5,3)
    assert d[3]-50*d[2]+625*d[1]==F(-320725458278417,6692786100)
    M=[direct(5,F(1,10000),5,r) for r in range(6)]
    w=sum(v*m for v,m in zip([0,625,-1300,726,-52,1],M))
    assert F(-352,100)<w<F(-351,100)
    print("PASS exact real-shape witness: -3.52 < L[x(x-1)^2(x-25)^2] < -3.51")
    for r,t in enumerate(tangent(2,2,20)):
        assert t==F(4**(r+1),r+2)+F(4**r,r+1)+F(2**(2*r+3),2*r+3)
    print("PASS 21 symmetric small-tangent moment identities")
    R=16
    values=[moments(exe,1,B,1,R) for B in range(2*R+1)]
    p=[interp([v[r] for v in values[:2*r+1]]) for r in range(R+1)]
    count=0; coeffs=0
    for k in range(2,R//2+2):
        for s in range(R-2*(k-1)+1):
            d=detpoly([[p[s+i+j] for j in range(k)] for i in range(k)])
            assert not d.is_zero and all(c>=0 for c in d.all_coeffs())
            count+=1; coeffs+=len(d.all_coeffs())
    assert (count,coeffs)==(64,4352)
    print("PASS central real-shape Hankel polynomial coefficients:",count,coeffs)
    if "--scan" in sys.argv:
        total=cases=0
        for a in range(1,8):
            for c in range(1,a+1):
                if a==c==1: continue
                for B in range(1,6):
                    if B+c>8: continue
                    N=220 if B+c<=4 else 160
                    out=subprocess.check_output([exe,str(a),str(B),str(c),str(N)],text=True)
                    assert out.startswith("PASS "),out
                    print(out.strip(),flush=True)
                    cases+=1; total+=(N+1)*(N+2)//2
        assert (cases,total)==(115,1901865)
        print("PASS compact integer scan:",cases,total)
if __name__=="__main__":
    main(sys.argv[1] if len(sys.argv)>1 else "/tmp/pack_horizontal_agent2")
