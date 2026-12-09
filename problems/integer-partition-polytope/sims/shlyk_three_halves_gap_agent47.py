#!/usr/bin/env python3
"""Exact diagnostics for the 3/2 gap theorem; not proof by enumeration."""
from fractions import Fraction as F
from random import Random

from shlyk_all_tail_defects_agent47 import step, in_module

def check_fold(n):
    m=2**n+1; p=F(8,m-1)
    count=0
    for l1 in range(n-2):
        for l2 in range(n-2-l1):
            l3=n-3-l1-l2
            alpha=[F(1,2**l) for l in (l1,l2,l3)]
            q=2*sum(alpha)-sum(alpha[i]*alpha[(i+1)%3] for i in range(3))
            if sum(l==0 for l in (l1,l2,l3))<2:
                assert q<=F(5,2)+p
                assert (24-4*q-3*p)/(8+p)>=F(5,3)
            else:
                assert (24-4*q-3*p)/(8+p)==F(3*m-9,2*m)
            count+=1
    return count

def check_binary_base(D,eps):
    a=2*D+eps; b=3*D+1; c=4*D+1; Q=2*c
    lows=[1<<i for i in range(D.bit_length()-1)]
    assert sum(lows)==D-1
    weights=lows+[a,b,c]
    h=sum(weights)-8*D+1
    assert h==2*D+2+eps
    if eps==0:
        assert 4*lows[-1]==a
        assert 2*a==b+sum(lows)
        assert 2*b==a+c+1
    else:
        assert 5*lows[-1]==a+sum(lows[:-1])
        assert 2*a==c+1
        assert 2*b==a+c
    assert 2*c==Q
    caps=[1]*(len(lows)-1)+[3+eps,1,1,1]
    L=sum(w*n for w,n in zip(weights,caps))
    assert L<=sum(weights)+F(3*D,2)
    assert Q-F(3*D,2)-F(3*Q,4)>0
    return h

def A(g):
    if g in (5,6): return F(3,2)
    if g==7:return F(11,7)
    if g<=11:return 2-F(4,g)
    return F(4,3)

def check_coefficient(g):
    a=A(g); b=a*(1+F(2,g))-F(4,g)
    assert a<=F(18,11) and b>0
    assert 9*a*a<=16*b

def multipliers(g,seq):
    from math import gcd
    a=len(seq); P0=2**a
    cs=[2**i*b for i,b in enumerate(seq)]
    h=sum(cs)-P0+1
    state=(g,); ms=[]
    for i,b in enumerate(seq):
        s=min(state); nxt=step(state,b); assert nxt
        if s%2==0:d=s//2
        elif s==b:d=s
        else:d=(s-b)//2
        m=2*d//gcd(d,b)
        suffix=sum(2**j*(seq[j]-1) for j in range(i+1,a))//2**(i+1)
        m=min(m,2*max(1,(suffix+b-1)//b))
        if i==a-1:m=2
        assert in_module(m*cs[i],cs[i+1:],P0)
        ms.append(m);state=nxt
    L=sum((m-1)*c for m,c in zip(ms,cs))
    assert h>=P0
    if g==5:
        assert max(m*c for m,c in zip(ms,cs))<=F(3*h,2)+6
    elif g==6:
        assert all(b==3 for b in seq[1:]);assert P0<=F(h+4,2)
        assert max(m*c for m,c in zip(ms,cs))<=2*h+6
    else:
        assert max(m*c for m,c in zip(ms,cs))<=3*h
    assert F(4,g)*(L-h)<=A(g)*h

def check_g4(A0,B):
    assert A0%2 and B%2 and 0<A0<B
    h=A0+2*B-3
    reps={0:0,A0%4:A0,2:2*B,(A0+2*B)%4:A0+2*B}
    odd=[s for s in range(1,2*B+A0+5,2) if all(reps[(r+s)%4]<=reps[r]+s for r in range(4))]
    assert odd and min(odd)==2*B-A0
    delta=min(odd)
    assert 4*B<=h+delta+3
    assert 2*A0+3<=F(2*h,3)+3

def main():
    fold=sum(check_fold(n) for n in range(7,51))
    bases=sum(bool(check_binary_base(2**d,e)) for d in range(2,31) for e in (0,1))
    for g in range(5,5001):check_coefficient(g)
    rng=Random(47150308);ncores=0
    for g in range(5,201):
        for _ in range(200):
            seq=[];state=(g,)
            for i in range(rng.randint(2,10)):
                odds=[s for s in state if s%2]
                cap=min(odds) if odds else 2*g+1
                b=rng.randrange(1,cap+1,2)
                state=step(state,b);seq.append(b)
            while seq and seq[-1]==1:seq.pop()
            if len(seq)>=2:
                multipliers(g,seq);ncores+=1
    pairs=0
    for b in range(3,202,2):
        for a in range(1,b,2):check_g4(a,b);pairs+=1
    print(f'PASS {fold} fold triples, {bases} signed binary bases, 4996 coefficient checks, {ncores} nonpure cores, {pairs} g=4 parity/stabilizer cases')
if __name__=='__main__':main()
