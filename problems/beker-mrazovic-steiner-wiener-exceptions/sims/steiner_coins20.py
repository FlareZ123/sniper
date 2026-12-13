#!/usr/bin/env python3
"""Exact diagnostics of balanced finite-difference ladders and near-star gaps.
Finite checks complement, not replace, the all-k proof."""
from math import comb
from functools import lru_cache

M=16

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def G(n,k):return (n-1)*C(n-1,k-1)
def H(n,k):return (k-1)*C(n+1,k+1)
def F(n,k,a):return C(n,k)-C(a,k)-C(n-a,k)-C(n-1,k-1)

def steps(r,l):
    return [1<<((l+i)//r) for i in range(r)]

def sw(n,k,r,l):
    d=steps(r,l); h=min(d); v=sum(x!=h for x in d);u=r-v
    even=odd=0
    for a in range(u+1):
        for b in range(v+1):
            value=C(u,a)*C(v,b)*F(n,k,1+h*(a+2*b))
            if (a+b)%2:odd+=value
            else:even+=value
    cost=(1<<(r-2))*(2+sum(d)) if r>=2 else 1+d[0]
    return odd-even,even,cost

def check_ladder(n,k):
    t=n.bit_length()-1
    baseline=G(n,k);cost=0;weights=[]
    for r in range(k,1,-1):
        A=C(n,k-r); row=[]
        for l in range(t+1):
            d=steps(r,l)
            prod=1
            for a in d:prod*=a
            assert prod==1<<l
            assert 1+sum(d)<=n//(8*k)
            w,b,c=sw(n,k,r,l)
            assert (1<<l)*A<=2*w and w<=2*(1<<l)*A
            if r==k:assert w==2*(1<<l)
            row.append(w);baseline+=M*b;cost+=M*c
        weights.append(row)
    assert 4096*k*cost<=n
    row=[]
    h1=(n//(16*M*k)).bit_length()-1
    for l in range(h1+1):
        w,b,c=sw(n,k,1,l)
        A=C(n,k-1)
        assert (1<<l)*A<=2*w and w<=2*(1<<l)*A and b==0
        row.append(w);cost+=M*c
    weights.append(row)
    assert cost<=n-1
    W=0
    for w in weights[0]:
        assert w%2==0 and w<=W+2
        W+=M*w
    q=weights[1][0];assert q==n-k-1 and q%2 and W>=2*q
    length=W-q
    for ir,row in enumerate(weights[1:]):
        for il,w in enumerate(row):
            copies=M-1 if ir==il==0 else M
            assert w<=length+1
            length+=copies*w
    assert 64*k*length>=n*C(n,k-1)
    return baseline+q,length,cost

def check_lower(k):
    order=0;length=0;profiles=0;overlap=0
    for n in range(k-1,2*k+1):
        gap=G(n+1,k)-H(n,k)-1
        assert gap>=0
        order+=gap
    T=C(2*k+1,k)
    assert order*(k+2)==3*k*T-(k+2)**2
    for n in range(k+1,2*k+2):
        f=F(n,k,2);assert f==C(n-2,k-1)>0
        assert H(n-1,k)<G(n,k) and G(n,k)+k*f<=G(n+1,k)
        length+=k*f
        profiles+=C(k-1+n//2-1,k-1)
        overlap+=max(0,G(n,k)+k*f-1-H(n,k)) if n<=2*k else 0
    D=C(2*k,k)
    assert length==k*D and profiles<=D-5 and overlap<=3
    assert C(2*k-2,k-1)<k*D//2
    return order+length-profiles-overlap

@lru_cache(None)
def spectra(n,k,s):
    if s==1:return {0}
    ans=set()
    for a in range(1,s):
        w=F(n,k,a)
        ans.update(x+y+w for x in spectra(n,k,a) for y in spectra(n,k,s-a))
    return ans

if __name__=='__main__':
    for k in range(4,104,2):check_lower(k)
    print('50 exact lower bound families',flush=True)
    for k in [4,6,8,12,16,24]:
        n=(1<<(k+60))*k**4
        z=1<<n.bit_length()
        for u in [n,z-2]:
            a,L,c=check_ladder(u,k);b,_,_=check_ladder(u+2,k)
            assert a<=b<=a+L+1
        print('ladder',k,'threshold bits',n.bit_length(),'budget fraction',float(c/u),flush=True)
    for k in [4,6,8]:
        for n in range(k+1,2*k+2):
            if n>15:continue
            f=F(n,k,2);s=spectra(n,k,n)
            assert sum(0<=x<k*f for x in s)<=C(k-1+n//2-1,k-1)
    print('small rooted-tree spectra checks pass',flush=True)
