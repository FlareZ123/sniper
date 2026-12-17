from functools import lru_cache
from collections import Counter
from time import monotonic

def canon(w):
    m={}
    return tuple(m.setdefault(c,len(m)) for c in w)

def normal(w):
    return min(canon(w),canon(w[::-1]))

@lru_cache(None)
def has_square(w):
    n=len(w)
    for i in range(n-1):
        for k in range(1,(n-i)//2+1):
            if sorted(w[i:i+k])==sorted(w[i+k:i+2*k]):return True
    return False

def solve(q):
    # Can Alice survive h additional insertions from given safe word?
    @lru_cache(None)
    def survive(w,h):
        if h==0:return True
        n=len(w);used=max(w,default=-1)+1
        for i in range(n+1):
            if not any(not has_square(v) and survive(v,h-1)
                       for c in range(min(q,used+1))
                       for v in [normal(w[:i]+(c,)+w[i:])]):return False
        return True
    st=monotonic()
    for h in range(1,2**q+1):
        b=survive((),h)
        print(q,h,b,survive.cache_info(),round(monotonic()-st,3),flush=True)
        if not b:return h

if __name__=='__main__':
    import sys
    for q in map(int,sys.argv[1:]):solve(q)
