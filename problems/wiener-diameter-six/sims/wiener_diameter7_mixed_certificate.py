#!/usr/bin/env python3
"""Parametric linear certificate: no mixed branches for n>=600;
all branch counts then belong to {floor(sqrt(n/6)), floor(sqrt(n/6))+1}.
No numerical optimization or floating point. See companion proof.
"""
from itertools import product
from fractions import Fraction

def linear(f):
    z=f(10,0); A=f(11,0)-z; B=f(10,1)-z
    return A,B,z-10*A

def feasible(lines, min_k=10):
    """Real feasibility of A*k+B*b+C>=0 by eliminating b."""
    L=[(a,b,c) for a,b,c in lines if b>0]
    U=[(a,b,c) for a,b,c in lines if b<0]
    lo=Fraction(min_k); hi=None
    def tighten(a,c):
        nonlocal lo,hi
        if a==0:return c>=0
        z=Fraction(-c,a)
        if a>0:lo=max(lo,z)
        else:hi=z if hi is None else min(hi,z)
        return hi is None or lo<=hi
    for a,b,c in lines:
        if b==0 and not tighten(a,c):return None
    for a,b,c in L:
        for A,B,C in U:
            if not tighten(b*A-B*a,b*C-B*c):return None
    return lo,hi

def common(k,b,a):return 72*k**3+(36*a-12)*k*k+36*k*b

def dual_line(a,e,i,q,I,Q,j,J):
    # p=k+i, P=k+I; type-1 marginal slopes 12k+4j,12k+4J.
    def intercept(k,b,i,q,j):
        n=6*k*k+2*a*k+2*b+e
        s=3*k+j; lam=4*s
        I1=3*n-1-2*s*(s+1)
        z=(lam-1)//3
        if z%2 and 3*z+1>lam-1:z-=1
        t=z+1 # z>=4 in the entire k>=10 domain
        I2=t*t+4*n-3+((t-1)**2+1)//2-lam*t
        return (k+i)*I1+q*I2
    def f(k,b):
        m0=3*k*k+a*k+b-1; L=12*k+4*j; R=12*k+4*J
        return (L+R)*m0+R*e+intercept(k,b,i,q,j)+intercept(k,b,I,Q,J)-((L-R-e)**2//4)-common(k,b,a)
    return linear(f)

def pure_pieces(a,e):
    # m0=floor((n-2)/2); choose a feasible pure benchmark.
    domain=[(0,1,0),(1,-1,-1)] # 0<=b<=k-1
    if a==6:domain.append((0,-2,5-e))
    c=(2*(a-3),2,e)
    for i,I,d,reg in [(0,0,0,[(-c[0],-2,-8-e)]),(0,1,-4,[(c[0],2,e+7),(-c[0],-2,15-e)]),(1,1,0,[(c[0],2,e-16)])]:
        if feasible(domain+reg) is None:continue
        for j,J in product(range(a-3*i-1,a-3*i+2),range(a-3*I-1,a-3*I+2)):
            # r=m-(k+i)(3k+j), similarly right. 0<=r<=p.
            l=(a-j-3*i,1,d-1-i*j)
            r=(a-J-3*I,1,e-d-1-I*J)
            ls=domain+reg+[l,(1-l[0],-1,i-l[2]),r,(1-r[0],-1,I-r[2])]
            if feasible(ls) is None:continue
            def f(k,b):
                n=6*k*k+2*a*k+2*b+e
                s=3*k+j; t=3*k+J
                m0=3*k*k+a*k+b-1
                return (k+i)*(2*s*s-2*s+3*n-1)+4*s*(m0+d-(k+i)*s)+(k+I)*(2*t*t-2*t+3*n-1)+4*t*(m0+e-d-(k+I)*t)+d*d-e*d-common(k,b,a)
            yield ls,linear(f),(i,I,d,j,J)

def certificate():
    cases=0;bad=[];pieces=0
    for a,e in product(range(7),range(2)):
        P=list(pure_pieces(a,e));pieces+=len(P)
        for q,Q in [(0,1),(0,2),(1,1),(0,0)]:
            for i,I in product(range(-6,4),repeat=2):
                if q==Q and i>I:continue
                if q==Q==0 and i in (0,1) and I in (0,1):continue
                dl=[dual_line(a,e,i,q,I,Q,j,J) for j,J in product(range(a-3*i-4*q-1,a-3*i-4*q+2),range(a-3*I-4*Q-1,a-3*I-4*Q+2))]
                for ls,pure,desc in P:
                    # If a mixed configuration is at most the pure benchmark,
                    # every one of its nine dual lower bounds must be <= pure.
                    lines=ls+[tuple(x-y for x,y in zip(pure,L)) for L in dl]
                    cases+=1
                    z=feasible(lines)
                    if z is not None:bad.append((a,e,i,q,I,Q,desc,z))
    print('pieces',pieces,'cases',cases,'nonempty',len(bad))
    for x in bad[:20]:print(x)
    return bad

if __name__=='__main__':
    assert not certificate()
