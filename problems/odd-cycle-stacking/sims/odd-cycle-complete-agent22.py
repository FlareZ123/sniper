#!/usr/bin/env python3
"""Construct an exact stack certificate at T on every odd cycle n>=7.
All operations use integer arithmetic. See odd-cycle-complete-agent22.md.
A certificate is a short prefix of legal moves and a last-exit move multiset.
"""
from collections import defaultdict, deque
from random import Random
import sys

def F(s): return 2*s-3 if s<=1 else s//2-s%2
def G(s): return 2*s-3 if s<=1 else s//2-1
def I(z): return 2*z+3*max(0,(2-z)//2)
def inward(c,arm,root,counts=None):
    m=0;active=False
    for i in range(len(arm)-1,-1,-1):
        v=arm[i];p=arm[i-1] if i else root
        active |= c[v]>0
        if not active:continue
        s=c[v]+m;m=F(s)
        a=(2*s-m)//3;b=(s-2*m)//3
        assert a>=1 and b>=0 and 2*a-b==s and a-2*b==m
        if counts is not None:counts[v,p]+=a;counts[p,v]+=b
    return m

def outward(c,source,arm,z,counts=None,extra=0):
    assert extra>=0 and extra%3==0
    for i in range(len(arm)-1,-1,-1):
        v=arm[i];u=arm[i-1] if i else source
        q=max(0,(2-z)//2);p=z+2*q;cost=2*p-q
        assert p>=1 and q>=0 and cost==I(z) and p-2*q==z
        if counts is not None:
            j=extra//3 if i==0 else 0
            counts[u,v]+=p+2*j;counts[v,u]+=q+j
        z=cost-c[u] if i else cost
    return z

def verify(original,prefix,counts,target):
    N=len(original);c=original.copy()
    for u,v in prefix:
        assert (u-v)%N in (1,N-1) and c[u]>=2
        c[u]-=2;c[v]+=1
    incoming=defaultdict(list);active=set()
    for (u,v),k in counts.items():
        assert k>=0 and (u-v)%N in (1,N-1)
        if not k:continue
        c[u]-=2*k;c[v]+=k;incoming[v].append(u);active.update((u,v))
    assert c[target]>0 and sum(c)==c[target] and all(x>=0 for x in c)
    reach={target};q=deque([target])
    while q:
        v=q.popleft()
        for u in incoming[v]:
            if u not in reach:reach.add(u);q.append(u)
    assert active<=reach
    return c[target]

def construct(original):
    N=len(original);n=N//2;b=1<<n;T=5*b//2-3;h=b//4-3*n-3
    assert N==2*n+1 and n>=7 and sum(original)==T and min(original)>=0 and h>=8
    c=original.copy();prefix=[];counts=defaultdict(int)
    def move(u,v):
        assert c[u]>=2 and (u-v)%N in (1,N-1)
        c[u]-=2;c[v]+=1;prefix.append((u,v))
    def arms(r):return [(r+i)%N for i in range(1,n+1)],[(r-i)%N for i in range(1,n+1)]
    def mass(A):return sum(original[i] for i in A)
    roots=[]
    for r in range(N):
        A,B=arms(r)
        if original[r]>=4 and max(mass(A),mass(B))<=T-b-h:roots.append(r)
    assert roots
    r=max(roots,key=lambda r:original[r]);x=c[r];A,B=arms(r);a=A[-1];bb=B[-1]
    mA,mB=mass(A),mass(B);tA,tB=c[a],c[bb]
    assert x>=4 and max(tA,tB)<=x and x+min(mA,mB)>=b+h
    def done(target,branch):
        verify(original,prefix,counts,target)
        return prefix,dict(counts),target,branch
    def inward_root(branch):
        z=x+inward(c,A,r,counts)+inward(c,B,r,counts)
        assert z>0
        return done(r,branch)
    good=lambda t:t==0 or t==2 or t>=4
    if sorted((tA,tB))==[0,1]:
        if tA==0:A,B=B,A;a,bb=bb,a;mA,mB=mB,mA
        U=outward(c,r,A,1);W=outward(c,r,A,0);V=outward(c,r,B,1);M=inward(c,B,r)
        K=[U-M,W-M,U+V]
        assert len({k%3 for k in K})==3 and K[0]<=x+2 and K[2]<=x+2
        if K[1]<=x+2:
            i=next(i for i,k in enumerate(K) if (x-k)%3==0)
            extra=x-K[i];assert extra>=0
            if i<2:
                inward(c,B,r,counts);outward(c,r,A,1-i,counts,extra)
                return done(a,'singleton-residue')
            outward(c,r,A,1,counts,extra);outward(c,r,B,1,counts);counts[a,bb]+=1
            return done(bb,'singleton-residue')
        assert W>=4 and M>=0 and mB-M>=b-1
        if mA>=b-2:return inward_root('singleton-inward')
        assert x>=h+3
        y=B[0];right=B[1:]+[a]
        for z1,z2 in ((1,1),(-1,1),(1,-1)):
            R1=x-outward(c,r,A,z1);R2=c[y]-outward(c,y,right,z2)
            assert R1>=6 and R2>=-3
            if (R1-R2)%3:continue
            p=(-R2)%3
            if R2+p<0:p+=3
            assert p<=3 and R1-2*p>=0
            counts[r,y]+=p
            outward(c,r,A,z1,counts,R1-2*p)
            outward(c,y,right,z2,counts,R2+p)
            return done(a,'singleton-two-reservoir')
        raise AssertionError('no residue')
    if not (good(c[a]) and good(c[bb])):
        if c[a]>=6 or c[bb]>=6:
            u,v=(a,bb) if c[a]>=6 else (bb,a)
            assert c[v] in (1,3)
            move(u,v)
        elif c[a]>0 and c[bb]>0:
            for u,v in ((a,bb),(bb,a)):
                if c[u]>=4:move(u,v);move(u,v);move(v,u)
            q=deque([((c[a],c[bb]),[])])
            seen=set()
            while q:
                (s,t),p=q.popleft()
                if (s,t) in seen:continue
                seen.add((s,t))
                if (s,t) in ((2,0),(0,2),(1,1)):
                    for u,v in p:move(u,v)
                    break
                if s>=2:q.append(((s-2,t+1),p+[(a,bb)]))
                if t>=2:q.append(((s+1,t-2),p+[(bb,a)]))
            else:raise AssertionError('tip normalization')
        else:
            u,v=(a,bb) if c[a] else (bb,a)
            assert c[u]==3
            move(u,v)
    if c[a]==c[bb]==1:
        assert tA<=5 and tB<=5
        C=outward(c,r,A,1,counts);counts[a,bb]+=1
        cc=c.copy();cc[bb]+=1
        M=inward(cc,B,r,counts)
        assert x-C+M>0
        return done(r,'sweep')
    assert good(c[a]) and good(c[bb])
    L1=tA-(F(c[a]) if c[a] else 0);L2=tB-(F(c[bb]) if c[bb] else 0)
    assert 2*L1<=tA+5 and 2*L2<=tB+5
    D1=-inward(c,A,r);D2=-inward(c,B,r)
    if x>D1+D2:return inward_root('good-inward')
    assert D1>0 and D2>0,('one debt contradiction',n,original,r,D1,D2,L1,L2)
    assert L1+L2>=b//2+1 and tA+tB>=b-8 and x>=b//2-4
    c=original.copy();prefix.clear()
    if c[a]<32:
        while c[a]<32:move(bb,a)
    if c[bb]<32:
        while c[bb]<32:move(a,bb)
    assert c[a]>=32 and c[bb]>=32
    return inward_root('tip-redistribution')

def test(runs=5000):
    rng=Random(221204);branches=defaultdict(int)
    for n in range(7,25):
        N=2*n+1;T=5*(1<<n)//2-3
        for k in range(runs):
            c=[0]*N;left=T
            mode=k%5
            if mode==0:
                for _ in range(rng.randrange(1,N+1)):
                    p=rng.randrange(left+1);c[rng.randrange(N)]+=p;left-=p
                c[rng.randrange(N)]+=left
            elif mode==1:
                c=[rng.randrange(4) for _ in range(N)];left=T-sum(c)
                for _ in range(rng.randrange(1,5)):
                    p=rng.randrange(left+1);c[rng.randrange(N)]+=p;left-=p
                c[rng.randrange(N)]+=left
            elif mode==2:
                cuts=sorted([0,T]+[rng.randrange(T+1) for _ in range(N-1)])
                c=[b-a for a,b in zip(cuts,cuts[1:])]
            elif mode==3:
                for _ in range(rng.randrange(1,7)):
                    c[rng.randrange(N)]+=1;left-=1
                c[0]+=left
            else:
                for i in (0,n,n+1):
                    p=rng.randrange(left+1);c[i]+=p;left-=p
                c[rng.randrange(N)]+=left
            *_,branch=construct(c);branches[branch]+=1
    print('PASS',sum(branches.values()),dict(branches))

if __name__=='__main__':test(int(sys.argv[1]) if len(sys.argv)>1 else 5000)
