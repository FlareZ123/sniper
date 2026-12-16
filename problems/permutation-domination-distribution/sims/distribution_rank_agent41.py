from collections import Counter, defaultdict
from itertools import permutations
from math import factorial
from time import perf_counter

def prune(points,cap):
    count=Counter(points)
    kept=[]
    for _ in range(cap):
        if not count: break
        layer=[]
        best=-1
        for m,u in sorted(count, reverse=True):
            if u>best:
                layer.append((m,u)); best=u
        kept.extend(layer)
        for p in layer:
            count[p]-=1
            if not count[p]: del count[p]
    return tuple(sorted(kept))

def skip(p,y):
    m,u=p
    return (m,min(u,y)) if y>m else p

def take(p,y,sentinel):
    m,u=p
    return max(m,y),sentinel if y<u else u

def step(profiles,y,k,cap,new_n):
    mapped=tuple(tuple((m+(m>=y),u+(u>=y)) for m,u in row) for row in profiles)
    return tuple(prune([skip(p,y) for p in mapped[d]]+
                       ([take(p,y,new_n+1) for p in mapped[d-1]] if d else []),cap)
                 for d in range(k+1))

def init(k):
    return {(((0,1),),)+((),)*k:1}

def extend(states,n,k,cap):
    nxt=defaultdict(int)
    for prof,mult in states.items():
        for y in range(1,n+1):
            nxt[step(prof,y,k,cap,n)]+=mult
    return nxt

def histogram(states,n,cap):
    hist=Counter()
    for prof,mult in states.items():
        for d,row in enumerate(prof):
            successes=min(cap,sum(u==n+1 for m,u in row))
            if successes:
                hist[d,successes]+=mult
                break
        else: hist[None,0]+=mult
    assert sum(hist.values())==factorial(n)
    return hist

def direct(n,k,cap):
    hist=Counter(); full=(1<<n)-1
    for p in permutations(range(1,n+1)):
        m=[1<<i for i in range(n)]
        for i in range(n):
            for j in range(i+1,n):
                if p[i]>p[j]: m[i]|=1<<j; m[j]|=1<<i
        union=[0]*(1<<n); best=k+1; ways=0
        for s in range(1,1<<n):
            b=s&-s; union[s]=union[s^b]|m[b.bit_length()-1]
            d=s.bit_count()
            if union[s]==full and d<=best:
                if d<best: best=d; ways=0
                ways+=1
        if n==0: hist[0,1]+=1
        elif best>k: hist[None,0]+=1
        else: hist[best,min(cap,ways)]+=1
    return hist

if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 8
    k=int(sys.argv[2]) if len(sys.argv)>2 else N
    cap=int(sys.argv[3]) if len(sys.argv)>3 else 3
    check_through=int(sys.argv[4]) if len(sys.argv)>4 else N
    states=init(k)
    for n in range(N+1):
        st=perf_counter()
        if n: states=extend(states,n,k,cap)
        a=histogram(states,n,cap)
        if n<=check_through:
            b=direct(n,k,cap)
            assert a==b,(n,a,b)
        print(n,len(states),sorted(a.items(),key=lambda x:((x[0][0] is None),x[0][0] or 0,x[0][1])),round(perf_counter()-st,3),flush=True)
