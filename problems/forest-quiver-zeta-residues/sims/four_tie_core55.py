#!/usr/bin/env python3
"""Exact lower-layer subset test for four-way ties, 122 <= A <= 181.

F_41[Z]/Phi_11(Z), Phi_11=1+Z+...+Z^10. All 2^15 subsets
of nonscalar multiples of 11 up to 180 are checked, preserving masks.
No numerical arithmetic. The upper-layer reduction is a separate lemma.
"""
from itertools import product
from collections import defaultdict
P=41
D=10
ONE=(1,)+(0,)*(D-1)
ZERO=(0,)*D
def add(a,b): return tuple((x+y)%P for x,y in zip(a,b))
def mul(a,b):
    z=[0]*11
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: z[(i+j)%11]+=x*y
    return tuple((z[i]-z[10])%P for i in range(D))
def scale(a,c): return tuple(x*c%P for x in a)
def monomial(r,b=1):
    r%=11
    return tuple((b if i==r else 0)%P for i in range(D)) if r<10 else ((-b%P),)*D
def power(a,k):
    out=ONE
    while k:
        if k&1: out=mul(out,a)
        a=mul(a,a); k//=2
    return out

def inv(a):
    assert a!=ZERO
    b=power(a,P**D-2)
    assert mul(a,b)==ONE
    return b

def ratio_exp(t):
    assert t%11==0
    u=monomial(t//11,pow(20,t,P))
    a,b=add(ONE,u),add(ONE,scale(u,-1))
    v=mul(a,inv(b))
    assert mul(v,b)==a and v!=ZERO
    return v

def ratio(s): return ratio_exp(1089-s)

def main():
    assert pow(41,10,11)==1 and pow(41,5,11)!=1 and pow(41,2,11)!=1
    assert pow(20,20,P)==1 and pow(20,10,P)!=1 and pow(20,4,P)!=1
    assert ratio(121)==scale(ONE,24)
    assert ratio_exp(726)==scale(ONE,16)
    assert ratio_exp(1694)==scale(ONE,25)
    prefixes=[s for s in range(11,181,11) if s!=121]
    assert len(prefixes)==15
    factors=[ratio(s) for s in prefixes]
    states=[(ONE,())]
    for s,f in zip(prefixes,factors):
        states += [(mul(v,f),ss+(s,)) for v,ss in states]
    assert len(states)==2**15
    lookup=defaultdict(list)
    for v,ss in states:
        lookup[v].append(ss)
    for A in range(122,182):
        matches=[]
        # n=0: coincident attachments. Otherwise the tied maximum region
        # contains n arms, with n=3 possible only for A<=161.
        for n,e in product([0,2,3],range(2)):
            if n==3 and A>161:
                continue
            scalar={0:1,2:16,3:25}[n]
            target=scale(ONE,(-1 if n else 1)*pow(scalar*pow(24,e,P)%P,-1,P)%P)
            if A%11==0:
                target=mul(target,inv(ratio_exp(-A)))
            for ss in lookup[target]:
                if not ss or ss[-1]<A:
                    matches.append((n,e,ss))
        expected=[(0,0,(A-121,))] if A%11==0 else [(0,0,())]
        print(A, 'matches:',matches)
        assert matches==expected, (A,matches,expected)
    print('PASS: 60 masses; 32768 distinct lower masks; 320 target rows')
if __name__=='__main__': main()
