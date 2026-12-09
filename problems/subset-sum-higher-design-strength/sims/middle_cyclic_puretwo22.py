"""Integer middle-size diagnostics for pure 2-primary deletion.
Analytic classification in ../im-results/middle-cyclic-puretwo-singleton-agent22.md.
"""
from itertools import combinations
from math import comb, prod
from middle_cyclic_pureodd22 import group


def expected(N,m,A,b):
    D=N//A
    return (2*b-N//2+A)%N==0 or (2*b)%A==0 and (2*b//A)%2==1 and (A*A>=2*N or m==3 and D==4)


def profile(f,G,ix,add,shift,A):
    n=len(G);N=f[0];m=n//N;k=n//2-1
    a=ix[(A,)+(0,)*(len(f)-1)]
    U=[i for i in range(n) if i not in (0,a)]
    dp=[[0]*n for _ in range(k+1)];dp[0][0]=1
    for y in U:
        sy=shift[y]
        for j in range(k,0,-1):
            prev=dp[j-1];dp[j]=[v+prev[z] for v,z in zip(dp[j],sy)]
    eligible=[x for x,v in enumerate(dp[k]) if v>0]
    for y in U:
        sy=shift[y];r=[0]*n
        for j in range(1,k+1):
            r=[dp[j-1][z]-r[z] for z in sy]
        eligible=[x for x in eligible if 2*r[x]==dp[k][x]]
    expect=[ix[(b,)+(0,)*(len(f)-1)] for b in range(N) if expected(N,m,A,b)]
    assert eligible==expect,(f,A,[G[x] for x in eligible],[G[x] for x in expect])
    if n==12:
        B=[0]*n;R=[[0]*n for _ in range(n)]
        for block in combinations(U,k):
            t=0
            for y in block:t=add[t][y]
            B[t]+=1
            for y in block:R[y][t]+=1
        assert B==dp[k]
        assert [x for x,v in enumerate(B) if v and all(2*R[y][x]==v for y in U)]==eligible
    return n,len(eligible),min(dp[k][x] for x in eligible)


def sigma(j,Q):
    return 1 if j%Q<Q//2 else -1


def scalar_checks():
    count=0
    for r in range(2,13):
        Q=2**r
        for v in range(1,Q,2):
            for d in (3,5,7,9,15):
                assert sum(sigma(v+t*Q,Q*d) for t in range(d))==sigma(v,Q)
                count+=1
            if r==3:
                assert 3%Q==(-1-Q//2)%Q
            if r>=4:
                assert pow(3,2**(r-3),Q)==1+Q//2
            count+=1
    for m in range(5,302,2):
        q=(m//3)|1
        if q>m//3:q-=2
        assert comb(m-1,(m-1)//2)>(m-1)*comb(q-1,(q-1)//2)
        count+=1
    return count


def main():
    types=[(4,3),(4,5),(4,7),(4,9),(4,3,3),(4,15),(4,25),(4,27),(4,9,3),(4,5,5),
           (8,3),(8,5),(8,7),(8,9),(8,3,3),(8,15),(16,3),(16,5),(32,3),(32,5),(64,3)]
    profiles=positive=directions=0;least=None
    for f in types:
        G,ix,add,shift=group(f);N=f[0]
        for h in range(1,N.bit_length()-1):
            q,p,z=profile(f,G,ix,add,shift,2**h)
            profiles+=q;positive+=p;directions+=1
            least=z if least is None else min(least,z)
    print('scalar checks PASS',scalar_checks())
    print('exact DP PASS: types, directions, profiles, positive, minimum block count',len(types),directions,profiles,positive,least)

if __name__=='__main__':main()
