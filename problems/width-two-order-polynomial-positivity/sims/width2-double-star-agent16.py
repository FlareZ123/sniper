#!/usr/bin/env python3
"""Exact independent certificate for the width-two counterexample.
No external packages. All counts and fractions exact. Three routes:
closed Hall deficits, increasing-rook DP, and ideal-lattice Newton DP.
"""
from fractions import Fraction
from math import comb

def deficits(m,n,a,b):
    assert 1 <= a <= n and 1 <= b <= m
    return [0]+[comb(a,s)*comb(m-1,s-1)+comb(b,s)*comb(n-1,s-1)
                -comb(a-1,s-1)*comb(b-1,s-1)
                for s in range(1,min(m,n)+1)]

def hall_c1(m,n,a,b):
    d=m+n
    return sum(Fraction((-1)**(s+1)*v,comb(d-1,s))
               for s,v in enumerate(deficits(m,n,a,b)) if s)/d

def ideal_c1(m,n,a,b):
    d=m+n
    def allowed(i,j):
        return (i<m-b+1 or j>=1) and (i<m or j>=a)
    cur=[[0]*(n+1) for _ in range(m+1)]
    cur[0][0]=1
    vals=[0]
    for _ in range(d):
        nxt=[[0]*(n+1) for _ in range(m+1)]
        prefix=[[0]*(n+2) for _ in range(m+2)]
        for i in range(m+1):
            for j in range(n+1):
                prefix[i+1][j+1]=cur[i][j]+prefix[i][j+1]+prefix[i+1][j]-prefix[i][j]
                if allowed(i,j): nxt[i][j]=prefix[i+1][j+1]
        vals.append(nxt[m][n]); cur=nxt
    c=Fraction(0)
    for k in range(1,d+1):
        vals=[y-x for x,y in zip(vals,vals[1:])]
        c+=Fraction((-1)**(k-1)*vals[0],k)
    return c

def rook_c1(m,n,a,b):
    kmax=min(m,n); d=m+n
    prev=[[1]+[0]*kmax for _ in range(n+1)]
    for i in range(1,m+1):
        cur=[[1]+[0]*kmax for _ in range(n+1)]
        L=a if i==m else (1 if i>=m-b+1 else 0)
        for j in range(1,n+1):
            for k in range(1,min(i,j,kmax)+1):
                cur[j][k]=prev[j][k]+cur[j-1][k]-prev[j-1][k]
                if j>L: cur[j][k]+=prev[j-1][k-1]
        prev=cur
    w=prev[-1]; ds=deficits(m,n,a,b)
    assert all(w[s]+ds[s]==comb(m,s)*comb(n,s) for s in range(kmax+1))
    return sum(Fraction((-1)**s*w[s],comb(d-1,s)) for s in range(kmax+1))/d

if __name__=='__main__':
    p=(28,33,7,5)
    v=hall_c1(*p)
    print('parameters m,n,a,b:',p)
    print('nonzero deficits:',[(s,d) for s,d in enumerate(deficits(*p)) if d])
    print('Hall formula:',v)
    assert v==Fraction(-233,872541560)
    print('Increasing-rook DP:',rook_c1(*p))
    assert rook_c1(*p)==v
    print('Ideal-lattice Newton DP:',ideal_c1(*p))
    assert ideal_c1(*p)==v
    q=(139,139,6,3)
    z=hall_c1(*q)
    print('balanced family at N=139:',z)
    assert z==Fraction(-578,478302825*278)
    print('PASS: independent exact calculations agree.')
