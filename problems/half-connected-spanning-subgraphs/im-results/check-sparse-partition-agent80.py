from itertools import combinations
from math import gcd, comb

def counts(n, edges):
    adj = [0]*n
    for u,v in edges:
        assert 0 <= u < v < n and not (adj[u]>>v&1)
        adj[u] |= 1<<v; adj[v] |= 1<<u
    e=[0]*(1<<n); c=[0]*(1<<n)
    for s in range(1,1<<n):
        b=s&-s; rest=s^b
        e[s]=e[rest]+(adj[b.bit_length()-1]&rest).bit_count()
        c[s]=1<<e[s]
        u=(s-1)&s
        while u:
            if u&b: c[s]-=c[u]<<(e[s^u])
            u=(u-1)&s
    return e,c

def partitions(n):
    def gen(k,parts):
        if k==n:
            yield parts; return
        for i in range(len(parts)):
            yield from gen(k+1, parts[:i]+[parts[i]|1<<k]+parts[i+1:])
        yield from gen(k+1,parts+[1<<k])
    yield from gen(0,[])

def check_small():
    checked=half=0
    for n in range(2,6):
        E=list(combinations(range(n),2)); P=list(partitions(n))
        for mask in range(1<<len(E)):
            e,c=counts(n,[edge for i,edge in enumerate(E) if mask>>i&1]); m=e[-1]; C=c[-1]
            for blocks in P:
                t=len(blocks)
                if t<2: continue
                q=m-sum(e[b] for b in blocks)
                if q>2*t-2: continue
                s=2*t-q-1
                prod=1; denom=1
                for b in blocks: prod*=c[b]; denom<<=e[b]
                D=0
                if s<=t:
                    for B in combinations(blocks,s):
                        v=1
                        for b in B: v*=c[b]
                        D=gcd(D,v)
                    assert (C%D==0 if D else C==0)
                else: assert C==0
                a=comb(2*t-2,t-1); den=1<<(2*t-2)
                assert 2*C*denom*den <= (den*denom+a*(2*prod-denom))*(1<<m)
                if 2*C==1<<m:
                    half+=1
                    assert 2*prod>denom or (n==3 and m==3 and t==2)
                checked+=1
    print('sparse graph/partition checks',checked,'half-connected cases',half)

NEAR=[(0,1),(0,3),(0,6),(0,7),(0,9),(0,13),(1,3),(1,4),(1,7),(1,13),(2,3),(2,4),(2,6),(2,9),(2,12),(3,5),(3,8),(3,9),(4,5),(4,10),(4,12),(5,8),(5,9),(5,10),(5,11),(6,7),(6,9),(6,10),(7,8),(7,9),(8,11),(9,10),(9,13),(10,12),(2,14),(5,14),(6,14),(11,14),(13,14)]
if __name__=='__main__':
    check_small()
    e,c=counts(15,sorted(NEAR)); assert e[-1]==39 and c[-1]==2**38+6
    print('order 15 near miss',e[-1],c[-1], 'offset', c[-1]-2**38)
