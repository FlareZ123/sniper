#!/usr/bin/env python3
"""Independent literal checks for the binary transition-sensitive sweep.
No external packages. Checks local and paired charges, all interval demand
bounds, and the constructive horizon over small binary words. These tests are
diagnostics; the manuscript proves the unbounded statements.
"""
from itertools import product
from bisect import bisect_right
from random import Random

def prefix(w):
    t = [0]
    for v in w:
        t.append(t[-1]+v)
    return t

def distance(t, i, j):
    if i < j:
        return t[j] - t[i]
    if i > j:
        return t[i+1] - t[j+1]
    return 0

def literal_step(w,t,p,r):
    n=len(w)
    c=max(i for i in range(p,n) if distance(t,i,p)<=r)
    e=max(i for i in range(c,n) if distance(t,c,i)<=r)
    return c,e+1

def trans(w):
    return sum(a!=b for a,b in zip(w,w[1:]))

def binary_sweep(w,H):
    t=prefix(w);p=0;prev=None;count=0
    for r in range(H):
        c,j=literal_step(w,t,p,r)
        if j==len(w):
            return True,count
        a=t[p+1]+r-t[c+1]
        b=t[j]-(t[c]+r)
        d=2*r+1-(t[j]-t[p])
        q=trans(w[p:j])
        assert a in (0,1) and b in (1,2)
        assert d==1-w[p]+w[c]+a-b and d<=2
        if q==0:
            assert t[j]-t[p]==w[p]*(2*(r//w[p])+1)
        if r%2==0 and q==1:
            assert d<=1
        if r%2==0:
            prev=(p,d,q)
        else:
            assert prev is not None
            p0,d0,q0=prev
            assert d0+d<=2*trans(w[p0:j])
        p=j;count+=1
    if H%2==1:
        assert prev[1]<=2*prev[2]
    assert t[p]>=H*H-2*trans(w)
    return False,count

def interval_check(w):
    t=prefix(w);count=0
    for l in range(len(w)):
        for u in range(l,len(w)):
            d=min(max(distance(t,c,l),distance(t,c,u)) for c in range(l,u+1))
            s=t[u+1]-t[l];q=trans(w[l:u+1])
            for r in (d,d+1):
                assert s<=2*r+1+(r%2==0)+q
                count+=1
    return count

def exact_budget(w):
    n=len(w);t=prefix(w)
    for H in range(1,n+1):
        nxt=[[literal_step(w,t,p,r)[1] if p<n else n
              for p in range(n+1)] for r in range(H)]
        best=[0]*(1<<H)
        for mask in range(1,1<<H):
            rem=mask
            while rem:
                bit=rem&-rem; r=bit.bit_length()-1
                best[mask]=max(best[mask],nxt[r][best[mask^bit]])
                rem-=bit
            if best[mask]==n:
                return H
    raise AssertionError("all singleton schedule exists")

def test_word(w, check_exact=True):
    s=sum(w);q=trans(w);count=0
    for H in range(1, max(2, len(w)+1)):
        ok,z=binary_sweep(w,H);count+=z
        if s+2*q<=H*H:
            assert ok
        if ok:break
    B=exact_budget(w) if check_exact else None
    if B is not None:
        assert s<=B*B+(B+1)//2+q
        if q<=B//2:
            assert binary_sweep(w,B+1)[0]
    return count,interval_check(w)

def main():
    words=steps=arcs=0
    for n in range(1,13):
        for w in product((1,2),repeat=n):
            a,b=test_word(w);steps+=a;arcs+=b;words+=1
    rng=Random(111208)
    dense=0
    for _ in range(3000):
        n=rng.randrange(1,1000)
        w=[];v=rng.choice((1,2))
        while len(w)<n:
            run=min(n-len(w),rng.randrange(1,max(2,n//6+1)))
            w.extend([v]*run);v=3-v
        s=sum(w);q=trans(w);H=1
        while H*H<s+2*q:H+=1
        assert binary_sweep(w,H)[0]
        dense+=1
    print(f"PASS {words} binary words, {steps} nonfinal greedy steps, "
          f"{arcs} literal interval/radius tests, {dense} seeded long-run schedules")

def slot_profile(r):
    from math import inf
    out={}
    for c in (1,2):
        arms={0:0}
        for a in range(1,r+1):
            best=inf
            for tail in product((1,2),repeat=a-1):
                if c+sum(tail)<=r:
                    best=min(best,tail.count(1))
            if best<inf:arms[a]=best
        for a,x in arms.items():
            for b,y in arms.items():
                m=a+b+1
                val=x+y+(c==1)
                out[m]=min(out.get(m,inf),val)
    return out

def min_light_formula(r,v):
    if v<=0:return 0
    if r%2==0:
        return 2 if v==1 else 2*v-1
    return 1 if v==1 else 2*v-3

def envelope(B,l):
    q=sum(2*(r//2)+1 for r in range(B))
    o=B//2;e=B-1-o
    return q+min(B*B-q,2*l,(2*l+4*o)//3,(l+3*o+e)//2)

def allocate(B,l):
    o=B//2;v=[0]*B
    rem=l
    for r in range(1,B,2):
        if rem==0:break
        v[r]=2;rem-=1
    if rem:
        for r in range(2,B,2):
            if rem>=3:v[r]=2;rem-=3
            elif rem==2:v[r]=1;rem-=2;break
            else:break
    if rem>=2:
        for r in range(1,B):
            cap=(2*r+1)-(2*(r//2)+1)
            x=min(cap-v[r],rem//2)
            v[r]+=x;rem-=2*x
    blocks=[]
    for r,z in enumerate(v):
        k=r//2;s=r%2
        if z==0:
            w=[2]*(2*k+1);c=k
        elif z==1:
            a,b=k+1,k
            w=[2]*(a+b+1);c=a;w[c]=1
            if s==0:w[c-1]=1
        else:
            cap=k+s
            x=min(cap,z-1);y=z-x
            assert 1<=x<=cap and 1<=y<=cap
            a,b=k+x,k+y
            w=[2]*(a+b+1);c=a;w[c]=1
            for j in range(1,2*x-s):
                w[c-j]=1
            for j in range(1,2*y-s):
                w[c+j]=1
        t=prefix(w)
        assert max(distance(t,c,0),distance(t,c,len(w)-1))<=r
        blocks.append([w,c])
    n=sum(len(w) for w,c in blocks)
    assert n==envelope(B,l) and n>=l
    used=sum(w.count(1) for w,c in blocks)
    assert used<=l
    for w,c in blocks:
        for j in range(len(w)):
            if used<l and w[j]==2:w[j]=1;used+=1
    assert used==l
    for r,(w,c) in enumerate(blocks):
        t=prefix(w)
        assert max(distance(t,c,0),distance(t,c,len(w)-1))<=r
    return n

def histogram_checks():
    from math import inf
    profiles=[]
    for r in range(12):
        p=slot_profile(r);q=2*(r//2)+1
        for m,l in p.items():
            assert l==min_light_formula(r,m-q)
        assert max(p)==2*r+1
        profiles.append(p)
    dp={0:0};nchecks=0
    for B in range(1,13):
        new={}
        for m,l in dp.items():
            for m1,l1 in profiles[B-1].items():
                new[m+m1]=min(new.get(m+m1,inf),l+l1)
            new[m]=min(new.get(m,inf),l)
        dp=new
        for l in range(B*B+1):
            opt=max(m for m,cost in dp.items() if cost<=l)
            assert opt==envelope(B,l)
            assert allocate(B,l)==opt
            nchecks+=1
    rng=Random(111209)
    for _ in range(1000):
        B=rng.randrange(1,80);l=rng.randrange(B*B+1)
        assert allocate(B,l)==envelope(B,l)
    print(f"PASS {len(profiles)} literal slot profiles, {nchecks} exact histogram allocations, 1000 larger constructed witnesses")

if __name__=="__main__":
    main()
    histogram_checks()
