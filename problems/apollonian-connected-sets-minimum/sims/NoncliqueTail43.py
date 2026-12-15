from itertools import combinations
from math import comb
from functools import lru_cache

def path(n,k):
    return [sum(1<<j for j in range(n) if j!=i and abs(i-j)<=k) for i in range(n)]

def poly(a):
    p=[0]*(len(a)+1)
    for S in range(1,1<<len(a)):
        s=S;q=s&-s;s^=q
        while q:
            x=q&-q;q^=x;ns=a[x.bit_length()-1]&s;s^=ns;q|=ns
        if not s:p[S.bit_count()]+=1
    return p

def deg_graphs(n,k):
    def rec(g,clique):
        i=len(g)
        if i==n:
            yield g,clique
            return
        for Q in combinations(range(i),k):
            h=g.copy();h.append(sum(1<<j for j in Q))
            for j in Q:h[j]|=1<<i
            yield from rec(h,clique and all(g[u]>>v&1 for u,v in combinations(Q,2)))
    yield from rec(path(k+1,k),True)

@lru_cache(None)
def arm(s,k):
    p=[0]*(s+1);p[0]=1
    for S in range(1,1<<s):
        v=[0]+[i+1 for i in range(s) if S>>i&1]
        if all(y-x<=k for x,y in zip(v,v[1:])):p[len(v)-1]+=1
    return p

def switched(n,k):
    g=path(n,k);u=2;v=k+1
    g[u]^=1<<v;g[v]^=1<<u
    g[0]|=1<<v;g[v]|=1
    return g

def main():
    c=0
    for k in range(2,7):
        for n in range(k+3,min(2*k+8,17)):
            g=switched(n,k);p=poly(path(n,k));q=poly(g);a=arm(n-k-3,k)
            assert all(q[t]-p[t]==(a[t-3] if 3<=t<=n-k else 0) for t in range(n+1)),(k,n,q,p,a)
            c+=1
    print('switch identities',c,flush=True)
    for k,n in [(2,7),(2,8),(3,7),(3,8),(4,8)]:
        p=poly(path(n,k));cnt=nc=0
        for g,cl in deg_graphs(n,k):
            cnt+=1
            if cl:continue
            nc+=1;q=poly(g)
            for t in range(max(3,n-2*k+1),n-k+1):
                assert q[t]-p[t]>=comb(n-k-3,t-3),(k,n,g,t,q,p)
            if n<=2*k+3:
                a=arm(n-k-3,k)
                assert all(q[t]-p[t]>=(a[t-3] if 3<=t<=n-k else 0) for t in range(n+1)),(k,n,q,p,a)
        print(k,n,cnt,nc,flush=True)
if __name__=='__main__':main()
