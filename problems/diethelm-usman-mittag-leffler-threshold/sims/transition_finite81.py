#!/usr/bin/env python3
"""Complete directed-MPFR rectangle certificate for finite even-negative strips.
Uses the exact positivity81 interval backend, without floating-point predicates.
"""
from positivity81 import I, ZERO, TWO, DOWN, Fraction
import sys
from math import comb, factorial

# General scaled coefficients at z=T^a*w; scale by n! (positive).
def coeff(a,s,k,n,scale,deriv=False):
    x=k*a-n+s
    shift=max(0,n+2-k)
    y=x+shift
    assert y.l>=TWO
    p=I(1); d=I(0)
    for j in range(shift):
        d=d*(x+j)+p
        p=p*(x+j)
    inv=scale/y.monotone('gamma')
    return p*inv, (d-p*y.digamma())*inv

def box(l,r): return I(I(l).l,I(r).h)
def horner(A,w):
    v=A[-1]
    for a in reversed(A[:-1]): v=v*w+a
    return v.l

# First omitted derivative magnitude after scaling by n!:
# for k>N, q=ak>=k, T^q/Gamma(q-n) decreasing in q
# if k-n-1>=T, using psi(x)>=log(x-1). Then
# |d_k|T^(ak)/n! <= 2k*T^k/((k-n-1)!*n!).
def degree(n,T):
    N=n+8
    while True:
        k=N+1
        tail=Fraction(4*k,factorial(k-n-1)*factorial(n))*T**k
        ratio=Fraction(k+1,k)*T/(k-n)
        if k-n-1>=T and ratio<=Fraction(1,2) and tail<Fraction(1,10**7):
            return N,tail
        N+=1

def check(a,s,n,T,N,tail,wl=Fraction(0),wr=Fraction(1),check_large=True):
    Z=(a*I(T).log()).exp()
    power=I(Fraction(1,factorial(n)))
    A=[];D=[]
    for k in range(N+1):
        c,d=coeff(a,s,k,n,power)
        A.append(c);D.append(d);power=power*Z
    # For all w>=1, polynomial in w-1 has positive first n coefficients.
    # k>=n coefficients are nonnegative by Gamma sign, so higher sums too.
    if check_large:
        for j in range(n):
            if sum((comb(k,j)*A[k] for k in range(j,N+1)),I(0)).l<=ZERO:
                return False,0,0,None
    # Split w only to modest depth before asking for narrower parameter cell.
    stack=[(wl,wr,0)]
    yes=0;maxd=0;worst=None
    while stack:
        l,r,d=stack.pop();w=box(l,r)
        f=horner(A,w)
        deriv=horner(D,w).bin('sub',I(tail).h,DOWN)
        v=max(f,deriv)
        if v>ZERO:
            yes+=1; maxd=max(maxd,d); worst=v if worst is None else min(worst,v)
            continue
        if d>=9: return False,0,0,None
        m=(l+r)/2
        stack.extend(((m,r,d+1),(l,m,d+1)))
    return True,yes,maxd,worst

def certify(m):
    n=2*m;T=Fraction(3*m,5);N,tail=degree(n,T)
    print('start',m,'T',T,'N',N,'tail',float(tail),flush=True)
    stack=[(Fraction(1),Fraction(2),Fraction(0),Fraction(m,m+1),0)]
    count=0; split=0; depthmax=0; worst=None;wc=0;wd=0
    while stack:
        l,r,b,t,d=stack.pop()
        good,num,dep,v=check(box(l,r),box(b,t),n,T,N,tail)
        if good:
            count+=1;depthmax=max(d,depthmax);wc+=num;wd=max(wd,dep)
            worst=v if worst is None else min(v,worst)
            continue
        if d>=32: raise AssertionError((m,l,r,b,t,d))
        split+=1
        if r-l>=t-b:
            u=(l+r)/2;stack.extend(((u,r,b,t,d+1),(l,u,b,t,d+1)))
        else:
            u=(b+t)/2;stack.extend(((l,r,u,t,d+1),(l,r,b,u,d+1)))
        if split%1000==0: print('progress',m,split,count,len(stack),flush=True)
    assert count==split+1
    print(f'm={m} PASS {count} parameter leaves, {wc} w leaves, depths {depthmax}/{wd}; normalized margin >= {worst.approx():.12g}',flush=True)

if __name__=='__main__':
    for m in map(int,sys.argv[1:]): certify(m)
