from functools import lru_cache
from itertools import combinations

def bits(x):
    while x:
        y=x&-x;yield y;x-=y

def adj(n, edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return tuple(a)

def solve(a,k):
    n=len(a);full=(1<<n)-1
    @lru_cache(None)
    def spread(b):
        c=b
        for x in bits(b):c|=a[x.bit_length()-1]
        return c
    @lru_cache(None)
    def value(b,r):
        if b==full:return 0
        b=spread(b)
        if b==full:return 1
        r&=~b
        u=full&~(b|r)
        q=min(k,u.bit_count())
        ans=0
        for batch in combinations(bits(u),q):
            s=r|sum(batch)
            ans=max(ans,1+min(value(b|x,s&~x) for x in bits(s)))
        return ans
    return value(0,0)

def forced_first(a):
    n=len(a);full=(1<<n)-1
    @lru_cache(None)
    def f(b):
        if b==full:return 0
        c=b
        for x in bits(b):c|=a[x.bit_length()-1]
        if c==full:return 1
        return 1+min(f(c|x) for x in bits(full&~c))
    return sorted((1+f(1<<i) for i in range(n)),reverse=True)

def graphs(n):
    e=list(combinations(range(n),2))
    for mask in range(1<<len(e)):
        yield adj(n,[edge for i,edge in enumerate(e) if mask>>i&1])

def pad(a,s):
    n=len(a);cl=((1<<s)-1)<<n
    return a+tuple(cl^(1<<(n+i)) for i in range(s))

def main():
    threshold=padding=0
    for n in range(1,6):
        for a in graphs(n):
            vals=forced_first(a)
            for k in range((n+1)//2,n+1):
                assert solve(a,k)==vals[k-1],(a,k,vals)
                threshold+=1
    for n in range(2,5):
        for a in graphs(n):
            b=solve(a,n)
            for k in range(n,5):
                for s in range(k,6):
                    assert solve(pad(a,s),k)==b+1,(a,k,s,b)
                    padding+=1
    print('PASS',threshold,'dense threshold cases;',padding,'padding cases')
if __name__=='__main__':main()
