"""Exact powered domination-polynomial and ordinary gap certificate.
Optional NumPy diagnostics are not used in the analytic proof.
Run: python powered-spectrum-agent4.py [--diagnostic]
"""
from fractions import Fraction as F
from math import comb
import sys

def poly_add(a,b):
    n=max(len(a),len(b))
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(n)]

def poly_sum(L):
    a=[0]
    for b in L: a=poly_add(a,b)
    return a

def shift(a): return [0]+a

def path_polys(R,N):
    d=2*R+1
    S=[sum(1 for i in range(R+1) if 0<=k-i<=R)-1 for k in range(d)]
    P=[[1]]
    for n in range(1,N+1):
        a=shift(poly_sum(P[max(0,n-d):n]))
        if n<=d: a=poly_add(a,[0,S[n-1]])
        P.append(a)
    return P

def cycle_polys(R,N):
    d=2*R+1
    P=[[0] for _ in range(N+1)]
    for s in range(d):
        states=[[0] for _ in range(d)]
        states[s]=[1]
        for n in range(N+1):
            P[n]=poly_add(P[n],states[s])
            states=[shift(poly_sum(states))]+states[:-1]
    return P

def brute(R,n,cycle):
    mask=(1<<n)-1
    cover=[]
    for i in range(n):
        c=0
        for j in range(n):
            dist=abs(i-j)
            if cycle: dist=min(dist,n-dist)
            if dist<=R: c|=1<<j
        cover.append(c)
    dp=[0]*(1<<n)
    counts=[0]*(n+1)
    for s in range(1,1<<n):
        i=(s&-s).bit_length()-1
        dp[s]=dp[s^(1<<i)]|cover[i]
        if dp[s]==mask: counts[s.bit_count()]+=1
    return counts

def trim(p):
    p=list(p)
    while len(p)>1 and p[-1]==0: p.pop()
    return p

def exact():
    checks=0
    for R in range(1,7):
        N=12
        for cyc,P in [(False,path_polys(R,N)),(True,cycle_polys(R,N))]:
            for n in range(1,N+1):
                p=trim(P[n]); b=brute(R,n,cyc)
                assert p==b,(R,n,cyc,p,b)
                assert next(i for i,c in enumerate(p) if c)==(n+2*R)//(2*R+1)
                checks+=1
    print('exact powered-polynomial brute checks',checks)
    P=path_polys(1,12)
    signs=[]
    for n in range(4,13):
        p=[(-1)**(n+k)*a for k,a in enumerate(P[n])]
        f=[sum(p[k]*comb(k,j)*91**(k-j)*50**(n-k) for k in range(j,n+1)) for j in range(n+1)]
        signs.append(''.join('+' if x>0 else '-' if x<0 else '0' for x in f))
    assert signs==['+-+++','++++++','+++++++','-+++++++','-++++++++','++++++++++','+++++++++++','++++++++++++','-++++++++++++']
    assert sum((-1)**(12+k)*a*183**k*100**(12-k) for k,a in enumerate(P[12]))==238382586442668279430161
    assert [n for n in range(4,13) if sum(a*(-2)**k for k,a in enumerate(P[n]))==0]==[4,7,8]
    y=F(43,100); d=1+y+y*y; V=y*y+3-4/(y+2)
    assert (1+y)**3/d<F(91,50) and y**4*d**13>4*(1+V**2)
    print('independent R=1 gap certificate',signs)

def diagnostic():
    import numpy as np
    import cmath
    checks=0
    for d in range(3,22,2):
        M=d**d/(d+1)**(d+1)
        for v in [1e-4,0.01,0.1,1,100,-0.01*M,-0.5*M,-0.99*M,-1.01*M,-2*M,-100*M,-1000*M]:
            roots=list(np.roots([1,-1]+[0]*(d-1)+[-v]))
            roots.sort(key=abs,reverse=True)
            if v>0:
                assert abs(roots[0].imag)<1e-7 and roots[0].real>1
                assert abs(roots[1]-roots[2].conjugate())<1e-6
                assert abs(roots[2])>abs(roots[3])
            elif v>-M:
                assert all(abs(z.imag)<1e-6 and 0<z.real<1 for z in roots[:2])
                assert abs(roots[1])>abs(roots[2])
            else:
                assert abs(roots[0]-roots[1].conjugate())<1e-6
                assert abs(roots[1])>abs(roots[2])
                assert 0<abs(cmath.phase(roots[0]))<np.pi/(d+1)
            checks+=1
    print('floating diagnostic spectral geometry checks',checks)

if __name__=='__main__':
    exact()
    if '--diagnostic' in sys.argv: diagnostic()
