"""Exhaustive degree/profile graph generation using explicit twin-prefix orbits.
No external graph isomorphism library. Every pruned choice is equivalent
under a color-preserving permutation of remaining vertices with identical
neighborhoods in the processed prefix.
"""
from itertools import product
from functools import lru_cache
from time import monotonic

@lru_cache(maxsize=20000)
def graphical(d):
    n=len(d)
    if n==0:return True
    if sum(d)%2 or d[-1]<0 or d[0]>=n:return False
    p=0
    for k in range(1,n+1):
        p+=d[k-1]
        if p>k*(k-1)+sum(min(k,x) for x in d[k:]):return False
    return True

def complement_graphs(deg,colors):
    n=len(deg)
    if not graphical(tuple(sorted(deg,reverse=True))):return
    # colors include all externally marked properties (cross degree, root adjacency)
    def go(d,sig,live,used):
        if not live:
            yield ();return
        v=max(live,key=lambda i:(d[i],-i));q=d[v]
        if q==0:
            yield ();return
        rem=tuple(i for i in live if i!=v)
        gd={}
        for i in rem:
            if d[i]>0:gd.setdefault((colors[i],d[i],sig[i]),[]).append(i)
        groups=tuple(gd.values());caps=tuple(len(g) for g in groups)
        suff=[0]*(len(caps)+1)
        for j in range(len(caps)-1,-1,-1):suff[j]=suff[j+1]+caps[j]
        def select(j,need,chosen):
            if j==len(groups):
                if need==0:yield tuple(chosen)
                return
            for c in range(max(0,need-suff[j+1]),min(need,caps[j])+1):
                yield from select(j+1,need-c,chosen+groups[j][:c])
        for neigh in select(0,q,[]):
            ds=list(d);ss=list(sig);ds[v]=0
            for j in neigh:ds[j]-=1;ss[j]|=1<<v
            if not graphical(tuple(sorted((ds[i] for i in rem),reverse=True))):continue
            for tail in go(ds,ss,rem,used+1):yield tuple((min(v,i),max(v,i)) for i in neigh)+tail
    yield from go(list(deg),[0]*n,tuple(range(n)),0)

if __name__=='__main__':
    import sys
    d=tuple(map(int,sys.argv[1:]));t=monotonic();c=0
    for e in complement_graphs(d,d):
        c+=1
        if c%100000==0:print(c,monotonic()-t,flush=True)
    print('count',c,'seconds',monotonic()-t,flush=True)
