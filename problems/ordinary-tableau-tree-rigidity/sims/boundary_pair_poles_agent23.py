"""Exact diagnostics for pair-kernel Cauchy jets (no fitted theorem)."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial as fac, comb, prod
from collections import defaultdict

@lru_cache(None)
def parts(n,m=None):
    if n==0:return ((),)
    if m is None:m=n
    return tuple((a,)+p for a in range(min(n,m),0,-1) for p in parts(n-a,a))

@lru_cache(None)
def hweight(p):
    return F(1,prod(p[i]-j+sum(q>j for q in p[i+1:]) for i in range(len(p)) for j in range(p[i])))

def rising(a,k):return prod(a+i for i in range(1,k+1))

def ab_excess(a,b,k):
    ans=F(0)
    for i in range(k+1):
        for j in range(k-i+1):
            l=k-i-j; A=a+i;B=b+j
            for p in parts(l):
                d=sum(x>h for h,x in enumerate(p))
                z=hweight(p)/((A+B+1)*rising(a,i)*rising(b,j))
                for h in range(d):
                    u=p[h]-h-1;v=sum(x>h for x in p)-h-1
                    z*=F((A-u)*(B-v),(A+v+1)*(B+u+1))
                ans+=z
    return ans

def a_excess(a,k):
    ans=F(0)
    for i in range(k+1):
        A=a+i+1
        for p in parts(k-i):
            z=hweight(p)/rising(a,i+1)
            for h,q in enumerate(p,1):z*=F(A+h-q,A+h)
            ans+=z
    return ans

@lru_cache(None)
def Iinv(k,c=1):
    return sum((F((-c)**(k-j),fac(k-2*j)*fac(j)*2**j) for j in range(k//2+1)),F(0))

def jet(a,b,k):
    assert k<=min(a,b)
    z=sum((ab_excess(a,b,j)*Iinv(k-j) for j in range(k+1)),F(0))
    for i in range(k):
        for j in range(k-i):z-=a_excess(a,i)*a_excess(b,j)*Iinv(k-1-i-j,2)
    return z

@lru_cache(None)
def down(lam,M):
    v={lam:1};out=[1]
    for _ in range(M):
        nxt=defaultdict(int)
        for p,c in v.items():
            for i,x in enumerate(p):
                if i+1==len(p) or p[i+1]<x:
                    q=p[:i] if x==1 else p[:i]+(x-1,)+p[i+1:]
                    nxt[q]+=c
        v=nxt;out.append(sum(v.values()))
    return tuple(out)

def log_egf(a):
    c=[0]*len(a)
    for n in range(1,len(a)):
        c[n]=a[n]-sum(comb(n-1,j-1)*c[j]*a[n-j] for j in range(1,n))
    return c

def direct(a,b,k):
    n=a+b+1+k
    r=log_egf(down((a,)*b,n)); ha=log_egf(down((a,)*n,n)); hb=log_egf(down((b,)*n,n))
    return F((r[n]-ha[n]-hb[n])*fac(a)*fac(b),fac(n))

def solve(A,b):
    A=[list(map(F,row))+[F(x)] for row,x in zip(A,b)];n=len(b)
    for i in range(n):
        j=next(j for j in range(i,n) if A[j][i]);A[j],A[i]=A[i],A[j]
        v=A[i][i];A[i]=[x/v for x in A[i]]
        for j in range(n):
            if i==j:continue
            v=A[j][i];A[j]=[x-v*y for x,y in zip(A[j],A[i])]
    return [row[-1] for row in A]

def basis(s,a,k):
    p=a*(s-a)
    return [F(1)]+[F(1,p+q*(s+q)) for q in range(1,k+1)]

def main():
    c=0
    for a in range(1,7):
        for b in range(a,7):
            for k in range(a+1):
                assert jet(a,b,k)==direct(a,b,k),(a,b,k,jet(a,b,k),direct(a,b,k))
                c+=1
    print('direct recurrence pair coefficients',c,flush=True)
    c=0
    for s in (12,20,30,40):
        for k in range(1,min(6,(s-2)//4)+1):
            A=list(range(k,s//2+1))
            coeff=solve([basis(s,a,k) for a in A[:k+1]],[jet(a,s-a,k) for a in A[:k+1]])
            assert coeff[-1]==F(-(s+2*k),fac(k-1)*(s+k+1)),(s,k,coeff)
            for a in A[k+1:]:assert jet(a,s-a,k)==sum(x*y for x,y in zip(coeff,basis(s,a,k)))
            c+=1
    print('Cauchy new-pole checks',c,flush=True)
    s=61;A=(26,27);B=(25,28)
    assert sum(comb(s,a) for a in A)==sum(comb(s,a) for a in B)
    assert sum(comb(s+2,a+1) for a in A)!=sum(comb(s+2,a+1) for a in B)
    print('explicit row-61 equal subset sum',sum(comb(s,a) for a in A),'resolved at next jet',flush=True)

if __name__=='__main__':main()
