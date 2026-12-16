#!/usr/bin/env python3
"""Exact joint odd quotas and spatial-forest orientation certificate (A39)."""
import math,functools,itertools
F=math.factorial
@functools.lru_cache(None)
def Q(B,req):
    if sum(req)>B:return 0
    if not req:return 1<<B
    if not B:return 0
    v=[Q(B-1,req)]*2
    for i,r in enumerate(req):
        a=list(req);a[i]-=1
        v.append(Q(B-1,tuple(sorted((z for z in a if z),reverse=True))))
    return sum(sorted(v,reverse=True)[:2])
@functools.lru_cache(None)
def partitions(n,hi):
    if n==0:return ((),)
    return tuple((i,)+p for i in range(min(n,hi),0,-1) for p in partitions(n-i,i))
def res_profiles(t,k,e):
    o=t-k;S=min(t-1,k+3)
    C=min(S*(S+4)*(S+5)//6,math.prod(min(t-i,S+2*i) for i in range(3)))
    cap=F(t-e//2);base=C*F(o)
    caps=[0,0]+[min(o,t//s) for s in range(2,t+1)]
    for p in partitions(k,k):
        prod=math.prod(F(m) for m in p)
        if 48*base*prod<=cap:continue
        def assign(i,used,ls,b):
            if i==len(p):
                pairs=tuple(sorted(ls));req=tuple(sorted((m-caps[s] for s,m in pairs if m>caps[s]),reverse=True));q=Q(3,req)
                if 6*base*prod*q>cap:yield pairs,prod,q
                return
            m=p[i];smin=2 if i==0 or p[i-1]!=m else ls[-1][0]+1
            for s in range(smin,t+1):
                if caps[s]+b<m:break
                if s in used:continue
                q=max(0,m-caps[s]);yield from assign(i+1,used|{s},ls+[(s,m)],b-q)
        yield from assign(0,set(),[],3)
@functools.lru_cache(maxsize=500000)
def feasible(profile):
    # Bottom-up assembly: attach existing disjoint trees of total size s-1.
    n=len(profile)
    if any(s>n//profile.count(s) for s in set(profile)):return False
    i=profile.count(1)
    if not i:return False
    @functools.lru_cache(None)
    def go(i,pool):
        if i==n:return True
        s=profile[i];need=s-1
        if sum(pool)<need:return False
        def select(j,rem,left):
            if rem==0:return go(i+1,tuple(left)+pool[j:]+(s,))
            if j==len(pool) or pool[j]>rem:return False
            x=pool[j];k=j+1
            while k<len(pool) and pool[k]==x:k+=1
            for c in range(min(k-j,rem//x),-1,-1):
                if select(k,rem-c*x,left+[x]*(k-j-c)):return True
            return False
        return select(0,need,[])
    return go(i,(1,)*i)
def eval_profile(e,t,k,pairs,prod,q0):
    o=t-k;S=min(t-1,k+3);Cf=S*(S+4)*(S+5)//6;Cd=math.prod(min(t-i,S+2*i) for i in range(3))
    base=F(o)*prod;cap=F(t-e//2);types=((1,o),)+pairs;N=len(types)
    valid={}
    for seq in itertools.product(range(N),repeat=3):
        xs=[seq.count(i) for i in range(N)]
        if any(x>m for x,(_,m) in zip(xs,types)):continue
        ordinary=[(s,m-x) for (s,m),x in zip(types,xs)];u=ordinary[0][1]
        if any(m>min(u,t//s) for s,m in ordinary[1:]):continue
        valid[seq]=tuple(s for s,m in ordinary for _ in range(m))
    @functools.lru_cache(None)
    def orient(a):
        best=[0,0]
        for i,(s,m) in enumerate(types):
            if not m:continue
            best1=[0,0]
            for j,(s1,m1) in enumerate(types):
                best2=[0,0]
                for z,(s2,m2) in enumerate(types):
                    ordp=valid.get((i,j,z))
                    if ordp is None:continue
                    h=tuple(s0-a0 if s0>a0 else a0-s0+1 for s0,a0 in zip((s,s1,s2),a))
                    if feasible(tuple(sorted(ordp+h))):best2[s2>a[2]]=1
                best1[s1>a[1]]=max(best1[s1>a[1]],sum(best2))
            best[s>a[0]]=max(best[s>a[0]],sum(best1))
        return sum(best)
    mx=0;trip=0
    for a in itertools.combinations_with_replacement(range(1,t),3):
        perm=set(itertools.permutations(a));P=len(perm)
        if min(Cf,Cd)*P*q0*base<=cap:continue
        # A112 bounded-even exterior chain.
        if any(sum(1 for s,m in types if m and s>H)<max(0,e-2*H-2*sum(x>H for x in a)) for H in range(e//2+1)):continue
        vals=[orient(p) for p in perm];trip+=1
        v=min(Cf*P*max(vals),Cd*sum(vals))*base
        mx=max(mx,v)
    return mx,trip
def main():
    expected={(6,17,13):(0,0,0),(4,17,12):(3,1680,827366400000),
              (6,20,14):(7,7123,328326856704000),(6,21,14):(9,10260,4022003994624000)}
    for (e,t,k),want in expected.items():
        a=list(res_profiles(t,k,e));mx=trips=0
        for p,prod,q in a:
            v,trip=eval_profile(e,t,k,p,prod,q);mx=max(mx,v);trips+=trip
        got=(len(a),trips,mx);cap=F(t-e//2)
        print(e,t,k,got,cap,flush=True)
        assert got==want and mx<=cap
if __name__=='__main__':main()
