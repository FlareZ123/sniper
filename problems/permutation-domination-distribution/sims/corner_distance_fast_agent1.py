"""Separable O(n^5) corner-distance recurrence, exact integers."""
from collections import Counter, defaultdict
from math import factorial, comb
from corner_distance_dp_agent1 import distance_histogram
import sys

def fast_distance(n):
    if n==1:return {0:1}
    F=[factorial(i) for i in range(n+1)]
    # K[a][r] = number of a-subsets with max a+r
    K=[[int(r==0) if a==0 else comb(a+r-1,r) for r in range(n+1)] for a in range(n+1)]
    hist=Counter({-1:F[n-1]});cur={(2,x,y):1 for x in range(2,n+1) for y in range(2,n+1)}
    d=0
    while cur:
        middle=[defaultdict(int) for _ in range(n+1)]
        for (m,x,y),w in cur.items():
            if x==n or y==n:hist[d]+=w*F[n-m];continue
            R=x-m;C=y-m
            if R==C==0:hist[-1]+=w*F[n-m];continue
            # z=x+y-m-u; u new count, u>=max(x,y), u<=n.
            c=w*F[R]*F[C]
            for u in range(max(x,y),min(n,x+y-m)+1):
                z=x+y-m-u
                a=u-x;b=u-y
                middle[u][a,b]+=c//F[z]
        nxt={}
        for u,B in enumerate(middle):
            if not B:continue
            q=n-u
            T=defaultdict(int)
            # first binomial transform in a
            for (a,b),w in B.items():
                if a==0:T[0,b]+=w
                else:
                    for r in range(q+1):T[r,b]+=w*K[a][r]
            # second binomial transform in b
            for (r,b),w in T.items():
                if b==0:nxt[u,u+r,u]=nxt.get((u,u+r,u),0)+w
                else:
                    for s in range(q+1):
                        key=(u,u+r,u+s)
                        nxt[key]=nxt.get(key,0)+w*K[b][s]
        cur=nxt;d+=1
    assert sum(hist.values())==F[n]
    return dict(hist)

if __name__=='__main__':
    import time
    for n in range(1,int(sys.argv[1] if len(sys.argv)>1 else 30)+1):
        h=fast_distance(n);assert h==distance_histogram(n),(n,h,distance_histogram(n))
        print('PASS',n,len(h),flush=True)
    for n in map(int,sys.argv[2:]):
        t=time.time();h=fast_distance(n);print(n,'seconds',round(time.time()-t,3),'distance',h,flush=True)
