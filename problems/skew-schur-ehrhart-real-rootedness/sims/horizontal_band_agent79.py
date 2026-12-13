#!/usr/bin/env python3
"""Exact local magic constants and independent band-decomposition diagnostic.
Usage: python3 horizontal_band_agent79.py [max_k] (default 9)
No nonstandard packages or numerical root tests.
"""
from math import comb, factorial
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from random import Random
import sys

def ideals(h,w):
    return sorted((sum(((1<<a)-1)<<(i*w) for i,a in enumerate(l))
                   for l in combinations(range(h+w),h)
                   for l in [tuple(x-i for i,x in enumerate(l))[::-1]]),
                  key=lambda m:(m.bit_count(),m))

def polybinoms(d):
    polys=[[Q(1)]]
    for l in range(1,d+1):
        p=polys[-1]; q=[Q(0)]*(len(p)+1)
        for i,c in enumerate(p):
            q[i]-=Q(l-1,l)*c; q[i+1]+=c/l
        polys.append(q)
    return polys

def magic(c,a):
    d=len(c)-1
    return [sum((-1)**(j-i)*comb(d-i,j-i)*c[i]*a**i
                for i in range(j+1)) for j in range(d+1)]

def allpolys(h,w):
    I=ideals(h,w);D=h*w; f=factorial(D)
    B=[[int(c*f) for c in p] for p in polybinoms(D)]
    # N_l = count of strict chains between fixed endpoint ideals.
    n=len(I);low=[[j for j in range(i) if I[j]&I[i]==I[j]] for i in range(n)]
    Om={}
    for i in range(n):
        cnt={i:[1]}
        for j in low[i][::-1]:
            d=(I[i]^I[j]).bit_count();C=[0]*(d+1)
            for z in low[i]+[i]:
                if z>j and I[j]&I[z]==I[j] and z in cnt:
                    for l,v in enumerate(cnt[z]):C[l+1]+=v
            cnt[j]=C
        for j,C in cnt.items():
            p=[0]*len(C)
            for l,v in enumerate(C):
                for t,b in enumerate(B[l]):p[t]+=v*b
            Om[j,i]=p
    for i in range(n):
        for j in low[i]+[i]:
            d=(I[i]^I[j]).bit_count()
            mid=[z for z in low[i]+[i] if z>=j and I[j]&I[z]==I[j]]
            for e in mid:
                p=[0]*(d+1)
                for z in mid:
                    if I[z]&I[e]==I[z]:
                        for a,b in enumerate(Om[z,i]):p[a]+=b
                yield d,p,(I[j],I[e],I[i])

def local(k):
    count=0;worst=1;witness=None
    for h in range(1,k//2+1):
        for d,p,sh in allpolys(h,k-h):
            count+=1
            assert min(p)>=0 and p[-1]>0
            assert all((j+1)**2*p[j+1]>=p[j] for j in range(d))
            a=worst
            while not all(c>=0 for c in magic(p,a)):a+=1
            if a>worst:worst=a;witness=(h,k-h,sh)
    print("local",k,"triples",count,"gap",worst,"witness",witness,flush=True)
    return count,worst

def det(A):
    A=[list(a) for a in A];n=len(A);prev=1;sign=1
    for k in range(n-1):
        if A[k][k]==0:
            i=next((i for i in range(k+1,n) if A[i][k]),None)
            if i is None:return 0
            A[k],A[i]=A[i],A[k];sign=-sign
        a=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z=A[i][j]*a-A[i][k]*A[k][j]
                assert z%prev==0
                A[i][j]=z//prev
        prev=a
        for i in range(k+1,n):A[i][k]=0
    return sign*A[-1][-1]

def hfun(s,k):return comb(s+k-1,k-1) if s>=0 else 0

def shape(r,rng,lim):
    w=[rng.randint(1,lim) for i in range(r)]
    o=[rng.randint(1,min(w[i],w[i+1])) for i in range(r-1)]
    l=[0]*r;m=[0]*r;l[-1]=w[-1]
    for i in range(r-2,-1,-1):m[i]=l[i+1]-o[i];l[i]=m[i]+w[i]
    return tuple(l),tuple(m)

def bands(lam,mu,k):
    r=len(lam);marks=sorted(set(lam+mu))
    pairs=list(zip(marks,marks[1:]));V=[]
    for i in range(r-1,-1,-1):
        for j in range(1,k):
            lo=max(mu[i],lam[i+k-j] if i+k-j<r else 0)
            hi=min(lam[i],mu[i-j] if i-j>=0 else lam[0])
            if lo>hi:return None
            if lo<hi:V.append((i,j-i-1,lo,hi))
    for a,b in pairs:
        M=sum(x>a for x in mu);L=sum(x>a for x in lam)
        aset={(i,q) for i in range(M,L) for q in range(-M,k-L)}
        bset={(i,q) for i,q,lo,hi in V if lo<=a<b<=hi}
        assert aset==bset
    pred=[tuple(i for i,v in enumerate(V[:j]) if v[0]>=w[0] and v[1]<=w[1])
          for j,w in enumerate(V)]
    allowed=[tuple(s for s,(a,b) in enumerate(pairs) if lo<=a<b<=hi)
             for _,_,lo,hi in V]
    return V,pairs,pred,allowed

def compare(lam,mu,k,ns):
    data=bands(lam,mu,k)
    if data is None:return None
    V,pairs,pred,allowed=data;D=len(V);counts=[0]*len(ns);leaves=0
    @lru_cache(None)
    def F(s,group,t):
        a,b=pairs[s]
        pr=[tuple(z for z in range(j) if group[z] in pred[w]) for j,w in enumerate(group)]
        chosen=[]
        def go(j):
            if j==len(group):return 1
            w=group[j];L=max([int(V[w][2]!=a)]+[chosen[z] for z in pr[j]])
            ans=0
            for v in range(L,t+1):
                chosen.append(v);ans+=go(j+1);chosen.pop()
            return ans
        return go(0)
    assignment=[]
    def go(j):
        nonlocal leaves
        if j==D:
            leaves+=1
            groups=[tuple(i for i,s1 in enumerate(assignment) if s1==s)
                    for s in range(len(pairs))]
            for g in groups:
                gg={(V[i][0],V[i][1]) for i in g}
                for i,q in gg:
                    for ii,qq in gg:
                        if ii<=i and q<=qq:
                            assert all((iii,qqq) in gg
                                       for iii in range(ii,i+1) for qqq in range(q,qq+1))
            for j,n in enumerate(ns):
                ans=1
                for s,g in enumerate(groups):
                    if g:
                        a,b=pairs[s];ans*=F(s,g,n*(b-a))
                counts[j]+=ans
            return
        low=max([0]+[assignment[i] for i in pred[j]])
        for s in allowed[j]:
            if s>=low:assignment.append(s);go(j+1);assignment.pop()
    go(0)
    expected=[det([[hfun(n*(a-b)+j-i,k) for j,b in enumerate(mu)]
                   for i,a in enumerate(lam)]) for n in ns]
    assert counts==expected,(lam,mu,k,counts,expected)
    return D,leaves

def diagnostic():
    rng=Random(790136);count=leaves=0;dims=[]
    for _ in range(1000):
        r=rng.randint(1,5);k=rng.randint(2,6)
        lam,mu=shape(r,rng,rng.randint(1,3))
        data=bands(lam,mu,k)
        if data is None or len(data[0])>12:continue
        d,ll=compare(lam,mu,k,[1,2,3]);count+=1;leaves+=ll;dims.append(d)
    assert (count,leaves,max(dims))==(727,2224,12)
    print("PASS",count,"instances",3*count,"Jacobi-Trudi counts",leaves,"valid assignments")
if __name__=="__main__":
    diagnostic()
    known={2:(4,1),3:(10,3),4:(70,7),5:(210,10),6:(1526,15),
           7:(5376,20),8:(41448,26),9:(163119,32)}
    for k in range(2,int(sys.argv[1] if len(sys.argv)>1 else 9)+1):
        result=local(k)
        if k in known:assert result==known[k],(k,result,known[k])
