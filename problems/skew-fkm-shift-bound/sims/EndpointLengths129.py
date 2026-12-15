#!/usr/bin/env python3
"""Exact replay of arbitrary positive endpoint conductor recurrences.
Finite checks only; see the mathematical proof for uniformity.
"""
from math import comb, factorial
from random import Random


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def add(a,b):
    out=[0]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return out


def sc(a,c): return [c*x for x in a]

def le(a,b): return all(x<=y for x,y in zip(a,b,strict=True))

def transform(F,B):
    j=len(F)-1; out=[0]*(j+1)
    for k,v in enumerate(F):
        for i in range(j-k+1):
            out[k+i]+=v*comb(j-k,i)*(-1)**i*B**(j-i)
    return out


def direct(a,x):
    """Independent interval DP at fixed x; n! times the cross-label polynomial."""
    S=[0]
    for v in a: S.append(S[-1]+v)
    phi=[[1],[1]]
    for k in range(2,len(a)+1): phi.append(mul(phi[-1],[k-1,-1]))
    dp=[[1]]
    for j in range(1,len(a)+1):
        out=[0]*j
        for i in range(j):
            s=S[j]-S[i]; k=j-i
            c=comb(S[j]+j,S[i]+i)*factorial(s+x)//factorial(x)
            row=sc(mul(dp[i],phi[k]),c)
            for d,v in enumerate(row): out[d+(i>0)]+=v
        dp.append(out)
    return dp[-1]


def rise(x,d): return factorial(x+d)//factorial(x)


def test(A,C,q):
    B=4*q*(q+1); h=comb(A+C,A); N=comb(A+C+2,A+1)
    PA=PC=[1]; V=[1]; S=[0,N]; T=[1,-1]
    assert N>=3*h
    for j in range(1,q+1):
        V=mul(V,[j,1])
        # P at degree j from its degree-(j-1) recurrence.
        prevV=[1]
        for i in range(1,j): prevV=mul(prevV,[i,1])
        oldA,oldC=PA,PC
        PA=add(sc(PA,j),sc(mul([0,1],prevV),comb(A+j,A)))
        PC=add(sc(PC,j),sc(mul([0,1],prevV),comb(C+j,C)))
        assert direct([A]+[0]*j,0)==sc(PA,factorial(A))
        assert direct([C]+[0]*j,0)==sc(PC,factorial(C))
        W=transform(V,B)
        for d,P,old in [(A,PA,oldA),(C,PC,oldC)]:
            p=transform(P,B); K=comb(d+j+1,d); K0=comb(d+j,d)
            assert min(p)>=0 and le(p,sc(W,K))
            assert le(sc(p,B-j),sc(W,B*K0))
            prev=transform(old,B); wprev=transform(prevV,B)
            assert p==add(mul(prev,[B*j,-j]),sc(mul(wprev,[0,1]),B*K0))
        J=add(sc(PC,comb(A+C+j+1,A)),sc(PA,comb(A+C+j+1,C)))
        Jb=transform(J,B)
        if j>1:
            assert le(mul(lastJ,[B*j,B+q+1]),Jb)
        for l in (1,h):
            F=add(S,sc(T,l)); Fb=transform(F,B)
            assert min(F)>0 and min(Fb)>=0
            assert le(sc(Fb,B+q+1),sc(Jb,B))
            if j>1:
                assert Fb==add(mul(lastF[l],[B*j,-B-j]),sc(mul(lastJ,[0,1]),B))
        lastF={l:transform(add(S,sc(T,l)),B) for l in (1,h)}
        lastJ=Jb
        for x in (0,1,3):
            expect=add(sc(S,rise(x,A)*rise(x,C)),sc(T,rise(x,A+C)))
            assert expect==direct([A]+[0]*(j-1)+[C],x)
        S=add(mul(S,[j+1,-1]),mul(J,[0,1])); T=mul(T,[j+1,-1])


def main():
    cases=[(a,c,12) for a in range(1,7) for c in range(1,7)]
    cases += [(1,100,20),(200,1,20),(50,50,24),(300,70,12)]
    rng=Random(129)
    cases += [(rng.randint(1,40),rng.randint(1,40),rng.randint(4,22)) for _ in range(24)]
    for a,c,q in cases: test(a,c,q)
    print(f'PASS: {len(cases)} endpoint pairs, {sum(q for _,_,q in cases)} degrees; independent interval DP, both extremal coefficient ratios, finite transfer and reference bounds')

if __name__=='__main__': main()
