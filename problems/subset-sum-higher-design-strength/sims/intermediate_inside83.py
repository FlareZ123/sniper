#!/usr/bin/env python3
"""Exact certificate for intermediate-inside-agent83.md. Python 3 standard library."""
from math import comb, isqrt

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def odd(p,g,k):
    s,r=divmod(k-1,p); d=r+1
    a=d*(d+1)//2-(d==p)
    b=(p-d-1)*(p-d-2)//2 if d<=p-2 else 0
    c=p*(p-1)-a-b
    return abs(a*C(2*g-3,s)-c*C(2*g-3,s-1)+b*C(2*g-3,s-2))

def even(p,g,k):
    j=k//2; t,r=divmod(j-1,p)
    a=min(r+1,p-1); b=p-1-a
    return abs(a*C(g-2,t)-b*C(g-2,t-1))

def high(p,g,k):
    n=2*p*g; ans=0; q=p*p
    while q<=p*g:
        mult=q//p
        for e in [q,2*q]:
            N=n//e
            for u in range(1,p):
                r=(e//p)*u
                if r>k: break
                D=k-r
                ans+=mult*(min(e,D+1)*C(N-2,D//e) if N>=3 else D+1)
        q*=p
    return ans

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def profiles():
    for p in range(3,257,2):
        if not prime(p): continue
        g=p*p
        while g<64*p*p:
            top=min(p*g-3,12*p) if g>=256 else p*g-3
            for k in range(2*p,top+1,2):
                if (k-1)//p>=2: yield p,g,k
            g*=p

def literal_U(p,k,X,c):
    return sum((r*c+i)%(2*p)==X for r in range(1,k+1) if r%p
               for i in range(k-r+1))

def carries(p,w,X,c):
    A=[0,0,0]
    for r in range(1,2*p):
        if r==p: continue
        i=(X-r*c)%(2*p)
        D=(r+i-2*w+2*p-1)//(2*p)
        A[D]+=1
    return A

def special(p,w,X):
    a,eps=divmod(X,2); astar=(X+p)%(2*p)//2
    A=w-a-eps; C0=w-astar
    return (max(A,0)+max(C0,0)-(C0>=(p+1)//2),
            A+1-(A>=0)+C0+1-(C0>=(p+1)//2)-(C0>=-(p-1)//2))

def diagnostics():
    # Direct small polynomial coefficient and closed interval checks, not used as
    # a substitute for the unbounded proofs in the manuscript.
    n=0; cchecks=0
    for p in [3,5,7,11,13,17,19,23,29,31]:
        coeff=[0]*(3*p-3)
        for i in range(p):
            for j in range(p):
                for v in range(p-1): coeff[i+j+v]+=1
        for d in range(1,p+1):
            a=d*(d+1)//2-(d==p)
            b=(p-d-1)*(p-d-2)//2 if d<=p-2 else 0
            c=p*(p-1)-a-b
            assert [a,c,b]==[coeff[d-1+i*p] if d-1+i*p<len(coeff) else 0 for i in range(3)]
            cchecks+=1
        for w in range(p):
            for X in range(2*p):
                a,_,b=carries(p,w,X,p)
                assert special(p,w,X)==(a,a-b)
                if p>=5 and 1<=w<=(p-1)//2:
                    h=w*pow(2,-1,p)%p
                    Y=(2*w-X)%(2*p)
                    def residue(X):
                        a,D=special(p,w,X)
                        return (-h*(h+1)+h*D+a)%p
                    assert residue(X) or residue(Y)
                n+=1
    return n,cchecks

if __name__=="__main__":
    total=0; bad=[]
    for p,g,k in profiles():
        j=k//2; total+=1
        if 15*(odd(p,g,k)-even(p,g,k)-high(p,g,k))<=16*j*(j+1):
            bad.append((p,g,k))
    assert total==35499 and bad==[(3,9,10)], (total,bad)
    assert (odd(3,9,10),even(3,9,10),high(3,9,10))==(70,14,72)
    rows=[[literal_U(3,10,X,c)%3 for c in range(2,6)] for X in range(6)]
    assert rows==[[0,1,0,2],[1,0,0,0],[2,0,0,2],[0,0,0,1],[2,0,1,0],[2,0,0,2]]
    assert all(any(row) for row in rows)
    print("PASS",total,"profiles,",total-len(bad),"strict margins, sole carry exception excluded")
    print("Diagnostic interval/carry and polynomial checks:",diagnostics())
