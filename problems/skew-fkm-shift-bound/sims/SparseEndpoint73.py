#!/usr/bin/env python3
"""Exact replay of sparse two-endpoint cross-label conductor theorem.

The general recurrence and asymptotic argument are mathematical, not inferred
from these finite checks. No external dependencies.
"""
from math import comb, factorial, log


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c


def scale(a,c): return [c*x for x in a]


def factors(q):
    P,T=[1],[1]
    for i in range(2,q+1): P=mul(P,[i,1])
    for i in range(1,q+1): T=mul(T,[i,-1])
    return P,T


def closed(q):
    P,T=factors(q)
    N=add(mul(P,[2,2*q+3,q*q+3*q+1]),scale(T,-1))
    U=[]
    for n in N: U.append(n-(U[-1] if U else 0))
    assert U.pop()==0
    return U,add(U,T)


def recurrence(q,F):
    P,_=factors(q)
    return add(mul(F,[q+1,-1]),scale(mul(P,[0,1,q+1]),2*(q+3)))


def direct(q,x):
    """Independent integer interval DP at fixed x; Q=n! A_infty."""
    a=[1]+[0]*(q-1)+[1]
    S=[0]
    for ai in a: S.append(S[-1]+ai)
    phi=[[1],[1]]
    for k in range(2,q+2): phi.append(mul(phi[-1],[k-1,-1]))
    dp=[[1]]
    for j in range(1,len(a)+1):
        out=[0]*j
        for i in range(j):
            s=S[j]-S[i]; k=j-i
            c=comb(S[j]+j,S[i]+i)*factorial(s+x)//factorial(x)
            row=scale(mul(dp[i],phi[k]),c)
            for d,v in enumerate(row): out[d+(i>0)]+=v
        dp.append(out)
    return dp[-1]


def transform(F,B):
    """B^degree * (1-z/B)^degree * F(z/(1-z/B))."""
    q=len(F)-1; out=[0]*(q+1)
    for j,v in enumerate(F):
        for k in range(q-j+1):
            out[j+k]+=v*comb(q-j,k)*(-1)**k*B**(q-k)
    return out


def reference(q,B):
    P,_=factors(q)
    return mul(transform(P,B),[B,B*(q+1)-1])


def finite_step(q,B,F):
    return add(mul(F,[B*(q+1),-B-q-1]),scale(mul(reference(q,B),[0,1]),2*(q+3)*B))


def good(q,B): return all(min(transform(F,B))>=0 for F in closed(q))


def main():
    assert closed(1)==([1,5],[2,4])
    for q in range(1,61):
        U,V=closed(q)
        assert min(U+V)>0
        assert [recurrence(q,F) for F in (U,V)]==list(closed(q+1))
        for x in (0,1,3):
            assert direct(q,x)==scale(add(scale(U,x),V),x+1)
        B=2*q*(q+1)
        R=reference(q,B)
        for F,Fnext in zip((U,V),closed(q+1)):
            G=transform(F,B)
            assert min(G)>=0
            assert all((B-q)*g<=2*(q+2)*B*r for g,r in zip(G,R))
            assert finite_step(q,B,G)==transform(Fnext,B)
    print('PASS: 180 independent interval DP identities, 120 recurrence/finite-transform/reference checks')
    for q in (9,10,19,20,39,40,59,60,99,100):
        lo=q; hi=2*q*(q+1)
        while lo<hi:
            m=(lo+hi)//2
            if good(q,m): hi=m
            else: lo=m+1
        B=lo
        assert good(q,B) and (B==q or not good(q,B-1))
        negatives=[(i,k) for i,F in enumerate(closed(q)) for k,v in enumerate(transform(F,B-1)) if v<0]
        print('q=%d least integer B=%d normalized=%.6f preceding_negative=%s' %(q,B,2*B*log(q)/(q*q),negatives))

if __name__=='__main__': main()
