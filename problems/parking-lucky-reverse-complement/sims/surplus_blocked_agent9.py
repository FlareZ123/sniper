from itertools import product, accumulate, combinations
from collections import Counter

def mask(w, slots, blocked=()):
    free=set(slots)-set(blocked); out=0
    for i,x in enumerate(w):
        p=min((s for s in free if s>=x),default=None)
        if p is not None:
            free.remove(p)
            if p==x: out|=1<<i
    return out

def rev(x,n):
    return sum(((x>>i)&1)<<(n-1-i) for i in range(n))

count=words=bc=passb=0
for N in range(1,6):
    for n in range(1,N+1):
        h=N-n+1
        for y in product((1,2),repeat=N):
            u=list(accumulate(y)); m=u[-1]
            W=[w for w in product(range(1,m+1),repeat=n)
               if all(b<=u[h+i-1] for i,b in enumerate(sorted(w)))]
            words+=len(W)
            f=Counter(mask(w,u) for w in W)
            bs=combinations(range(1,m+1),h) if N<=4 else [tuple(range(1,h+1))]
            for B in bs:
                a=Counter(((1<<n)-1)^rev(mask(w,range(1,m+1),B),n) for w in W)
                assert (f==a)==(max(B)<=u[h-1]),(N,n,y,B,f,a)
                bc+=1; passb+=max(B)<=u[h-1]
            count+=1
print(count,words,bc,passb,'exact masks and iff criterion PASS')
assert (count,words,bc,passb)==(258,482535,1378,806)
