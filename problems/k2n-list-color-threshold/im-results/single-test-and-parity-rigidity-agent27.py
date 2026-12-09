#!/usr/bin/env python3
"""Exact witnesses for the first-failure localization, Agent 27.
No floating point arithmetic; proved effective range k>=21 uses the pinned
Agent 20 finite theorem. Small-k witness comparisons alone are not lower bounds.
"""
from itertools import product
from fractions import Fraction
import argparse

def first_even_below(k):
    m=k-1; a=m*m-1; b=m*m
    def below(j):
        n=2*j
        return 16*pow(a,n)>=pow(b,n)
    lo,hi=0,2*m*m
    while below(hi): hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if below(mid): lo=mid
        else: hi=mid
    return 2*lo

def even_deficit(k,n):
    assert k>=3 and n>=2 and n%2==0
    m=k-1; j=n//4; a=m*m-1
    p=m**n; r=(m-1)**n
    z0=a**j*m**(n-2*j)
    j1=(n+2)//4
    z1=a**j1*m**(n-2*j1)
    return 2*(z0+z1)+4*(k-2)*(m-1)**(n//2)*m**(n//2)-2*p-(4*k-6)*r

def odd_deficit(k,n):
    assert k>=3 and n>=3 and n%2==1
    m=k-1; t=(n-1)//2; a=m*m-1
    j0=(t-1)//2; j1=t-1-j0
    def r(s): return (m-1)**s*m**(n-s)
    x=(2*m*m-m-1)*sum(a**j*m**(n-2-2*j) for j in (j0,j1))
    mixed=(k-3)*(3*r(t+1)+r(t))+(m+1)*r(t+1)//m+r(t-1)+2*r(t)
    return m**(n-1)-2*m**n+x+mixed+2*(k-3)*(m-1)**(n-1)-(4*k-6)*(m-1)**n

def witness(k,n):
    # Common 0..k-3; exclusive a0,a1,b0,b1. Return omitted sets and multiplicities.
    a0,a1,b0,b1=range(k-2,k+2)
    t=n//2
    if n%2==0:
        j=t//2; l=t-j
        return [((a0,b0),j),((a1,b1),j),((a0,b1),l),((a1,b0),l)]
    j=(t-1)//2; l=t-1-j
    # Extra split types both omit a1; lone common-omission leaf omits a0.
    return [((a0,b0),j),((a1,b1),j+1),((a0,b1),l),((a1,b0),l+1),((0,a0),1)]

def direct_deficit(k,n):
    c=tuple(range(k-2)); a0,a1,b0,b1=range(k-2,k+2)
    A=c+(a0,a1); B=c+(b0,b1)
    leaves=witness(k,n)
    assert sum(mult for _,mult in leaves)==n
    total=0
    for a,b in product(A,B):
        s={a,b}; p=1
        for O,mult in leaves:
            p*=pow(k-len(s-set(O)),mult)
        total+=p
    return total-k*(k-1)**n-k*(k-1)*(k-2)**n

def candidate(k):
    e=first_even_below(k)
    for n in (e+1,e+2,e+3):
        f=odd_deficit(k,n) if n%2 else even_deficit(k,n)
        if f<0: return e,n
    return e,None

def check_identity(k,n):
    q=Fraction(1,k-1); rho=1-q; p=1-q*q; s=k-2
    t=n//2; j=t//2
    V=2*(p**(t//2)+p**((t+1)//2))
    W=(p+rho)*(p**((t-1)//2)+p**(t//2))
    alpha=1-q/2
    delta=q**3*p**j/(1+q) if t%2==0 else q**3*p**j
    assert alpha*V-W==delta
    D0=V-2+2*s*(rho**t+rho**(t+1))-(4*k-6)*rho**n
    D1=Fraction(odd_deficit(k,n),(k-1)**n)
    assert D1-alpha*D0==-delta+(1+q-q*q)*rho**(t-1)-q*(1+q)*rho**(2*t)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-k',type=int,default=80)
    args=ap.parse_args()
    count=0
    for k in range(3,21):
        for n in range(2,81):
            f=odd_deficit(k,n) if n%2 else even_deficit(k,n)
            assert f==direct_deficit(k,n),(k,n)
            count+=1
    print('Direct conditional-count checks:',count)
    count=0
    for k in range(3,21):
        for n in range(3,82,2):
            check_identity(k,n); count+=1
    print('Exact dominance identity checks:',count)
    bins={1:[],2:[],3:[],None:[]}
    for k in range(3,args.max_k+1):
        e,n=candidate(k)
        if k>=21: assert n is not None
        bins[None if n is None else n-e].append(k)
    for off,ks in bins.items(): print('offset',off,'count',len(ks),'k',ks)
    print('These are exact witness comparisons, not exhaustive verification of the lower bound for small k.')

if __name__=='__main__': main()
