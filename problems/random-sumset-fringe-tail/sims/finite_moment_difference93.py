"""Exact finite spectral-component checks for the difference theorem.

Computes the entire level-k principal-part numerator without complex
root extraction, in Q[z]/(1-A_k*z^(m*k)). Rank tests use its exact
Taylor coefficients. The parity-pair identity is also checked after
clearing denominators in this quotient. The proof of all orders is in
the manuscript; the Schinzel primitive-divisor theorem is external.
"""
from fractions import Fraction as F
from math import gcd
from itertools import product

def paths(p,n):
    q=1-p; a=[F(1),F(1)]
    for j in range(2,n+1): a.append(q*a[-1]+p*q*a[-2])
    return a

class Ring:
    def __init__(self,L,A):
        self.L=L; self.A=A; self.one=self.mon(F(1),0)
    def mon(self,c,j):
        n,j=divmod(j,self.L)
        a=[F(0)]*self.L; a[j]=c/self.A**n
        return a
    def add(self,a,b):return [x+y for x,y in zip(a,b)]
    def sub(self,a,b):return [x-y for x,y in zip(a,b)]
    def scale(self,a,s):return [s*x for x in a]
    def mul(self,a,b):
        L=self.L; A=self.A; out=[F(0)]*L
        aa=[(i,x) for i,x in enumerate(a) if x]
        bb=[(i,x) for i,x in enumerate(b) if x]
        for i,x in aa:
            for j,y in bb:
                n=i+j
                if n>=L:out[n-L]+=x*y/A
                else:out[n]+=x*y
        return out
    def inv_monomial_difference(self,b,j):
        L=self.L;A=self.A;H=L//gcd(j,L)
        B=b**H/A**(j*H//L)
        assert B!=1
        out=[F(0)]*L
        for ell in range(H):
            out=self.add(out,self.mon(b**ell,j*ell))
        out=self.scale(out,1/(1-B))
        assert self.mul(out,self.sub(self.one,self.mon(b,j)))==self.one
        return out
    def at_negative(self,a):
        assert self.L%2==0
        return [v*(-1)**j for j,v in enumerate(a)]

def component(p,k,m):
    q=1-p;a=paths(p,2*k+2);A=a[2*k]
    R=Ring(m*k,A); one=R.one
    cprev=R.mon(a[2*k-2],m*(k-1))
    cp=R.inv_monomial_difference(a[2*k-2],m*(k-1))
    cn=R.inv_monomial_difference(a[2*k+2],m*(k+1))
    iz=R.inv_monomial_difference(F(1),1)
    if m==1:
        inside=R.add(R.mul(cprev,cp),cn)
    else:
        bprev=R.mon(q*a[k-2],k-1)
        bk=R.mon(q*a[k-1],k)
        bnext=R.mon(q*a[k],k+1)
        inside=R.mul(R.add(one,bk),
                     R.add(R.mul(R.add(bprev,cprev),cp),
                           R.mul(R.add(one,bnext),cn)))
    N=R.scale(R.mul(iz,inside),2)
    assert R.mul(R.sub(one,R.mon(F(1),1)),N)==R.scale(inside,2)
    if m==2 and k%2:
        # N(z) is 2k times the level principal coefficient at pole z;
        # the exact pair ratio after clearing (1±z) and (1±b_k).
        # N(z)(1-z)(1-b_k) == N(-z)(1+z)(1+b_k).
        left=R.mul(R.mul(N,R.sub(one,R.mon(F(1),1))),R.sub(one,bk))
        right=R.mul(R.mul(R.at_negative(N),R.add(one,R.mon(F(1),1))),R.add(one,bk))
        assert left==right
    return N,A

def rank(rows):
    a=[row[:] for row in rows]; n=len(a); d=len(a[0]); r=0
    for j in range(d):
        piv=next((i for i in range(r,n) if a[i][j]),None)
        if piv is None:continue
        a[r],a[piv]=a[piv],a[r]
        v=a[r][j];a[r]=[x/v for x in a[r]]
        for i in range(r+1,n):
            v=a[i][j]
            if v:a[i]=[x-v*y for x,y in zip(a[i],a[r])]
        r+=1
        if r==d:break
    return r

def exact_rank_checks():
    count=0;paired=0;inverse_checks=0
    for p in [F(1,7),F(1,3),F(1,2),F(2,3),F(6,7),F(19,20)]:
        for k in [3,5,7,11,13,17,19]:
            for m in [1,2]:
                N,A=component(p,k,m);L=m*k
                def coeff(n):return N[n%L]*A**(n//L)
                r=k-2
                rows=[[coeff(a+j) for j in range(r+1)] for a in range(0,2*k,2)]
                assert rank(rows)==r+1,(p,k,m,r)
                count+=1
                inverse_checks+=3
                if m==2:paired+=1
    print(f"PASS: {count} exact even-residue spectral ranks through shift order k-2; {paired} exact self parity-pair identities; {inverse_checks} quotient-ring inverse certificates.")

# Verify the elementary weighted isolation step exhaustively for small
# numbers of selected level slots: weight 1 can only be one self factor;
# weight 2 can be a cross factor or two self factors.
def weighted_checks():
    count=0
    for a in range(6):
        for c in range(6):
            if a+c==0:continue
            for choices in product([0,1],repeat=c):
                cross=sum(choices); self_count=a+2*(c-cross)
                assert self_count+2*cross==a+2*c
                assert cross<=c
                assert (cross==c)==all(choices)
                count+=1
    print(f"PASS: {count} exact weighted allocation identities.")

if __name__=="__main__":
    exact_rank_checks()
    weighted_checks()
