#!/usr/bin/env python3
"""Exact Gaussian-integer certificates for two-block threshold; no floats.
Run next to ring-threshold-centers.tsv. Analytic bridges are in the manuscript.
"""
from math import comb, gcd
from pathlib import Path
from functools import reduce
D=10**14
E=10**6 # D times disk radius 10^-8
T=4*10**8 # inverse residual upper bound

def add(a,b): return a[0]+b[0],a[1]+b[1]
def neg(a): return -a[0],-a[1]
def sub(a,b): return add(a,neg(b))
def mul(a,b): return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def scale(a,s): return a[0]*s,a[1]*s
def rot(a): return -a[1],a[0]
def ns(a): return a[0]**2+a[1]**2
def powg(a,n):
    p=(1,0)
    while n:
        if n&1:p=mul(p,a)
        n//=2
        if n:a=mul(a,a)
    return p

def check(row):
    k,x,y,p,q=row; n=k-1; C=(x,y); Z=(p,q); U=sub(C,(D,0))
    assert x>D+E and y>E
    assert ns(C) >= (2*D+E)**2
    assert 64*ns(U) >= (n*D+8*E)**2
    xl=x-E; yl=y-E; xh=x+E; yh=y+E
    den=xl*xl+yl*yl-D*xh
    assert den>0 and yh*den+k*D*yh*xl<9*xl*den
    cp=powg(C,n-1); up=powg(U,n)
    uu=mul(up,U)
    r=add(scale(mul(cp,C),D),uu)
    d=sub(uu,scale(cp,n*D**2))
    assert T*T*ns(r)<D**2*ns(up)
    assert ns(d)>ns(uu)
    A=mul(Z,Z); B=sub(A,(D**2,0))
    assert 4*ns(Z)>=9*D**2 and ns(Z)<=(16*D)**2
    assert 64*ns(B)>=(n*D**2+264*E*D)**2
    ap=powg(A,n-1); bp=powg(B,n); bb=mul(bp,B)
    r=add(scale(mul(ap,A),D**2),mul(add(B,scale(rot(Z),D)),bp))
    d=add(scale(mul(Z,sub(bb,scale(ap,n*D**4))),2),scale(rot(bb),D))
    assert T*T*ns(r)<D**4*ns(bp)
    assert ns(d)>D**2*ns(bb)
    sep=ns(Z)-33*E*D
    assert sep>0 and sep*sep>D**2*ns(C)

def polyadd(a,b): return [x+y for x,y in zip(a+[0]*max(0,len(b)-len(a)),b+[0]*max(0,len(a)-len(b)))]
def polymul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): p[i+j]+=x*y
    return p

def schur(a,num,den):
    d=len(a)-1; a=[x*num**i*den**(d-i) for i,x in enumerate(a)]
    while len(a)>1:
        if abs(a[0])>=abs(a[-1]): return -1 if abs(a[0])>abs(a[-1]) else 0
        a=[a[-1]*a[i]-a[0]*a[-i-1] for i in range(1,len(a))]
        g=reduce(gcd,a);a=[x//g for x in a]
    return 1 if a[0] else 0

def small():
    for k,num,den in [(3,38,25),(4,49,25),(5,1179,500),(6,273,100)]:
        n=k-1; a=[0]*n+[1]; b=[comb(n,i)*(-1)**(n-i) for i in range(n+1)]
        u=[0]+polyadd(a,[0]+b);v=polyadd(b,[-x for x in a])
        p=polyadd(polymul(u,u),[0]+polymul(v,v))
        f=[comb(k,i)*(-1)**(k-i) for i in range(k+1)];f[k-1]+=1
        assert schur(p,num,den)==1 and schur(f,num,den)==-1
        print('small',k,num,den,'ring',p,'theta',f)
    for k,num,den in [(3,153,100),(4,79,40),(5,19,8),(6,11,4)]:
        n=k-1; a=[0]*n+[1]; b=[comb(n,i)*(-1)**(n-i) for i in range(n+1)]
        u=[0]+polyadd(a,[0]+b);v=polyadd(b,[-x for x in a])
        p=polyadd(polymul(polymul(u,u),u),[0]+polymul(polymul(v,v),v))
        f=[comb(k,i)*(-1)**(k-i) for i in range(k+1)];f[k-1]+=1
        assert schur(p,num,den)==-1 and schur(f,num,den)==1
        print('three blocks',k,num,den,'ring',p,'theta',f)

if __name__=='__main__':
    rows=[tuple(map(int,l.split())) for l in Path(__file__).with_name('ring-threshold-centers.tsv').read_text().splitlines() if not l.startswith('#')]
    assert [r[0] for r in rows]==list(range(7,512))
    small()
    for row in rows: check(row)
    print('PASS 505 exact pairs, 4 strict reverse comparisons, 4 three-block improvements')
