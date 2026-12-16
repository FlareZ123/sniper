#!/usr/bin/env python3
"""Exact all-length test for generalized arithmetic Leamer monoids, matching step.
Canonical coordinates x=a*q+d*r, 0<=r<a, n>=1.
"""
from math import gcd
from functools import lru_cache

class Matching:
    def __init__(self,a,k,h,d):
        assert a>=2 and 1<=k<a and h>=1 and d>=1 and gcd(a,d)==1
        self.a=a;self.k=k;self.h=h;self.d=d;self.B=(a-2)//k+1
    def member(self,q,r,n):
        if q==r==n==0:return True
        if q<self.h or not 0<=r<self.a or n<1:return False
        t=q//self.h
        return t>=self.B or n+r<=self.k*t
    def atom(self,q,r,n):
        if not self.member(q,r,n) or n==0:return False
        if n==1:return True
        if self.B==1:return q<2*self.h
        return (q<2*self.h and n+r<=self.k) or (self.h*self.B<=q<self.h*(self.B+1) and n>=max(2,self.k*self.B-r+1))
    def gain(self,T,e):
        assert T>=0 and e>=0 and self.B>=2
        B,k,a=self.B,self.k,self.a
        e=min(e,(B-1)*T)
        last=a-k*(B-1)
        if last>=k:f=min(T,e//(B-1))
        else:f=max(0,e-(B-2)*T)
        return k*e+(last-k)*f
    def has(self,q,r,n,L):
        a,k,h,d,B=self.a,self.k,self.h,self.d,self.B
        if L==0:return q==r==n==0
        if L==1:return self.atom(q,r,n)
        if n<L or q<h*L or not 0<=r<a:return False
        if B==1:return True
        # All first-block small atoms (including height one).
        lo=max(0,-((-(q-(2*h-1)*L))//d))
        hi=min((q-h*L)//d,(k*L-n-r)//a)
        if lo<=hi:return True
        # Nonvertical, at least one trivial. Use the smallest number of
        # higher atoms and absorb any extra quotient into a trivial.
        E=n-L
        u=(E+k-2)//(k-1) if k>1 else (0 if E==0 else L)
        T=L-u
        if T>=1:
            if r<=k*L-n+self.gain(T,q//h-L):return True
        # One vertical, all remaining terms trivial. Height>=2 is required.
        if n<=L:return False
        rmin=max(0,k*B+L-n)
        if rmin>=a:return False
        if r>=rmin:return q>=h*(B+L-1)
        # A single carry with vertical residue a-1; remaining residue r+1.
        T=L-1;e=(q-d-h*B)//h-T
        return e>=0 and r+1<=(k-1)*T+self.gain(T,e)
    def lengths(self,q,r,n):
        return tuple(L for L in range(1,min(n,q//self.h)+1) if self.has(q,r,n,L))
    def minlen(self,q,r,n):
        if (q,r,n)==(0,0,0):return 0
        for L in range(1,min(n,q//self.h)+1):
            if self.has(q,r,n,L):return L
        return -1
    def subtract(self,z,u):
        q,r,n=z;Q,R,N=u
        rr=r-R
        if rr<0:return q-Q-self.d,rr+self.a,n-N
        return q-Q,rr,n-N
    def atoms_below(self,z):
        q,r,n=z
        for Q in range(self.h,q+1):
            for R in range(self.a):
                for N in range(1,n+1):
                    if self.atom(Q,R,N) and self.member(*self.subtract(z,(Q,R,N))):yield Q,R,N
    def obstruction(self,z,C,debug=False):
        # Return exact R-components if any component lacks a length<=C.
        atoms=list(self.atoms_below(z));N=len(atoms)
        if N<=1:return None
        short=[self.minlen(*self.subtract(z,u))+1<=C for u in atoms]
        if all(short):return None
        # Only need explore components rooted at long vertices. If a short
        # vertex is reached the whole component is certified good.
        seen=set();bad=[]
        for i in range(N):
            if short[i] or i in seen:continue
            stack=[i];comp={i};good=False
            while stack and not good:
                j=stack.pop();rem=self.subtract(z,atoms[j])
                for k,v in enumerate(atoms):
                    if k in comp:continue
                    if self.member(*self.subtract(rem,v)):
                        if short[k] or k in seen:good=True;break
                        comp.add(k);stack.append(k)
            if not good:
                if len(comp)==N:return None
                if debug:return [(atoms[i],self.minlen(*self.subtract(z,atoms[i]))+1) for i in comp],[(atoms[i],self.minlen(*self.subtract(z,atoms[i]))+1) for i in range(N) if i not in comp]
                return True
            seen.update(comp)
        return None

    def reference(self,Q,N):
        # Exact set-of-lengths DP for all canonical q<=Q, n<=N.
        # Atoms added in quotient-positive order, including all residues.
        A=[]
        for q in range(self.h,Q+1):
            for r in range(self.a):
                for n in range(1,N+1):
                    if self.atom(q,r,n):A.append((q,r,n))
        dp=[[[0]*(N+1) for _ in range(self.a)] for _ in range(Q+1)]
        dp[0][0][0]=1
        for q in range(self.h,Q+1):
            for r in range(self.a):
                for p,s,t in A:
                    if p>q:break
                    q0,r0,_=self.subtract((q,r,N),(p,s,t))
                    if q0<0:continue
                    row=dp[q0][r0];out=dp[q][r]
                    for n in range(t,N+1):out[n]|=row[n-t]<<1
        return dp

if __name__=='__main__':
    import random
    random.seed(71006)
    tested=0;cells=0
    for a in range(2,12):
        for k in range(1,a):
            h=random.randrange(1,4);d=random.choice([d for d in range(1,8) if gcd(a,d)==1])
            M=Matching(a,k,h,d)
            Q=min(22,4*h*(M.B+1)+2*d);N=min(22,3*k*M.B+3)
            dp=M.reference(Q,N)
            for q in range(h,Q+1):
                for r in range(a):
                    for n in range(1,N+1):
                        expect=sum(1<<l for l in M.lengths(q,r,n))
                        assert dp[q][r][n]==expect,(a,k,h,d,q,r,n,bin(dp[q][r][n]),bin(expect))
                        cells+=1
            tested+=1
            print('PASS',a,k,h,d,'cells',cells,flush=True)
    print(tested,'parameter choices',cells,'exact length cells PASS',flush=True)
