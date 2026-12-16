"""Exact counts for rooted caterpillars with one internal spine and side leaves."""
from functools import lru_cache

def count(profile):
    h=len(profile)
    if not h: return 1
    assert all(x>0 for x in profile)
    d=h-1
    counts=[profile[j-1]-1 if j<h else profile[j-1] for j in range(1,h+1)]
    stem=[(a,b) for b in range(1,d+1) for a in range(1,b+1)]
    pos={p:i for i,p in enumerate(stem)}
    m=len(stem);full=(1<<m)-1
    pred=[sum(1<<j for j,(c,e) in enumerate(stem) if j!=i and c<=a and e<=b) for i,(a,b) in enumerate(stem)]
    groups=[(j,k) for j,k in enumerate(counts,1) if k]
    boundaries=[[1<<pos[(a,j-1)] for a in range(1,j)] for j,k in groups]
    initial=tuple((k,)+(0,)*j for j,k in groups)
    @lru_cache(None)
    def dp(mask,state):
        if mask==full and all(x[-1]==k for x,(j,k) in zip(state,groups)):return 1
        v=0
        for i,p in enumerate(pred):
            if not (mask>>i)&1 and mask&p==p:v+=dp(mask|1<<i,state)
        for g,((j,k),x,bs) in enumerate(zip(groups,state,boundaries)):
            for i in range(j):
                if x[i] and (i==j-1 or mask&bs[i]):
                    y=list(x);y[i]-=1;y[i+1]+=1
                    z=list(state);z[g]=tuple(y)
                    v+=x[i]*dp(mask,tuple(z))
        return v
    return dp(0,initial)

def profiles(s):
    if s==0:yield ()
    else:
        for a in range(1,s+1):
            for b in profiles(s-a):yield (a,)+b

if __name__=='__main__':
    assert count((1,1,1,2,1))==336644
    assert count((1,1,1,1,2))==278720
    print('downward-leaf counterexample verified')
