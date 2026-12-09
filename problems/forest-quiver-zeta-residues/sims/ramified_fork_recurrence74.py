#!/usr/bin/env python3
"""Exact digit recurrences for residual characteristic-two fork/path ties.
All coefficients, reductions and valuations are integers. Finite tests are diagnostics.
"""
from collections import Counter
from math import gcd
import random
from unequal_fork74 import poly_value, forced_prefix, binom_mul
from forced_opposite_scan74 import candidates

def prod_poly(exps,k):
    p=[1]+[0]*k
    for e in exps:binom_mul(p,e)
    return p

def mul_poly(a,b,k):
    out=[0]*(k+1)
    for i,ai in enumerate(a[:k+1]):
        if ai:
            for j,bj in enumerate(b[:k+1-i]):
                if bj:out[i+j]+=ai*bj
    return out

def val(coeff,u,k):
    """x^u=2, nu(x)=1; return valuation <=k, else k+1."""
    rem=[0]*min(u,k+1)
    for j,c in enumerate(coeff[:k+1]):
        rem[j%u]+=c<<(j//u)
    return min([j+u*((abs(c)&-abs(c)).bit_length()-1)
                for j,c in enumerate(rem) if c]+[k+1])

def opposite_low(a,b,d,S,k):
    h=a+d;s=a+b
    P=prod_poly([h+j for j in S],k+h)
    Pb=prod_poly([b+d+j for j in S],k)
    R=[-v for v in P[h:]]
    A=mul_poly(R,Pb,k);binom_mul(A,s+h)
    B=P[:k+1];binom_mul(B,s)
    return [a+b for a,b in zip(A,B)]

def opposite_force(a,b,d,U,u):
    S=[]
    for j in range(U+1):
        v=val(opposite_low(a,b,d,S,j),u,j)
        assert v>=j
        if v==j:S.append(j)
        assert val(opposite_low(a,b,d,S,j),u,j)>j
    return S

def clear_num(terms,k):
    D=Counter()
    for _,_,ds in terms:D|=Counter(ds)
    out=[0]*(k+1)
    for coeff,ns,ds in terms:
        a=[coeff]+[0]*k
        for e in list(ns)+list((D-Counter(ds)).elements()):binom_mul(a,e)
        out=[x+y for x,y in zip(out,a)]
    return out

def equal_num(a,A,e,M,Bs,k):
    s=a+A+e;b1=A+e;b2=a+e
    den1=[M-a,M-b1]+[b1+B for B in Bs]
    den2=[M-A,M-b2]+[b2+B for B in Bs]
    den12=[M-a,M-A,b1+b2]+[M+b1+b2+B for B in Bs]
    if a==A:
        terms=[(1,[s],den12),(-1,[],den1)]
    else:
        terms=[(2,[s],den12),(-1,[],den1),(-1,[],den2)]
    return clear_num(terms,k)

def equal_force(a,A,e,M,Bmax):
    v=min(a,A)+e
    if val(equal_num(a,A,e,M,[],v),e,v)<=v:return None
    Bs=[]
    for B in range(1,Bmax+1):
        j=v+B
        k=val(equal_num(a,A,e,M,Bs,j),e,j)
        assert k>=j
        if k==j:Bs.append(B)
        assert val(equal_num(a,A,e,M,Bs,j),e,j)>j
    return Bs

def main():
    rng=random.Random(7412);checks=0
    for _ in range(300):
        a,b,d=[rng.randrange(1,8) for _ in range(3)]
        u=rng.randrange(1,30);U=rng.randrange(2,30)
        S=opposite_force(a,b,d,U,u)
        assert val(opposite_low(a,b,d,S,U),u,U)>U
        if u>U:assert S==forced_prefix(a,b,d,U)
        checks+=1
    for a,b,d in [(1,2,1),(2,3,4),(1,1,1),(3,1,2)]:
        for U in range(1,7):
            for u in range(1,11):
                S=opposite_force(a,b,d,U,u);good=[]
                for mask in range(1<<(U+1)):
                    W=[j for j in range(U+1) if mask>>j&1]
                    if val(opposite_low(a,b,d,W,U),u,U)>U:good.append(W)
                assert good==[S]
                checks+=1
    print('opposite exact ramified prefix checks:',checks)
    checks=0
    for a,A,e in [(1,1,4),(1,2,5),(2,4,7),(3,3,5),(1,3,2)]:
        for f in (3,4,5,7):
            M=e*f;s=a+A+e
            if M<=2*s+1:continue
            for Bmax in range(1,min(9,M-2*s)):
                R=equal_force(a,A,e,M,Bmax);J=e+min(a,A)+Bmax;good=[]
                for mask in range(1<<Bmax):
                    Bs=[j+1 for j in range(Bmax) if mask>>j&1]
                    if val(equal_num(a,A,e,M,Bs,J),e,J)>J:good.append(Bs)
                assert good==([] if R is None else [R]),(a,A,e,M,Bmax,R,good)
                checks+=1
    print('equal-total exact ramified subset uniqueness:',checks)
    tot=odd=low=0;by_g={1:[0,0],2:[0,0]};example=None
    for a in range(1,9):
        for b in range(1,9):
            if a==b:continue
            for d in range(1,9):
                if gcd(gcd(a,b),d)>1:continue
                g=gcd(gcd(a+d,b+d),a+b)
                for S,c,M,rejected in candidates(a,b,d,600):
                    tot+=1;odd+=len(S)%2;by_g[g][0]+=1
                    if not rejected:
                        low+=1;by_g[g][1]+=1
                        assert g==2 and M%2 and all(j%2==0 for j in S) and c%2==0
                        ws=[S[i]-S[i-1] for i in range(len(S)-1,0,-1)]+[d]
                        assert poly_value([d+a+b,a],[a,b],c,ws,2,2,1)==M-a-b
                        if example is None or len(S)<example[-1]:example=(a,b,d,c,M,len(S))
    print('prime candidate centers:',tot,'odd paths:',odd,'mod-2 low survivors:',low,'by gcd:',by_g,'small example:',example)
    count=0
    for _ in range(150):
        a,b,d,c=[rng.randrange(1,8) for _ in range(4)]
        ws=[rng.randrange(1,8) for _ in range(rng.randrange(2,5))]+[d]
        M=2*d+3*a+2*b+c+sum(ws[:-1]);f=rng.randrange(2,8)
        if M%f==0:continue
        w=poly_value([d+a+b,a],[a,b],c,ws,2,2,f)
        assert w is not None and w<=M/f-a-b,(a,b,d,c,ws,f,w)
        count+=1
    print('fractional uniformizer valuation exclusions:',count)

if __name__=='__main__':main()
