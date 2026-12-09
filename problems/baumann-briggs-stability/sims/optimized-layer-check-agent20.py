import networkx as nx, functools, random, time

def calc(G):
    n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    ALL=(1<<n)-1
    clq=[True]*(1<<n); es=[0]*(1<<n)
    for X in range(1,ALL+1):
        x=X&-X;i=x.bit_length()-1;Y=X^x
        clq[X]=clq[Y] and Y&~adj[i]==0
        es[X]=es[Y]+(Y&adj[i]).bit_count()
    @functools.lru_cache(None)
    def omega(X):
        if clq[X]: return X.bit_count()
        x=X&-X;i=x.bit_length()-1
        return max(omega(X^x),1+omega((X^x)&adj[i]))
    @functools.lru_cache(None)
    def E0(X):
        if X==0:return 0
        r=omega(X);Y=X
        best=1e9
        while Y:
            if Y.bit_count()==r and clq[Y]:best=min(best,(X^Y).bit_count()+E0(X^Y))
            Y=(Y-1)&X
        return best
    @functools.lru_cache(None)
    def c(X,k):
        if k>=X.bit_count():return 0
        if k==1:return es[X]
        if X==0:return 0
        x=X&-X; Y=X
        best=es[X]
        while Y:
            if Y&x:best=min(best,es[Y]+c(X^Y,k-1))
            if best==0:return 0
            Y=(Y-1)&X
        return best
    r=omega(ALL); cost=c(ALL,r); target=n*(n-1)//2-E0(ALL)-es[ALL]
    return cost,target,r
if __name__=='__main__':
    counter=0;worst=None
    for G in nx.graph_atlas_g():
        if not len(G):continue
        cost,target,r=calc(G)
        if cost>target:
            counter+=1
            print('COUNTER',len(G),r,cost,target,nx.to_graph6_bytes(G,header=False).decode().strip(),flush=True)
            if counter>=10:break
        if cost:
            a=cost/target if target else float('inf')
            if worst is None or a>worst[0]:worst=(a,len(G),r,cost,target,nx.to_graph6_bytes(G,header=False).decode().strip())
    print('atlas worst',worst, 'counters',counter,flush=True)
    rng=random.Random(20)
    for ii in range(20000):
        n=rng.randrange(8,13);p=rng.random();G=nx.gnp_random_graph(n,p,seed=rng.randrange(2**32))
        cost,target,r=calc(G)
        if cost>target:
            counter+=1;print('COUNTER',len(G),r,cost,target,nx.to_graph6_bytes(G,header=False).decode().strip(),flush=True)
            if counter>=10:break
        if cost:
            a=cost/target if target else float('inf')
            if worst is None or a>worst[0]:
                worst=(a,len(G),r,cost,target,nx.to_graph6_bytes(G,header=False).decode().strip()); print('new worst',worst,flush=True)
        if ii%1000==0:print('sample',ii,flush=True)
    print('FINAL',worst,counter,flush=True)
