"""Exact order-18 and order-20 Latin-square certificates."""
G={18:[
[1,1,4,2,0,3,4,0,4,0,4,0,4,0,3,0,2,4],
[1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[3,3,0,3,3,0,3,1,3,3,0,3,1,2,3,1,3,1],
[-3,0,-3,-3,0,-3,-3,-1,-3,-1,-3,-1,-3,-1,-3,1,-3,-3],
[0,-2,-1,0,-2,0,-2,0,-2,-1,-1,0,-2,1,-2,-2,0,-2],
[-2,-1,0,-2,-1,0,-2,0,-2,-1,0,-2,0,-2,-1,0,-2,0]],
20:[
[0]*20,
[1,3,0,4,2,0,3,4,0,4,0,3,0,2,3,4,0,3,0,4],
[1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
[2,0,2,0,2,0,2,0,1,1,1,2,0,2,0,1,2,0,2,0],
[-3,-2,0,-3,-3,0,-3,-3,-1,-3,-1,-3,1,-3,-3,-3,-1,-3,0,-3],
[-1,0,-2,-1,-1,0,-2,-1,0,-2,0,-2,-1,-1,0,-2,-1,0,-2,-1]]}
P={18:[(1,0),(3,15),(4,13)],20:[(2,0),(4,12),(7,14)]}
T={18:[
[8,10,0,15,13,5,1,14,9,17,12,4,2,3,6,16,11,7],
[6,0,8,4,13,7,17,10,1,15,9,11,2,3,12,14,5,16],
[12,0,1,15,3,5,9,7,4,13,8,10,14,16,17,2,11,6]],
20:[
[1,7,18,4,12,8,16,14,3,6,17,5,11,13,0,15,9,2,10,19],
[18,15,0,4,2,10,8,14,9,12,3,1,19,17,5,13,11,7,16,6],
[5,15,0,6,12,8,16,2,13,3,9,17,14,1,4,7,19,10,18,11]]}

def check(n):
    m=n//2; S=set(range(n));D=[row[:] for row in G[n]]+[[0]*n for _ in range(n-len(G[n]))]
    if n==20:
        for c in range(n):
            x=(c-13)%n
            D[6][c]=1 if x in (1,2) else 2 if x%2 else 0
            D[7][c]=1 if x==1 else -1 if x==2 else 0
            D[8][c]=-2 if x%2 else 0
    L=[[(r+c+D[r][c])%n for c in range(n)] for r in range(n)]
    assert all(set(row)==S for row in L)
    assert all({L[r][c] for r in S}==S for c in S)
    lo=sum(map(min,D));hi=sum(map(max,D))
    assert (lo,hi)==(-m+1,m+1)
    assert [s for s in range(lo,hi+1) if s%n==m]==[m]
    assert len({r for r,c in P[n]})==3
    for r,c in P[n]:
        assert D[r][c]==max(D[r])==1 and max(D[r][k] for k in S-{c})==0
    for j,t in enumerate(T[n]):
        assert len(t)==n and set(t)==S and {L[r][c] for r,c in enumerate(t)}==S
        assert sum(D[r][c] for r,c in enumerate(t))==m
        assert [t[r]==c for r,c in P[n]]==[i!=j for i in range(3)]
    assert all(len({t[r] for t in T[n]})>1 for r in S)
    print(n,'PASS',lo,hi,'specials',P[n])

if __name__=='__main__':
    for n in (18,20):check(n)
