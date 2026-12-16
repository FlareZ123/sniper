"""Exact counts of invariant subspaces of binary nilpotent maps.

For columns lam of a Jordan partition, dist(lam)[b] counts invariant
subspaces U having dim(U intersect ker N)=b. No enumeration of matrices.
"""
from functools import lru_cache as cache
from math import prod

@cache(None)
def gaussian(n,k):
    if not 0<=k<=n:return 0
    k=min(k,n-k)
    return prod((1<<(n-i))-1 for i in range(k))//prod((1<<(k-i))-1 for i in range(k))

@cache(None)
def dist(lam):
    if not lam:return (1,)
    a=lam[0]
    d=dist(lam[1:])
    return tuple(sum(count*gaussian(a-c,b-c)*(1<<(c*(a-b))) for c,count in enumerate(d) if c<=b) for b in range(a+1))

def columns(total,first):
    if total==0:
        yield ()
        return
    for a in range(min(total,first),0,-1):
        for tail in columns(total-a,a):
            yield (a,)+tail

@cache(None)
def exact_nilpotent(t,a):
    if a==0:return int(t==0)
    if not 0<a<=t:return 0
    return max(sum(dist((a,)+tail)) for tail in columns(t-a,a))

def witness(t,a):
    if not 0<a<=t:return None
    return max(((sum(dist((a,)+tail)),(a,)+tail) for tail in columns(t-a,a)))

if __name__=='__main__':
    import sys,time
    sys.path.insert(0,'/workspace/scratch/3f9005bd1b80/agent117-research/base')
    from invariant61 import nilpotent
    start=time.monotonic()
    for t in range(1,21):
        vals=[]
        for a in range(1,t+1):
            exact,shape=witness(t,a)
            old=nilpotent(t,a)
            vals.append((a,old/exact,shape))
        print(t,vals,flush=True)
    print('seconds',time.monotonic()-start,'cache',dist.cache_info())
