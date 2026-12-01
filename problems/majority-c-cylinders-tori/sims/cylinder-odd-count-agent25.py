from functools import lru_cache
from itertools import combinations, permutations
from collections import defaultdict, Counter

@lru_cache(None)
def pairings(xs):
    if not xs: return ((),)
    x,*rest=xs
    return tuple(((x,y),)+p for y in rest for p in pairings(tuple(z for z in rest if z!=y)))

@lru_cache(None)
def states(m,k,canonical=False):
    ans=[]
    for subset in combinations(range(m),k):
        rem=tuple(x for x in range(m) if x not in subset)
        for cols in ((subset,) if canonical else permutations(subset)):
            for p in pairings(rem): ans.append((cols,p))
    return tuple(ans)

@lru_cache(None)
def intervals(m,x,y):
    if x==y:return (1<<x,)
    ans=[]
    for d in (1,-1):
        j=x;mask=1<<j
        while j!=y:
            j=(j+d)%m;mask|=1<<j
        if mask!=(1<<m)-1: ans.append(mask)
    return tuple(ans)

def adjacent(m,x,y): return (x-y)%m in (1,m-1)
def valid(m,pairs,ins,outs,boundary):
    return all(int(adjacent(m,x,y))+((ins>>i)&1)+((outs>>i)&1)>= (1 if boundary else 2) for i,(x,y) in enumerate(pairs))

@lru_cache(None)
def transition(m,s,t):
    a,p=s;b,q=t
    tasks=[]
    for x,y in zip(a,b): tasks.append((0,0,intervals(m,x,y)))
    for i,(x,y) in enumerate(p):tasks.append((1<<i,0,(0,)+intervals(m,x,y)))
    for i,(x,y) in enumerate(q):tasks.append((0,1<<i,(0,)+intervals(m,x,y)))
    tasks.sort(key=lambda t:len(t[2]))
    allbits=(1<<m)-1
    suffix=[0]*(len(tasks)+1)
    for i in range(len(tasks)-1,-1,-1):
        union=0
        for x in tasks[i][2]:union|=x
        suffix[i]=suffix[i+1]|union
    result=Counter()
    def go(i,used,l,r):
        if used|suffix[i]!=allbits:return
        if i==len(tasks):
            if used==allbits:result[l,r]+=1
            return
        x,y,opts=tasks[i]
        for mask in opts:
            if not used&mask:go(i+1,used|mask,l|(x if mask else 0),r|(y if mask else 0))
    go(0,0,0,0)
    return tuple((l,r,c) for (l,r),c in result.items())

def no_full_odd(m,n,details=False):
    assert m>=5 and m%2 and n>=3 and n%2
    b=n//2
    answer=0;byk={}
    for k in (range(1,m+1,2) if b==1 else (1,)):
        allstates=states(m,k)
        dp={(s,0):1 for s in states(m,k,True)}
        for j in range(b):
            nd=defaultdict(int)
            for (s,ins),v in dp.items():
                for t in allstates:
                    for outs,inc,c in transition(m,s,t):
                        if valid(m,s[1],ins,outs,j==0):nd[t,inc]+=v*c
            dp=nd
        c=sum(v for (s,ins),v in dp.items() if valid(m,s[1],ins,0,True))
        byk[k]=c;answer+=c
    return (answer,byk) if details else answer

def full_odd(m,n):
    b=n//2
    def weighted(d,l,r):
        return sum(m**(d+2-i-j)*(2 if i==0 else 1)*(2 if j==0 else 1)
                   for i in range(l+1) for j in range(r+1))
    if m>=7: return sum(weighted(b-1,l,b-1-l) for l in range(b))
    def tiles(h):
        if h==0: yield ()
        if h>=1:
            for t in tiles(h-1):yield (1,)+t
        if h>=2:
            for t in tiles(h-2):yield (2,)+t
    return sum(weighted(t.count(2),t.index(1),t[::-1].index(1)) for t in tiles(n-2))

if __name__=='__main__':
    for m in (5,7):
        for n in (3,5,7,9):
            x,k=no_full_odd(m,n,True); y=full_odd(m,n)
            if n==3:assert x+y=={5:171,7:659}[m] and y==4*m*m
            if (m,n)==(5,5):assert (x,y)==(125,1200)
            print(m,n,x,y,x+y,k,flush=True)
        transition.cache_clear()
