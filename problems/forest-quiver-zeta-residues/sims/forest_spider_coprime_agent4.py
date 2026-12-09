#!/usr/bin/env python3
"""Exact diagnostics for coprime residue-degree spider noncancellation.
Uses integer truncated series and x^d = p^(f/g). No floats, no proof premise.
Also checks characteristic-two parity-support leading-degree formulas.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb, gcd
import random


def vp(a,p):
    if not a: return 10**9
    v=0
    while a%p==0: a//=p; v+=1
    return v


def add(a,b,m,T,c=1,s=0):
    for i,x in b.items():
        if i+s<T:
            y=(a.get(i+s,0)+c*x)%m
            if y: a[i+s]=y
            else: a.pop(i+s,None)
    return a


def mul(a,b,m,T):
    out={}
    for i,x in a.items(): add(out,b,m,T,x,i)
    return out


def exact_valuation(counts,p,f,n,prec):
    """Finite precision of normalized C using positive-time high-rate formula."""
    h=sum(counts.values()); M=1+sum(L*c for L,c in counts.items())
    T=(prec*M+f-1)//f; mod=p**prec; r=n-1
    C={0:(1-h)%mod}
    for L,c in counts.items():
        R={0:1}
        for w in range(1,L+1):
            s=M-w; B=M*r+w
            A={i:-1%mod for i in range(s,T,s)}
            add(A,{i:1 for i in range(s,T,s)},mod,T,s=B)
            R=mul(R,A,mod,T)
        add(C,R,mod,T,c)
    # k denotes minimum total drops (formerly k+1); all shifted pair and
    # higher terms have nonnegative exponents and minimum k*(M*(n-2)+2).
    for k in range(1,1+(T-1)//(M*(n-2)+2)):
        maxj=min(h,(T-1+k*M*n)//(k*(M*r+1)))
        if maxj<2: continue
        D=[{0:1}]+[{} for _ in range(maxj)]
        for L,c in counts.items():
            # Y / x^(k*M*r) from h_l(x,...,x^L), l>=k.
            maxell=(T-1+k*M*r)//(M*r+1)
            H=[{0:1}]+[{} for _ in range(maxell)]
            for w in range(1,L+1):
                for ell in range(1,maxell+1): add(H[ell],H[ell-1],mod,T,s=w)
            Y={}
            for ell in range(k,maxell+1): add(Y,H[ell],mod,T,s=(ell-k)*M*r)
            for w in range(1,L+1): Y=mul(Y,{0:1,M*r+w:-1%mod},mod,T)
            powers=[{0:1}]
            for j in range(1,min(c,maxj)+1): powers.append(mul(powers[-1],Y,mod,T))
            E=[{} for _ in D]
            for j in range(maxj+1):
                for t in range(min(c,maxj-j)+1):
                    add(E[j+t],mul(D[j],powers[t],mod,T),mod,T,comb(c,t)*(-1)**t)
            D=E
        for j in range(2,maxj+1):
            shift=k*M*(j*r-n)
            add(C,D[j],mod,T,-1,shift)
            add(C,D[j],mod,T,1,shift+M*n)
    g=gcd(f,M); d=M//g; a=f//g; R={}
    for i,c in C.items():
        j,k=divmod(i,d)
        R[k]=(R.get(k,0)+c*p**(a*j))%mod
    return min((Fraction(vp(c,p))+Fraction(a*k,d) for k,c in R.items() if c),default=Fraction(prec))


def binary_multiply(a,b,mask):
    out=0
    while a:
        low=a&-a; out^=b<<(low.bit_length()-1); a^=low
    return out&mask


def pair_series_odd(support,T):
    """Odd-degree coefficients of sum_k e_2(F_L,k), modulo 2."""
    mask=(1<<T)-1; oddmask=sum(1<<j for j in range(1,T,2)); seq=[]
    for L in support:
        F=[1]+[0]*((T-1)//2)
        for w in range(1,L+1):
            for k in range(1,len(F)): F[k]^=(F[k-1]<<w)&mask
        seq.append(F)
    out=0
    for k in range(1,len(seq[0])):
        for i,j in combinations(range(len(seq)),2): out^=binary_multiply(seq[i][k],seq[j][k],mask)
    return out&oddmask


def predicted_odd(S):
    a,b=S[:2]; eps=a%2
    if a%2!=b%2: return a+b+2
    c=next((x for x in S if x%2!=eps),None)
    E=2*a+b+5+eps
    if c is None: return E
    if a+c+2!=E: return min(E,a+c+2)
    if len(S)==3: return E+(2 if eps else 4)
    return None


def main():
    rng=random.Random(40810926); count=0; shapes=0
    for p in (2,3,5,7):
        for a in (1,2,3):
            h=p**a+1
            if h>12: continue
            for _ in range(2):
                L=[rng.randint(1,5) for _ in range(h)]
                if p==2 and a>1:
                    L=[rng.randint(1,5)]+[rng.randint(1,5) for _ in range((h-1)//2) for _j in range(2)]
                    # Enforce one odd type exactly.
                    L=[L[0]]+[x for x in L[1::2] for _j in range(2)]
                counts=Counter(L); M=1+sum(L)
                for f in (2,3,4,5):
                    if gcd(f,M)!=1: continue
                    for n in (2,3):
                        assert exact_valuation(counts,p,f,n,a+1)<=a,(counts,p,f,n)
                        count+=1
    for size,top in ((3,18),(5,10),(7,9)):
        for S in combinations(range(1,top+1),size):
            e=predicted_odd(S)
            if e is None: continue
            actual=pair_series_odd(S,e+1)
            assert actual==(1<<e),(S,e,actual)
            shapes+=1
    for a in range(1,18,2):
        for L in ([1,1,a,a+2,a+4],[1,1,2,4,9]):
            counts=Counter(L)
            assert exact_valuation(counts,2,1,2,3)<1
    print(f'PASS {count} coprime residue-degree/rank evaluations, {shapes} parity-support leading odd coefficients, 18 boundary instances')

if __name__=='__main__': main()
