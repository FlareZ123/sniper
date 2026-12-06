#!/usr/bin/env python3
"""Exact threshold checks for near-half three-level spider profiles."""
from functools import lru_cache
from random import Random

def kvalues(R,a,w,b):
    return [a-((R+1-w)*b+(a+b-1)*(d-1))//R for d in range(1,R+1)]

def threshold(R,a,w,b):
    if a==1: return 0,None
    ks=kvalues(R,a,w,b)
    opts=[(0,None)]+[(d*k,d) for d,k in enumerate(ks,1) if k>=2 or (d==R==w and k==1)]
    return max(opts,key=lambda x:x[0])

def smallcost(w,b,counts):
    # exact marginal-gain rule, at most one nonzero small radius.
    full=0; remainders=[]; need=0
    for d,n in counts:
        q,r=divmod(d,w); full+=q*n; need+=d*n
        if r and n: remainders.append((r,n))
    take=min(full,b); need-=take*w; b-=take
    for r,n in sorted(remainders,reverse=True):
        take=min(n,b); need-=r*take; b-=take
    return need

def remain(counts,A):
    out=[]
    for d,n in sorted(counts,reverse=True):
        take=min(n,A); A-=take
        if d and n>take: out.append((d,n-take))
    return out

def cover_counts(R,a,w,b,c,counts):
    for h,A,B,C in [(R,a-1,b,c),((w-1)//2,a,b-1,c),(0,a,b,c-1)]:
        if min(A,B,C)<0: continue
        for L,z in [(0,0)]+[(L,z) for L,n in counts if n for z in range(1,min(h,L)+1)]:
            tails=[]
            for T,n in counts:
                own=int(L==T and z>0)
                if n>own: tails.append((max(0,T-h+z),n-own))
                if own: tails.append((max(0,T-h-z),1))
            if smallcost(w,B,remain(tails,A))<=C: return True
    return False

def cover(R,a,w,b,c,arms):
    counts=[]
    for L in arms:
        if counts and counts[-1][0]==L: counts[-1]=(L,counts[-1][1]+1)
        else: counts.append((L,1))
    return cover_counts(R,a,w,b,c,counts)

def partitions(n,k):
    if n==0: yield ()
    else:
        for p in range(min(n,k),0,-1):
            for rest in partitions(n-p,p): yield (p,)+rest

def is_universal(R,a,w,b,c):
    C=a*(2*R+1)+b*w+c
    total=0; failures=0
    for arms in partitions(C-1,2*R):
        total+=1
        tail=arms[a+b-1:]
        if sum(max(0,L-R) for L in tail)<=c: continue
        failures+=1
        if not cover(R,a,w,b,c,arms): return False,total,failures,arms
    return True,total,failures,None

def run():
    arithmetic=exceptional=witnesses=exact=full_parts=hub_failures=0
    for R in range(2,121):
        w=R+(R%2==0)
        for a in range(2,32):
            # Include all small b, transitions near aR, and some far beyond.
            bvals=set(range(min(65,a*R+4))) | set(range(max(0,(a-1)*R-8),(a-1)*R+9)) | {a*R,2*a*R}
            for b in sorted(bvals):
                ks=kvalues(R,a,w,b); G,d=threshold(R,a,w,b); H=max(j*k for j,k in enumerate(ks,1))
                if H>G:
                    exceptional+=1
                    if ks[0]<=1:
                        assert w==R and b>=(a-1)*R and G==0 and H==1
                        assert all(k<=0 for k in ks[1:])
                    else:
                        assert a==2 and w==R and b>=2 and H==G+1 and H<R
                        assert ks[H-1]==1
                        E=a*(R+1-H)+b*(w-R-H)+G-1
                        assert E<=R-1 and E< a*(R-H)
                arithmetic+=1
    rng=Random(661206)
    for _ in range(12000):
        R=rng.randrange(2,201); w=R+(R%2==0); a=rng.randrange(2,100)
        b=rng.choice([rng.randrange(0,200),rng.randrange(0,2*a*R+1),max(0,(a-1)*R+rng.randrange(-8,9))]); G,d=threshold(R,a,w,b)
        if G:
            k=kvalues(R,a,w,b)[d-1]; n=a+b-1+k; c=G-1
            assert 1+n*(R+d)<=a*(2*R+1)+b*w+c
            assert not cover_counts(R,a,w,b,c,[(R+d,n)]),(R,a,w,b,c,d,k)
            witnesses+=1
    for R in range(2,7):
        w=R+(R%2==0)
        for a in range(2,5):
            for b in range(0,6):
                G,d=threshold(R,a,w,b)
                if a*(2*R+1)+b*w+G>48: continue
                ok,n,h,arms=is_universal(R,a,w,b,G)
                assert ok,(R,a,w,b,G,arms)
                exact+=1;full_parts+=n;hub_failures+=h
                if G:
                    k=kvalues(R,a,w,b)[d-1]; assert not cover_counts(R,a,w,b,G-1,[(R+d,a+b-1+k)])
    print('PASS',dict(arithmetic=arithmetic,exceptional=exceptional,balanced_witnesses=witnesses,exact_profiles=exact,full_capped_partitions=full_parts,hub_failures=hub_failures))

if __name__=='__main__': run()
