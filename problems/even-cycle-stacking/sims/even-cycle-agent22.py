#!/usr/bin/env python3
"""Exact move-multiset witnesses for the unrestricted even-cycle theorem.
See even-cycle-complete-agent22.md. Analytic cases for n>=5; small orders
can use the separate exhaustive C++ certificate. All arithmetic is integral.
"""
from collections import defaultdict, deque, Counter
from random import Random
import sys

def F(s): return 2*s-3 if s<=1 else s//2-s%2
def G(s): return 2*s-3 if s<=1 else s//2-1
def I(z): return 2*z+3*max(0,(2-z)//2)

def inward(c, path, source, tip=None, counts=None):
    """path from source to near/remote tip. tip=None: ordinary c counts.
    Integer tip: force endpoint active with this effective count (can be zero).
    """
    m=0; active=False
    for i in range(len(path)-1,-1,-1):
        v=path[i];u=path[i-1] if i else source
        if i==len(path)-1 and tip is not None:
            value=tip;active=True
        else:value=c[v];active|=value>0
        if not active:continue
        s=value+m;m=F(s)
        a=(2*s-m)//3;b=(s-2*m)//3
        assert a>=1 and b>=0 and 2*a-b==s and a-2*b==m
        if counts is not None:counts[v,u]+=a;counts[u,v]+=b
    return m

def outward(c,source,path,z,counts=None,extra=0):
    assert extra>=0 and extra%3==0
    for i in range(len(path)-1,-1,-1):
        v=path[i];u=path[i-1] if i else source
        q=max(0,(2-z)//2);p=z+2*q;cost=2*p-q
        assert p>=1 and q>=0 and p-2*q==z
        if counts is not None:
            k=extra//3 if i==0 else 0
            counts[u,v]+=p+2*k;counts[v,u]+=q+k
        z=cost-c[u] if i else cost
    return z

def verify(c,counts,target):
    n=len(c);d=list(c);pred=defaultdict(list);active=set()
    for (u,v),k in counts.items():
        assert k>=0 and (u-v)%n in (1,n-1)
        if k:d[u]-=2*k;d[v]+=k;pred[v].append(u);active.update((u,v))
    assert d[target]>0 and sum(d)==d[target] and min(d)>=0
    seen={target};q=deque([target])
    while q:
        v=q.popleft()
        for u in pred[v]:
            if u not in seen:seen.add(u);q.append(u)
    assert active<=seen
    return d[target]

def construct(c,root=None):
    N=len(c);n=N//2;b=1<<n;T=2*b-1
    assert N==2*n and n>=5 and sum(c)==T and min(c)>=0
    def arms(r):return ([ (r+i)%N for i in range(1,n) ],[ (r-i)%N for i in range(1,n) ])
    def mass(A):return sum(c[v] for v in A)
    if root is None:
        rs=[r for r in range(N) if c[r]>c[(r+n)%N] and c[r]+min(map(mass,arms(r)))>=b]
        assert rs
        root=max(rs,key=lambda r:c[r])
    r=root;s=(r+n)%N;x=c[r];t=c[s]
    A,B=arms(r);mA,mB=mass(A),mass(B);m=mA+mB
    assert x>t and x+min(mA,mB)>=b and max(mA,mB)+t<=b-1
    paths=(A+[s],B+[s]);counts=defaultdict(int)
    def done(target,branch):
        return dict(counts),target,branch,verify(c,counts,target)
    def split_score(p):
        q=t-p
        return x+inward(c,paths[0] if p else A,r,p if p else None)+inward(c,paths[1] if q else B,r,q if q else None)
    def split(p,branch):
        q=t-p;assert 0<=p<=t and split_score(p)>0
        inward(c,paths[0] if p else A,r,p if p else None,counts)
        inward(c,paths[1] if q else B,r,q if q else None,counts)
        return done(r,branch)
    def sweep(i,z,branch):
        assert t+z>=0
        K=outward(c,r,paths[i],z)
        M=inward(c,paths[1-i],r,t+z)
        assert x-K+M>0
        outward(c,r,paths[i],z,counts);inward(c,paths[1-i],r,t+z,counts)
        return done(r,branch)
    def single(i,z,branch):
        assert t+z>0
        other=(A,B)[1-i];M=inward(c,other,r)
        K=outward(c,r,paths[i],z)-M
        assert K<=x and (x-K)%3==0
        inward(c,other,r,counts=counts);outward(c,r,paths[i],z,counts,x-K)
        return done(s,branch)
    def double(z,w,branch):
        assert t+z+w>0
        K=outward(c,r,paths[0],z)+outward(c,r,paths[1],w)
        assert K<=x and (x-K)%3==0
        outward(c,r,paths[0],z,counts,x-K);outward(c,r,paths[1],w,counts)
        return done(s,branch)
    if t==1:
        if mA==b-2:return split(1,'singleton-long')
        if mB==b-2:return split(0,'singleton-long')
        return sweep(0,1,'singleton-sweep')
    if t==3:
        M=inward(c,B,r)
        for z in (-1,1):
            K=outward(c,r,paths[0],z)-M
            assert K<=x+2
            if (x-K)%3==0:return single(0,z,'triple-single')
        ks=[(outward(c,r,paths[0],z)+outward(c,r,paths[1],-z),z) for z in (-1,1)]
        K,z=min(ks)
        assert (x-K)%3==0 and K<=x+3
        if K<=x:return double(z,-z,'triple-double')
        assert x==4 and mA==mB==b-4 and c[A[-1]]>0
        return split(3,'triple-tight')
    if t%2==0:
        if t<=4:p=t
        elif t==6:p=2 if mA>=mB else 4
        else:p=4
        return split(p,'even-split')
    if t==5:
        if split_score(5)>0:return split(5,'five-split')
        assert m<=3 and x>=2*b-9
        for z in (-1,-2,-3):
            K=outward(c,r,paths[0],-1)+outward(c,r,paths[1],z)
            assert K<=x+2
            if (x-K)%3==0:return double(-1,z,'five-double')
        raise AssertionError('missing residue')
    if t==7:return split(7 if mA<=mB else 0,'seven-split')
    if t==9:return split(2 if mA>=mB else 7,'nine-split')
    if t in (11,13):p=4
    else:p=8
    return split(p,'large-odd-split')

def composition(s,l,rng,mode):
    if mode==0:
        a=[0]*l;a[rng.randrange(l)]=s;return a
    if mode==1:
        a=[0]*l
        for _ in range(rng.randrange(1,l+1)):
            p=rng.randrange(s+1);a[rng.randrange(l)]+=p;s-=p
        a[rng.randrange(l)]+=s;return a
    cuts=sorted([0,s]+[rng.randrange(s+1) for _ in range(l-1)])
    return [y-x for x,y in zip(cuts,cuts[1:])]

def tests():
    rng=Random(220262);stats=Counter();N=0
    for n in range(5,25):
        b=1<<n;T=2*b-1
        for j in range(6000):
            if j%6==0:
                c=composition(T,2*n,rng,j%3);r=None
            else:
                t=rng.randrange(min(20,b-1)+1) if j%4 else rng.randrange(b)
                K=b-1-t
                # independently sample the entire admissible arm mass rectangle,
                # heavily bias to extremal small/large masses in half the tests.
                a=rng.randrange(K+1) if j%3 else rng.choice([0,min(1,K),min(2,K),K,max(0,K-1)])
                d=rng.randrange(K+1) if j%3 else rng.choice([0,min(1,K),min(2,K),K,max(0,K-1)])
                x=T-t-a-d;r=0
                A=composition(a,n-1,rng,j%3);B=composition(d,n-1,rng,(j+1)%3)
                c=[x]+A+[t]+B[::-1]
            _,_,branch,_=construct(c,r);stats[branch]+=1;N+=1
        # All near-tight singleton/t=3,5 concentrated extreme profiles.
        for t in (1,3,5,6,7,9,11,13,15,17,19):
            K=b-1-t
            if K<0:continue
            for a in range(min(4,K)+1):
                for d in (0,min(1,K),min(2,K),K,max(0,K-1)):
                    for i in (0,n-2):
                        for k in (0,n-2):
                            A=[0]*(n-1);B=A.copy();A[i]=a;B[k]=d
                            c=[T-t-a-d]+A+[t]+B[::-1]
                            _,_,branch,_=construct(c,0);stats[branch]+=1;N+=1
        # Exceptional t=3 exact-tight example and t=5 slack examples.
        c=[4]+[0]*(n-2)+[b-4]+[3,b-4]+[0]*(n-2)
        _,_,branch,_=construct(c,0);stats[branch]+=1;N+=1
    print(N,'full witnesses PASS',dict(sorted(stats.items())))
if __name__=='__main__':tests()
