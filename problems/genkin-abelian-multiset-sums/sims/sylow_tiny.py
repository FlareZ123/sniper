"""Direct exhaustive small noncyclic, cyclic-Sylow-2 exclusions; no symmetry pruning except translation."""
from itertools import combinations
from math import prod
def factor_chains(m, previous=1):
    if m==1:
        yield ()
    else:
        for d in range(max(previous,2),m+1):
            if d%previous==0 and m%d==0:
                for tail in factor_chains(m//d,d):
                    yield (d,)+tail
def search(n,f):
    M=prod(f); strides=[prod(f[:i]) for i in range(len(f))]
    coords=[tuple(x//s%d for s,d in zip(strides,f)) for x in range(M)]
    add=[[sum((a+b)%d*s for a,b,d,s in zip(coords[x],coords[y],f,strides)) for y in range(M)] for x in range(M)]
    tested=0
    for B in combinations(range(1,M),n-1):
        A=(0,)+B; tested+=1
        target=0
        for x in A: target=add[target][x]
        dp=[[0]*M for _ in range(n+1)]; dp[0][0]=1
        for x in A:
            for k in range(1,n+1):
                for y,c in enumerate(dp[k-1]):
                    if c: dp[k][add[y][x]]=min(2,dp[k][add[y][x]]+c)
        assert dp[n][target]>=1
        assert dp[n][target]!=1,(n,f,A)
    return tested
if __name__=="__main__":
    actual={}
    for n in range(2,6):
        for M in range(1<<(n-1),1<<n):
            for f in factor_chains(M):
                if len(f)>1 and sum(d%2==0 for d in f)<=1:
                    actual[n,f]=search(n,f)
                    print(n,f,M,actual[n,f],flush=True)
    assert actual=={(4,(3,3)):56,(5,(3,6)):2380,(5,(5,5)):10626,(5,(3,3,3)):14950,(5,(3,9)):14950}
