from functools import lru_cache
from itertools import combinations

def cert(n,edges,k,b,expected=None):
    edges={tuple(sorted(e)) for e in edges}
    adj=[0]*n
    for i,j in combinations(range(n),2):
        if (i,j) not in edges:
            adj[i]|=1<<j;adj[j]|=1<<i
    @lru_cache(None)
    def p(mask):
        if not mask:return (1,)+(0,)*n
        v=(mask&-mask).bit_length()-1
        rest=mask^(1<<v);r=rest&adj[v]
        out=list(p(rest));x=r
        while x:
            if all(not ((x^(1<<i))&~adj[i]) for i in range(n) if x>>i&1):
                j=x.bit_count();u=p(rest^x)
                for h in range(j,n+1):out[h]+=u[h-j]
            x=(x-1)&r
        return tuple(out)
    d=n-k;P=p((1<<n)-1)
    assert P[d]==1 and not any(P[d+1:]),(n,k,P)
    A=[P[d-j] for j in range(d+1)]
    if expected is not None:assert A==expected,(A,expected)
    x,y,u,v=1,0,0,0
    for j,a in enumerate(A):
        u+=a*x;v+=a*y;x,y=-j*x-y,x-(j+b)*y
    assert (u,v)==(0,0),(n,k,b,A,u,v)
    print(n,k,b,A,'PASS')

def bip(m,masks):
    return [(i,m+j) for j,x in enumerate(masks) for i in range(m) if x>>i&1]

def multipart(sizes):
    part=[i for i,a in enumerate(sizes) for _ in range(a)]
    return [(i,j) for i,j in combinations(range(len(part)),2) if part[i]!=part[j]]

cert(4,bip(2,[3,3]),2,1)
cert(7,bip(3,[3,5,6,7]),2,0)
cert(12,bip(6,[3,29,30,61,61,63]),2,-1)
E=set(bip(4,[15]*4));E-={(i,4+j) for i in range(3) for j in range(3) if i!=j}
E|={(i,j) for i in range(8) for j in range(8,11)}
cert(11,E,3,-1,[1,29,224,669,870,529,156,21,1])
cert(9,multipart([2,2,2,3]),4,-1,[1,6,13,13,6,1])
