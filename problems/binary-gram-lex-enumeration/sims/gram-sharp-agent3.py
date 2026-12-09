#!/usr/bin/env python3
"""Check explicit sharp-denominator characters, not the author's automaton."""
from collections import defaultdict
from fractions import Fraction
from math import factorial
def mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):out[i+j]+=a*b
    return out
def divide(p,v):
    a=[p[0]]
    for x in p[1:]:a.append(x+v*a[-1])
    return a[:-1] if a[-1]==0 else None
def poly_value(p,z):
    r=0
    for a in reversed(p):r=r*z+a
    return r
def denom(m):
    vals={}
    for k in range(1,m+1):
        r=min(m,2*k)-k
        vals[2**k]=r+1
        if r:vals[-2**k]=r
    D=[1]
    for v,e in vals.items():
        for _ in range(e):D=mul(D,[1,-v])
    return vals,D
def q_construct(m,k,negative):
    r=min(k,m-k);s=max(0,m-2*k)
    pairs=[];lin=[]
    if not negative:
        for i in range(r):
            a,b=2*i,2*i+1
            if s and i==r-1:a,b=b,a
            pairs.append((a,b,False))
        if s:lin.extend([2*k-1,m-1])
    else:
        assert r>=1
        pairs.append((0,s+1,True))
        if s:lin.extend([1,s+1])
        for i in range(1,r):pairs.append((s+2*i,s+2*i+1,False))
    def q(x):
        z=0
        for a,b,n in pairs:
            u,v=x>>a&1,x>>b&1
            z^=u^v^(u&v) if n else u^(u&v)
        for j in lin:z^=x>>j&1
        return z
    return q
def weighted_chain_numerator(m,q):
    vals,D=denom(m);full=(1<<(m-1))-1
    tr=[defaultdict(int) for _ in range(full+1)]
    for B in range(full+1):
        for x in range(1<<m):
            C=B
            for i in range(m-1):
                if B>>i&1:continue
                a,b=x>>i&1,x>>(i+1)&1
                if a>b:break
                if a<b:C|=1<<i
            else:tr[B][C]+=(-1)**q(x)
    hist=defaultdict(int)
    def visit(B,e,fs,w):
        v=tr[B][B];fs=tuple(sorted(fs+((v,) if v else ())))
        if B==full:hist[e,fs]+=w;return
        for C,t in tr[B].items():
            if C!=B and t:visit(C,e+1,fs,w*t)
    visit(0,0,(),1)
    P=[0]*(len(D)+m-1)
    for (e,fs),w in hist.items():
        if not w:continue
        Q=D
        for v in fs:
            Q=divide(Q,v);assert Q is not None
        for j,x in enumerate(Q):P[e+j]+=w*x
    return P,D,vals
def b(k):
    p=k-1
    return sum((Fraction(sum((-1)**w.bit_count()*w**p for w in range(1<<L)),2**(k*L)) for L in range(k)),Fraction())/ (2*factorial(p))
def check():
    for m in range(1,9):
        for k in range(1,m+1):
            r=min(k,m-k);s=max(0,m-2*k)
            for neg in [False,True] if r else [False]:
                v=(-1 if neg else 1)*2**k;e=r if neg else r+1
                P,D,vals=weighted_chain_numerator(m,q_construct(m,k,neg))
                assert vals[v]==e
                Q=D
                for _ in range(e):Q=divide(Q,v);assert Q is not None
                z=Fraction(1,v)
                leading=poly_value(P,z)/poly_value(Q,z)
                if neg:expected=b(k)*Fraction(factorial(r-1),2**(r-1))*(-1)**s
                else:expected=Fraction(factorial(r),2**r*factorial(k))*(-1)**(s+1 if s else 0)
                assert leading==expected and leading!=0,(m,k,neg,leading,expected)
        print('m',m,'all universal poles attained with exact leading Laurent coefficient',flush=True)
    print('negative prefix coefficients:',[str(b(k)) for k in range(1,15)])
if __name__=='__main__':check()
