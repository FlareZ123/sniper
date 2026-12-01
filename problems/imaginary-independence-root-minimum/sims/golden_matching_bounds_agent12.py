"""Sharp rectangular clique bounds from a matching of missing cross edges."""
from functools import lru_cache
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def rect(u,v,d,j,s):
    assert 0<=d<=min(u,v)
    if j<0 or s<0 or j>u or s>v:return 0
    return sum(C(d,i)*C(v-d,s-i)*C(u-i,j) for i in range(d+1))

@lru_cache(None)
def tail(u,v,d,s,k):
    assert 0<=d<=min(u,v)
    return sum(C(d,i)*C(v-d,s-i) for i in range(d+1) if i<=u-k)

@lru_cache(None)
def loss_rect(u,v,d,j,s):
    if not j or not s:return 0
    ans=0
    for a in range(2):
        for b in range(2):
            # a,b indicate matched left/right endpoints of an extra nonedge.
            if a and not d or b and not d or not a and u==d or not b and v==d:continue
            if a and b and d<2:continue
            ans=max(ans,rect(u-1-b,v-1-a,d-a-b,j-1,s-1))
    return ans

@lru_cache(None)
def loss_tail(u,v,d,s,k):
    if not s or not k or k>u:return 0
    ans=0
    for b in range(2):
        if b and not d or not b and v==d:continue
        if u-b<=0:continue
        ans=max(ans,sum(C(d-b,i)*C(v-d-(1-b),s-1-i) for i in range(d-b+1) if i+b<=u-k))
    return ans

def check(max_side=4):
    count=0
    for u in range(max_side+1):
      for v in range(max_side+1):
       for d in range(min(u,v)+1):
        optional=[(a,b) for a in range(u) for b in range(v) if not (a==b<d)]
        for mask in range(1<<len(optional)):
            nb=[(1<<u)-1 for _ in range(v)]
            for i in range(d):nb[i]^=1<<i
            for i,(a,b) in enumerate(optional):
                if mask>>i&1:nb[b]^=1<<a
            z=mask.bit_count();hist=[[0]*(u+1) for _ in range(v+1)]
            for S in range(1<<v):
                I=(1<<u)-1
                for b in range(v):
                    if S>>b&1:I &= nb[b]
                hist[S.bit_count()][I.bit_count()]+=1
            for s in range(v+1):
                for j in range(u+1):
                    F=sum(n*C(k,j) for k,n in enumerate(hist[s]))
                    R=rect(u,v,d,j,s)
                    assert R-z*loss_rect(u,v,d,j,s)<=F<=R,(u,v,d,s,j,mask,F,R)
                for k in range(u+1):
                    T=sum(hist[s][k:]);U=tail(u,v,d,s,k)
                    assert U-z*loss_tail(u,v,d,s,k)<=T<=U,(u,v,d,s,k,mask,T,U)
            count+=1
    print('EXACT MATCHING BOUNDS PASS',count)

if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 4)
