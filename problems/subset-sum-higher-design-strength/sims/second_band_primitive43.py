#!/usr/bin/env python3
"""Finite tail and raw-fiber diagnostics for the second-band primitive direction.
See the accompanying analytic proof for the unbounded parameter reduction.
"""
from math import gcd,isqrt

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def largest_prime(n):
    for q in range(n,1,-1):
        if n%q==0 and prime(q): return q
    return 1

def triangle(p,m,T):
    v=[0]*p
    for i in range(1,m+1):
        if i%p==0: continue
        ii=pow(i,-1,p)
        for j in range(m-i+1): v[(T-j)*ii%p]+=1
    return v

def raw(p,k,D,J,T,l):
    v=[0]*p
    for i in range(1,k+1):
        if i%p==0:continue
        j0=(J-i*l)%D
        ii=pow(i,-1,p)
        for j in range(j0,k-i+1,D):v[(T-j)*ii%p]+=1
    return v

def count_interval(n,a,D):
    a=a%D
    if a==0:a=D
    return max(0,1+(n-a)//D)

def endpoints(p,k,D,J,T,l):
    # Full raw endpoints. Singular rows cancel in the difference.
    a=b=0
    for s in range(T,k+1,p):
        a+=count_interval(k-s,(J-s)*pow(l,-1,D),D)
        b+=count_interval(s,(J-s)*pow(l-1,-1,D),D)
    return a,b

def finite_interior(limit=101):
    counts=[0]*5; survivors=[]
    for p in range(5,limit):
        if not prime(p):continue
        for h in range(9,2*p+2,2):
            if gcd(p,h)>1 or prime(h) or largest_prime(h)>=p:continue
            c=(h-5)//2
            for r in range(1,min(p-2,(p-1)//(c+1))+1):
                k=2*p+r; s=p-2-r; N=s-c*r
                if 2*k>p*h-3:continue
                if h%3==0 and k%3!=2:continue
                for D in range(3,h+1,2):
                    if h%D:continue
                    if h%3==0 and (D%3 or (h//D)%3==0):continue
                    for J in range(D):
                        if h%3==0 and J%3!=1:continue
                        S=list(range(J,k+1,D)); residues=[a%p for a in S]
                        assert len(set(residues))==len(residues)
                        for T in range(p):
                            counts[0]+=1
                            if T<=r:
                                if abs(r-2*T)*(c*D+3)>=6*D:continue
                            else:
                                if abs(p+r-2*T)*(D-2)>=4*D:continue
                            counts[1]+=1
                            X=[x for x in residues if x!=T]
                            if T<=r:
                                if (p-r-1)*(len(X)-N)!=sum(x>r for x in X):continue
                            elif (r+1)*(len(X)-N)!=sum(x<=r for x in X):continue
                            counts[2]+=1
                            # Exact incomplete-fiber equality; each term is R'+W.
                            P=triangle(p,r,T); V=triangle(p,s,p-1-T)
                            W=[c*a+b for a,b in zip(P,V)]
                            if any(len({a+b for v,(a,b) in enumerate(zip(raw(p,k,D,J,T,l),W)) if v!=l})!=1 for l in (0,1)):continue
                            counts[3]+=1
                            if any(len({a+b for a,b in zip(raw(p,k,D,J,T,l),W)})!=1 for l in range(2,D)):continue
                            counts[4]+=1
                            survivors.append((p,h,r,D,J,T))
    print('primitive interior finite profiles, endpoint margin, incomplete sum, incomplete vectors, complete vectors:',*counts)
    print('survivors:',survivors)
    return survivors

if __name__=='__main__':
    assert finite_interior()==[]
