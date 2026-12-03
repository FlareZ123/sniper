#!/usr/bin/env python3
"""Exact diagnostics for first-threshold and N=2 all-radius ball envelopes.
Standard library only. Proof is analytic; this is not a computational premise.
"""
from itertools import product, combinations, accumulate
from math import comb
from random import Random
from collections import Counter

def diamond(k, R):
    if R < 0: return 0
    return sum(2**j * comb(k,j) * comb(R,j) for j in range(min(k,R)+1))

def sizes(w,k):
    q,b=divmod(w,k)
    return [q]*(k-b)+[q+1]*b

def elementary(ns):
    e=[1]
    for n in ns:
        e.append(0)
        for j in range(len(e)-1,0,-1):e[j]+=n*e[j-1]
    return e

def envelope2(w,k,R):
    if k==0:return sum(comb(w,r) for r in range(min(w,R)+1)) if R>=0 else 0
    return sum(c*comb(w-j,r-j)*diamond(k-j,(R-r)//2)
               for j,c in enumerate(elementary(sizes(w,k)))
               for r in range(j,w+1))

def band_spheres(g,N,R):
    c=[0]*(R+1)
    for j in range(g):
        for p in product(*(range(1,N+1) if i<j else ([0] if i==j else range(N)) for i in range(g))):
            for m in range(-R,R+1):
                x=tuple(m+u for u in p)
                d=sum(map(abs,x))
                if d<=R:
                    assert all(1-N<=x[i]-x[j]<=N for i in range(g) for j in range(i+1,g))
                    c[d]+=1
    return c

def convolution(a,b,R):
    return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(R+1)]

def product_band(w,k,N,R):
    p=[1]+[0]*R
    for g in sizes(w,k):p=convolution(p,band_spheres(g,N,R),R)
    return list(accumulate(p))

def random_poset(w,l,rng,prob):
    rem=[l]*w;seq=[]
    while sum(rem):
        i=rng.choice([i for i in range(w) if rem[i]]);seq.append(i*l+l-rem[i]);rem[i]-=1
    n=w*l;pred=[0]*n
    for i in range(w):
        for j in range(l):pred[i*l+j]=sum(1<<(i*l+s) for s in range(j))
    for a,b in combinations(seq,2):
        if a//l!=b//l and rng.random()<prob:pred[b]|=1<<a
    for b in seq:
        m=pred[b]
        while m:
            a=(m&-m).bit_length()-1;m&=m-1;pred[b]|=pred[a]
    return pred

def thickness(pred,N,k):
    n=len(pred);comp=[pred[i]|(1<<i) for i in range(n)]
    for i,p in enumerate(pred):
        while p:
            j=(p&-p).bit_length()-1;p&=p-1;comp[j]|=1<<i
    cs=[]
    def chain(l,mask,forbid):
        if l==N:cs.append((mask,forbid));return
        for i in range(n):
            if mask&~pred[i]==0:chain(l+1,mask|1<<i,forbid|comp[i])
    chain(0,0,0)
    def bad(start,depth,forbid):
        if depth==k+1:return True
        for j in range(start,len(cs)):
            if not(cs[j][0]&forbid) and bad(j+1,depth+1,forbid|cs[j][1]):return True
        return False
    return not bad(0,0,0)

def ideals(pred,w,l):
    masks=[]
    for x in product(range(l+1),repeat=w):
        m=sum(((1<<x[i])-1)<<(l*i) for i in range(w))
        if all(not(m>>i&1) or pred[i]&~m==0 for i in range(w*l)):masks.append(m)
    return masks

def pure_mixed_bound(pred, mixed, old, k, p):
    n=len(pred);ans=0
    for a in range(1<<n):
        if a&~mixed:continue
        if any((a>>i&1) and pred[i]&a for i in range(n)):continue
        j=a.bit_count()
        assert j<=k
        ans+=diamond(k-j,p)
    return ans

def direct_ideals(pred):
    n=len(pred)
    return [m for m in range(1<<n) if all(not(m>>i&1) or pred[i]&~m==0 for i in range(n))]

def run():
    param=0
    for w in range(1,8):
        for k in range(1,w+1):
            ns=sizes(w,k);tau=sum(comb(n,2) for n in ns)
            b=product_band(w,k,2,18)
            for r in range(19):
                assert b[r]==envelope2(w,k,r),(w,k,r,b[r],envelope2(w,k,r))
                param+=1
            for N in range(2,5):
                b=product_band(w,k,N,N)
                for r in range(N):assert b[r]==diamond(w,r)
                assert b[N]==diamond(w,N)-2*(w-k)-(N-1)*tau,(w,k,N,b[N])
                param+=N+1
    rng=Random(20261203);cases=centers=radial=0
    for w,l in [(2,3),(3,3),(3,4),(4,3)]:
        for trial in range(100):
            pred=random_poset(w,l,rng,rng.choice([.02,.08,.2,.4]))
            I=ideals(pred,w,l)
            for N in [2,3]:
                k=next(k for k in range(w+1) if thickness(pred,N,k))
                for O in I:
                    counts=Counter((O^J).bit_count() for J in I)
                    tot=0
                    for R in range(w*l+1):
                        tot+=counts[R]
                        if N==2:assert tot<=envelope2(w,k,R),(w,l,k,R,tot)
                        elif R<N:assert tot<=diamond(w,R)
                        elif R==N and k:
                            tau=sum(comb(n,2) for n in sizes(w,k))
                            assert tot<=diamond(w,N)-2*(w-k)-(N-1)*tau
                        radial+=1
                    centers+=1
                cases+=1
    mixcases=0
    for trial in range(600):
        w,l=rng.choice([(2,3),(3,2),(3,3)])
        pred=random_poset(w,l,rng,rng.random()/2);n=len(pred)
        k=max(a.bit_count() for a in range(1<<n) if all(not(a>>i&1) or not(pred[i]&a) for i in range(n)))
        mixed=rng.randrange(1<<n);old=rng.randrange(1<<n)&~mixed
        I=direct_ideals(pred)
        for p in range(n+1):
            actual=sum(((m^old)&~mixed).bit_count()<=p for m in I)
            assert actual<=pure_mixed_bound(pred,mixed,old,k,p)
            mixcases+=1
    print('PASS parameter/radius cases',param,'poset/threshold cases',cases,'centers',centers,'radial comparisons',radial,'abstract marked checks',mixcases)

if __name__=='__main__':run()
