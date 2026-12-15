"""Finite exact regression of joint-source injection and conditional comparisons."""
from itertools import combinations
from collections import Counter
from random import Random

def sources(p,s):
    seen=1<<s[0]; ans=0
    for h,v in enumerate(s[1:]):
        if not p[v]&seen: ans|=1<<h
        seen|=1<<v
    return ans

def inject(p,k,s,H):
    if len(s)==1:return s
    v=s[-1]; h=len(s)-2; H0=H&((1<<h)-1)
    if H>>h&1:
        m=v-k; a=[x for x in range(v) if not p[v]>>x&1][:m]
        assert len(a)==m and s[-2]<m
        q=[sum((bool(p[u]>>x&1))<<i for i,x in enumerate(a[:r])) for r,u in enumerate(a)]
        return tuple(a[x] for x in inject(q,k,s[:-1],H0))+(v,)
    return inject(p[:v],k,s[:-1],H0)+(v,)

def check(n,k,p,j,saturated):
    path=[((1<<min(v,k))-1)<<(v-min(v,k)) for v in range(n)]
    subsets=list(combinations(range(n),j)); pm={s:sources(path,s) for s in subsets}; gm={s:sources(p,s) for s in subsets}
    mapped=0; thresholds=0
    for H in range(1<<(j-1)):
        targets=set()
        for s in subsets:
            if pm[s]&H != H:continue
            t=inject(p,k,s,H)
            assert t[-1]==s[-1] and all(x<=y for x,y in zip(s,t))
            assert gm[t]&H==H and t not in targets
            targets.add(t);mapped+=1
        if saturated:
            gp=Counter((s[-1],s[0]) for s in subsets if not gm[s]&H)
            pp=Counter((s[-1],s[0]) for s in subsets if not pm[s]&H)
            for v in range(j-1,n):
                g=b=0
                for a in range(v+1):
                    g+=gp[v,a];b+=pp[v,a];assert g>=b;thresholds+=1
    return mapped,thresholds

if __name__=='__main__':
    rng=Random(882026);systems=mapped=thresholds=0
    for n in range(2,10):
        for k in range(1,min(n,4)):
            for t in range(12):
                sat=t%2==0
                p=[sum(1<<x for x in rng.sample(range(v),min(v,k) if sat else rng.randint(0,min(v,k)))) for v in range(n)]
                for j in range(1,n+1):
                    a,b=check(n,k,p,j,sat);mapped+=a;thresholds+=b
                systems+=1
    print('PASS',systems,'ordered systems;',mapped,'injective images;',thresholds,'min/max threshold comparisons')
