from itertools import combinations

def fragment():
    E=[]
    pairs=list(combinations(range(4),2))
    for i,(a,b) in enumerate(pairs): E.extend([(a,i+4),(b,i+4)])
    matchings=[[(0,1),(2,3)],[(0,2),(1,3)],[(0,3),(1,2)]]
    for j,M in enumerate(matchings):
        E.extend((10+j,4+pairs.index(e)) for e in M)
    return E

def robust(E,n=13):
    N=[1<<i for i in range(n)]
    deg=[0]*n
    for a,b in E: N[a]|=1<<b;N[b]|=1<<a;deg[a]+=1;deg[b]+=1
    assert max(deg)<=3
    port=sum(1<<i for i,d in enumerate(deg) if d<3)
    core=((1<<n)-1)^port
    dp=[0]*(1<<n)
    for U in range(1,1<<n):
        if not (U&core):continue
        best=n
        P=U&port
        while P:
            bit=P&-P;P-=bit;best=min(best,dp[U^bit])
        Z=U
        while Z:
            bit=Z&-Z;Z-=bit;u=bit.bit_length()-1
            worst=0;R=N[u]
            while R:
                xbit=R&-R;R-=xbit;x=xbit.bit_length()-1
                worst=max(worst,dp[U&~N[x]])
            best=min(best,1+worst)
        dp[U]=best
    return {'ports':[i for i in range(n) if port>>i&1], 'core_size':core.bit_count(),'robust_value':dp[-1],'core_only_value':dp[core]}

E=fragment()
print('T',robust(E))
for e in E:
    print('delete_edge',e,robust([x for x in E if x!=e]))
