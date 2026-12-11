"""Exact ordered-matching dynamic program and two-wing construction checks.

For every cut c, a crossing block has left endpoints <=c and right endpoints
>c. The increasing-chain DP is seeded by the optimum separated matching on
the prefix before its first left endpoint. Processing cuts increasingly
ensures all such seed values are final. Propagating prefix maxima permits
unused vertices. Brute composition enumeration independently checks the DP
on small instances (and some random graphs).
"""
from itertools import combinations
from random import Random

def longest_snn(G):
    n=len(G)-1
    F=[0]*(n+1)
    for c in range(1,n):
        dp=[0]*(c+1)
        for y in range(c+1,n+1):
            prev=0
            for x in range(1,c+1):
                old=dp[x]
                best=max(old,dp[x-1])
                if G[x][y]: best=max(best,max(prev,F[x-1])+1)
                dp[x]=best
                prev=old
            F[y]=max(F[y],dp[c])
        for y in range(c+1,n+1): F[y]=max(F[y],F[y-1])
    return F[n]

def compositions(k):
    if k==0:
        yield ()
    else:
        for a in range(1,k+1):
            for b in compositions(k-a): yield (a,)+b

def brute_has(G,k):
    for U in combinations(range(1,len(G)),2*k):
        for comp in compositions(k):
            i=0;ok=True
            for a in comp:
                if not all(G[x][y] for x,y in zip(U[i:i+a],U[i+a:i+2*a])):
                    ok=False;break
                i+=2*a
            if ok:return True
    return False

def graph(r,L,R):
    n=L+2*r-1+R
    T=set(range(L+1,L+2*r,2))
    H=set(range(L+2,L+2*r-1,2))
    G=[[False]*(n+1) for _ in range(n+1)]
    for x in range(1,n):
        for y in range(x+1,n+1):
            G[x][y]=x in T or y in T or (x in H and y in H) or y-x>=n-r
    return G

def check():
    count=0
    for r in range(2,21):
        for L,R in [(r,r),(r+2,r+3),(0,3),(1,3),(r-1,r+1),(r+3,1)]:
            n=L+2*r-1+R
            if n<2*(r+1):continue
            G=graph(r,L,R)
            assert longest_snn(G)<=r,(r,L,R)
            e=sum(map(sum,G))
            if L>=r and R>=r:
                assert e==r*n+(r-1)*(r-2)//2,(r,L,R,e)
            if n<=13:
                assert not brute_has(G,r+1),(r,L,R)
            count+=1
    rng=Random(661213)
    num=0
    for n in range(2,12):
        for _ in range(20):
            G=[[False]*(n+1) for _ in range(n+1)]
            for i,j in combinations(range(1,n+1),2):G[i][j]=rng.random()<rng.random()
            best=longest_snn(G)
            assert brute_has(G,best)
            assert not brute_has(G,best+1)
            num+=1
    print(f'PASS {count} wing profiles through r=20; {num} random DP-vs-composition checks')

if __name__=='__main__':check()
