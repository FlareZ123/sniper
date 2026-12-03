import itertools,collections
from functools import lru_cache

@lru_cache(None)
def avoids(p):
    n=len(p)
    for i in range(n):
        for j in range(i+3,n):
            v=sorted(range(i,j+1),key=p.__getitem__)
            pos={x:k for k,x in enumerate(v)}
            a,d=pos[i],pos[j]
            if d==a+1 and a>=1 and d+1<len(v) and v[a-1]<v[d+1]:
                return False
    return True

def shape(p,kind):
    if not p:return ()
    j=(min if kind==0 else max)(range(len(p)),key=p.__getitem__)
    return (shape(p[:j],kind),shape(p[j+1:],kind))

def leaves(s,i=0):
    if not s:return [],0
    l,n=leaves(s[0],i);r,m=leaves(s[1],i+n+1)
    return (l+r if n+m else [i]),n+m+1

EXPECTED=[(1,1,2),(2,2,4),(6,8,24),(23,46,168),(106,360,1744),(565,3600,22304),(3395,44273,358712)]
for n in range(1,8):
    P=[p for p in itertools.permutations(range(n)) if avoids(p)]
    Q=collections.defaultdict(list)
    for p in P:Q[shape(p,0)].append(p)
    pairs=count=0
    for p in P:
        s=shape(p,1);L,_=leaves(s)
        for q in Q[s]:
            pairs+=1
            for b in range(1<<len(L)):
                C={L[i] for i in range(len(L)) if b>>i&1}
                v=tuple(x for i in range(n) for x in ((q[i]+n,p[i]) if i in C else (p[i],q[i]+n)))
                assert avoids(v),(p,q,C,v)
                count+=1
    assert (len(P),pairs,count)==EXPECTED[n-1]
    print(n,len(P),pairs,count,flush=True)
    avoids.cache_clear()
