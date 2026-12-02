"""Exact certified domination, single shared subset DP; stdlib only."""
from random import Random

def certified_number(a,b,edges):
    n=a+b; adj=[0]*n
    for i,j in edges:
        j+=a; adj[i]|=1<<j; adj[j]|=1<<i
    active=(1<<n)-1; baseline=0
    for i,m in enumerate(adj):
        if not (active>>i&1): continue
        if not m:
            baseline+=1; active^=1<<i
        elif m.bit_count()==1:
            j=m.bit_length()-1
            if adj[j]==1<<i:
                baseline+=2; active^=(1<<i)|(1<<j)
    L=sum(1<<i for i in range(n) if active>>i&1 and adj[i].bit_count()==1)
    S=0
    for i in range(n):
        if L>>i&1: S|=adj[i]
    R=active&~(S|L)
    W=sum(1<<i for i in range(n) if S>>i&1 and (adj[i]&L).bit_count()==1)
    U=sum(1<<i for i in range(n) if R>>i&1 and not adj[i]&S)
    A=(1<<a)-1; ua=U&A; wa=W&A; ra=R&A
    rb=[j for j in range(a,n) if R>>j&1]
    wb=[j for j in range(a,n) if W>>j&1]
    bits=[i for i in range(a) if ua>>i&1]+[i for i in range(a) if wa>>i&1]
    u=ua.bit_count(); w=wa.bit_count(); cmax=(1<<u)-1
    def compress(mask): return sum(1<<k for k,i in enumerate(bits) if mask>>i&1)
    inf=n+1; dp=[inf]*(1<<(u+w)); dp[0]=0
    for j in rb:
        c,h=compress(adj[j]&ua),compress(adj[j]&wa)
        nxt=[inf]*len(dp)
        for state,cost in enumerate(dp):
            if cost==inf: continue
            t=state|c; nxt[t]=min(nxt[t],cost+1)
            t=state|h; nxt[t]=min(nxt[t],cost)
        dp=nxt
    g=[inf]*(1<<u)
    for state,cost in enumerate(dp):
        if cost!=inf:
            c=state&cmax; g[c]=min(g[c],cost+w-(state>>u).bit_count())
    for i in range(u):
        bit=1<<i
        for t in range(1<<u):
            if not t&bit: g[t]=min(g[t],g[t|bit])
    ans=inf; x=ra
    while True:
        fcount=0; covered=0
        for j in rb:
            if U>>j&1 and not adj[j]&x:
                fcount+=1; covered|=adj[j]
        target=compress(ua&~(x|covered))
        penalty=sum(not (adj[j]&ra&~x) for j in wb)
        ans=min(ans,x.bit_count()+fcount+penalty+g[target])
        if not x: break
        x=(x-1)&ra
    return baseline+S.bit_count()+ans

def brute(a,b,edges):
    n=a+b; adj=[0]*n
    for i,j in edges:
        j+=a; adj[i]|=1<<j; adj[j]|=1<<i
    best=n
    for d in range(1<<n):
        if d.bit_count()>=best: continue
        out=((1<<n)-1)^d
        if all(((adj[i]&out).bit_count()!=1) if d>>i&1 else bool(adj[i]&d) for i in range(n)):
            best=d.bit_count()
    return best

def check():
    count=0
    for a in range(4):
        for b in range(a,5):
            pairs=[(i,j) for i in range(a) for j in range(b)]
            for m in range(1<<len(pairs)):
                edges=[e for k,e in enumerate(pairs) if m>>k&1]
                assert certified_number(a,b,edges)==brute(a,b,edges),(a,b,edges)
                count+=1
    print('exhaustive labelled bipartite graphs:',count)
    rng=Random(20261202)
    for _ in range(1000):
        a,b=5,rng.randrange(5,8); p=rng.random()
        edges=[(i,j) for i in range(a) for j in range(b) if rng.random()<p]
        assert certified_number(a,b,edges)==brute(a,b,edges),(a,b,edges)
    print('seeded larger graphs: 1000; PASS')
if __name__=='__main__': check()
