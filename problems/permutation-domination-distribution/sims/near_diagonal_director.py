from itertools import permutations, combinations
from collections import Counter
from math import comb

def hist(p):
    n=len(p); full=(1<<n)-1
    adj=[1<<i for i in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            if p[i]>p[j]: adj[i]|=1<<j; adj[j]|=1<<i
    for k in range(n+1):
        t=0
        for ss in combinations(range(n),k):
            a=0
            for i in ss: a|=adj[i]
            t+=a==full
        if t:return n-k,t

def indec(p):
    return all(max(p[:j])!=j for j in range(1,len(p)))

def catalogue(r):
    c=Counter()
    for m in range(2,2*r+1):
        for p in permutations(range(1,m+1)):
            if indec(p):
                d,t=hist(p)
                if d<=r:c[m,d,t]+=1
    return c

def profiles(r,c):
    a=[Counter() for _ in range(r+1)];a[0][0,0,1]=1
    for d in range(1,r+1):
        for (m,e,t),w in c.items():
            if e<=d:
                for (s,k,u),v in a[d-e].items():a[d][s+m,k+1,u*t]+=v*w
    return a

def at(n,a):
    h=Counter()
    for d,x in enumerate(a):
        for (s,k,t),w in x.items():
            if n>=s:h[d,t]+=w*comb(n-s+k,k)
    return h
if __name__=='__main__':
    r=4;c=catalogue(r);a=profiles(r,c)
    print('defect <=2 connected:',sorted((k,v) for k,v in c.items() if k[1]<=2))
    checks=0
    for n in range(9):
        b=Counter(hist(p) for p in permutations(range(1,n+1)))
        b=Counter({k:v for k,v in b.items() if k[0]<=r})
        assert at(n,a)==b,(n,at(n,a),b)
        checks+=sum(b.values())
    print('PASS n=0..8, retained permutations:',checks)
    for d in range(5):print('r',d, 'n=20 count',sum(v for (e,t),v in at(20,a).items() if e==d),'classes',len({t for (e,t) in at(20,a) if e==d}))
