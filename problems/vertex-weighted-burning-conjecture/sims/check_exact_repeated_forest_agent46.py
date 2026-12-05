#!/usr/bin/env python3
"""Independent exact allocation diagnostic for the repeated-radius threshold."""
from functools import lru_cache

def parts(n,t,m=1):
    if t==1:
        if n>=m:
            yield (n,)
    else:
        for x in range(m,n//t+1):
            for p in parts(n-x,t-1,x):
                yield (x,)+p

@lru_cache(None)
def ok(cs,p):
    if not p:
        return True
    if len(cs)<len(p) or sum(cs)<sum(p):
        return False
    v=cs[-1]; cs=cs[:-1]; p=list(p)
    for j,x in enumerate(p):
        if j and x==p[j-1]:
            continue
        q=p[:j]+([x-v] if x>v else [])+p[j+1:]
        if ok(cs,tuple(sorted(q))):
            return True
    return False

def threshold(a,B,t):
    c=tuple(2*(i//a)+1 for i in range(B))
    e=B-t; q=max(0,t-1-a//2)
    if e>=(a+1)//2-1 or not q:
        N=sum(c)-sum(c[:q])
    elif B<=a:
        N=B
    else:
        N=min(t-1+sum(c[t-1:]),2*B-a)
    return c,N

def main():
    count=0
    for a in range(1,11):
        for B in range(1,13):
            ok.cache_clear()
            for t in range(1,B+1):
                c,N=threshold(a,B,t)
                assert all(ok(c,p) for p in parts(N,t)),(a,B,t,N)
                assert any(not ok(c,p) for p in parts(N+1,t)),(a,B,t,N)
                count+=1
    print("PASS",count,"exact thresholds")

if __name__=="__main__":
    main()
