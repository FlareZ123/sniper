"""Exact integer terminal joint optimizer and independent small-stock oracle."""
from itertools import product
from functools import lru_cache

def marker(c):
    for d,h in enumerate(c):
        if h: return max(1<<d, (1<<(d+1))-h)
    return None

def greedy(c,W):
    K=len(c)-1
    x=[]
    for d,h in enumerate(c):
        w=1<<(K-d)
        z=min(h,W//w)
        x.append(z)
        W-=z*w
    return tuple(x) if not W else None

def terminal(c,W):
    K=len(c)-1
    best=None
    highmass=0
    for d,h in enumerate(c):
        w=1<<(K-d)
        if h and W>=highmass:
            sub=(0,)*d+(h-1,)+tuple(c[d+1:])
            x=greedy(sub,W-highmass)
            if x is not None:
                x=tuple(c[:d])+x[d:]
                y=tuple(a-b for a,b in zip(c,x))
                f=marker(y)
                assert f is not None and next(i for i,t in enumerate(y) if t)==d
                score=sum(x)+f
                if best is None or score<best[0]: best=score,x,y
        highmass+=h*w
    return best

@lru_cache(None)
def choices(c,W):
    K=len(c)-1
    if W<0 or W>sum(n*(1<<(K-i)) for i,n in enumerate(c)): return ()
    if not c: return ((),) if W==0 else ()
    w=1<<K
    if K==0: return ((W,),) if W<=c[0] else ()
    return tuple((i,)+s for i in range(min(c[0],W//w)+1)
                 for s in choices(c[1:],W-i*w))

def brute(c,W):
    out=[]
    for x in choices(c,W):
        y=tuple(a-b for a,b in zip(c,x))
        f=marker(y)
        if f is not None: out.append((sum(x)+f,x,y))
    return min(out,default=None)

def expand(c):
    return (c[0],)+tuple(c[i-1]+c[i] for i in range(1,len(c)))+(c[-1],)

def profile(W):
    s={(1,):(0,[])}
    sizes=[]
    for w in W:
        n={}
        for c,(v,h) in s.items():
            p=expand(c)
            for x in choices(p,w):
                y=tuple(a-b for a,b in zip(p,x))
                z=v+sum(x)
                if any(y) and z<n.get(y,(10**20,[]))[0]: n[y]=(z,h+[x])
        s=n
        sizes.append(len(s))
    return s,sizes

def main():
    n=0
    for K in range(5):
        for c in product(range(3),repeat=K+1):
            if not any(c): continue
            for W in range(sum(v*(1<<(K-i)) for i,v in enumerate(c))+1):
                a,b=terminal(c,W),brute(c,W)
                assert (a and a[0])==(b and b[0]),(c,W,a,b)
                n+=1
    assert n==9325
    print('PASS terminal exhaustive',n)
    W=(0,2,5,16,40,48)
    s,sizes=profile(W)
    assert sizes==[1,1,2,6,26,112],sizes
    d2=[(v,marker(c),c,h) for c,(v,h) in s.items() if c[:2]==(0,0) and c[2]]
    shortest=min(d2)
    joint=min(d2,key=lambda x:x[0]+x[1])
    assert shortest[:3]==(9,6,(0,0,2,7,7,2,0)),shortest
    assert joint[:3]==(10,4,(0,0,4,6,2,0,0)),joint
    assert min(v+marker(c) for c,(v,h) in s.items())==12
    print('PASS fixed-rank global lexicographic obstruction',sizes,shortest,joint)

if __name__=='__main__': main()
