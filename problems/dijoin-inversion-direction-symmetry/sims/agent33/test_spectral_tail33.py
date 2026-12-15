#!/usr/bin/env python3
"""Independent literal and exact finite diagnostics for spectral_tail33."""
from itertools import product
from fractions import Fraction
from spectral_tail33 import (prime_types,rankmap,group_good,good_lower,
                             tail_bins,weighted_tail)

def mod(a,b):
    while a and a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a

def mul(a,b,f):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
    return mod(z,f)

def irreducible(f):
    e=f.bit_length()-1
    for d in range(1,e//2+1):
        for g in range(1<<d,1<<(d+1)):
            if mod(f,g)==0:return False
    return True

def translate(f):
    z=0;power=1
    while f:
        if f&1:z^=power
        power^=power<<1;f>>=1
    return z

def rank(A,f):
    A=[list(row) for row in A]
    if not A:return 0
    r=0
    for i in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][i]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r]
        v=A[r][i]
        for k in range(r+1,len(A)):
            if A[k][i]:
                w=A[k][i]
                A[k]=[mul(v,x,f)^mul(w,y,f) for x,y in zip(A[k],A[r])]
        r+=1
        if r==len(A):break
    return r

def literal_prime_tests():
    count=0
    for e in range(3,10):
        fs={f for f in range(1<<e,1<<(e+1)) if irreducible(f)}
        assert all(translate(f) in fs for f in fs)
        s=sum(f==translate(f) for f in fs)
        assert (s,(len(fs)-s)//2)==prime_types(e)
        count+=len(fs)
    return count

def literal_rank_tests():
    checked=0
    for f in (0b1011,0b10011):
        q=1<<(f.bit_length()-1)
        for k,j in ((1,1),(1,2),(2,1),(2,2)):
            counts=[0]*(min(k,j)+1)
            for v in product(range(q),repeat=k*j):
                A=[v[i*k:(i+1)*k] for i in range(j)]
                counts[rank(A,f)]+=1;checked+=1
            assert counts==[rankmap(q,k,j,r) for r in range(len(counts))]
            e=f.bit_length()-1
            for t in range(k+1):
                assert group_good(e,True,k,j,t)==sum(x for r,x in enumerate(counts) if 2*r>=k-t)
                assert group_good(e,False,k,j,t)==sum(x*y for r,x in enumerate(counts) for s,y in enumerate(counts) if r+s>=k-t)
    return checked

def brute_lower(b,j,p,t):
    # Distinct implementation: enumerate all allowable multiplicities of
    # each prime-group type using rational probabilities, no integer DP.
    types=[]
    for e in range(3,2*b+1):
        for selfpair,num in zip((True,False),prime_types(e)):
            unit=e//2 if selfpair else e
            if num and unit<=b:types.append((e,selfpair,unit,num))
    best=Fraction(1)
    def walk(i,left,v):
        nonlocal best
        if i==len(types):best=min(best,v);return
        e,s,u,n=types[i]
        def select(k,slots,remain,prob):
            if k>p or k*u>remain:
                walk(i+1,remain,prob);return
            den=1<<(2*u*k*j);good=Fraction(group_good(e,s,k,j,t),den)
            for m in range(min(slots,remain//(u*k))+1):
                select(k+1,slots-m,remain-m*u*k,prob*good**m)
        select(1,n,left,v)
    walk(0,b,Fraction(1))
    z=best*(1<<(2*b*j));assert z.denominator==1
    return z.numerator

def test_dp():
    cases=0
    for b in range(11):
        for j in range(1,4):
            for p in (1,2):
                for t in range(p+1):
                    assert good_lower(b,j,p,t)==brute_lower(b,j,p,t);cases+=1
                bins=tail_bins(b,j,p)
                assert sum(bins)==1<<(2*b*j) and min(bins)>=0
    assert tail_bins(2,1,1)==(15,1)
    assert tail_bins(4,1,2)==(240,15,1)
    assert weighted_tail(4,1,2,[1,10,100])==490
    return cases

if __name__=='__main__':
    print('irreducible/translation instances:',literal_prime_tests())
    print('literal finite-field maps:',literal_rank_tests())
    print('exact profile DP vs independent enumeration:',test_dp())
    for j in (1,2,5,10):
        bins=tail_bins(45,j,2);T=sum(bins)
        print('b=45 j=',j,'tail fractions',*[str(Fraction(v,T))[:160] for v in bins])
    print('PASS spectral_tail33')
