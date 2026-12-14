#!/usr/bin/env python3
"""Independent exact replay of the order-20..22 D=8 high-cut scalar gate."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
TAU, TAU_NT = F(2,9), F(9,40)
P_OLD, P_NEW = F(8,9)**7, F(559,630)**7
A, M = F(1674427,8769900), -F(4172173,26309700)
EXPECTED = {
 (20,2):F(75686704238029,815619774532500),
 (20,4):F(56366971504679,701433006097950),
 (20,6):F(181276347047509858,4935519160639790625),
 (21,2):F(1704377202447578362928939,23106409685636961474000000),
 (21,4):F(19937025695535908680673,537358364782254918000000),
 (21,6):F(14246104316325107855289797,2702375216489959982622000000),
 (22,2):F(843786893044715838412787,9723627553202708040000000),
 (22,4):F(46854957048641685971319277,1611563324475543558840000000),
 (22,6):F(7520029469779518762352747,889967806053658383240000000),
}
def cut_lb(k,s,root):
    return s*(9-s)-(8-k)*root+2*root*max(0,s-1-k)
def packing(n,k,K):
    """Two-resource DP on ordinary vertices and the unique root."""
    N=n-1; dp=[[0,0] for _ in range(N+1)]
    for size in range(2,n//2+1):
        for r in (0,1):
            if cut_lb(k,size,r)>K or cut_lb(k,n-size,1-r)>K: continue
            ordinary=size-r
            children=(max(dp[ordinary-1][1],dp[ordinary][0]) if r else dp[ordinary-1][0])
            value=1+children
            for o in range(ordinary,N+1):
                for roots in range(r,2):
                    dp[o][roots]=max(dp[o][roots],dp[o-ordinary][roots-r]+value)
    return max(dp[N][0],dp[N-1][1])
def target3(n,k): return 3*(n-1)*A+3*(k//2)*M
def scalar_bound(n,k,counts,leaf,chord):
    N=n-1; m=4*N+k//2
    U=F(m-1,m+48); V=F(m-1,m-1+(k-1)**2); ell=F(k+6,8*k-1)
    lo=k*ell; hi=min(k*V,N-TAU*(m-k)); beta=F(1,7)
    P=P_NEW if leaf else P_OLD
    correction=F(counts[0],20)+F(counts[1],30)+F(counts[2],42)
    tmax=10*(N//5)+(N%5)*(N%5-1)//2
    vals=[]; reserves=[]
    for mu in (lo,hi):
        z=((TAU+U)*(N-mu)-TAU*U*(m-k)+(ell+V)*mu-ell*V*k
           +(beta+(F(1,4)-beta)*P)*N
           +(F(2,k)-beta)*((k-mu)/(k-1))**(k-1)+correction)
        reserve=F(0)
        if chord:
            reserve=(TAU_NT-TAU)*((m-k)*U-N+mu-tmax*(U-TAU))
            assert reserve>0; z-=reserve
        vals.append(z); reserves.append(reserve)
    return max(vals),reserves
def invert(A):
    n=len(A); a=[list(map(F,row))+[F(int(i==j)) for j in range(n)] for i,row in enumerate(A)]
    for c in range(n):
        p=next(r for r in range(c,n) if a[r][c]); a[c],a[p]=a[p],a[c]
        q=a[c][c]; a[c]=[x/q for x in a[c]]
        for r in range(n):
            if r==c: continue
            q=a[r][c]
            if q: a[r]=[x-q*y for x,y in zip(a[r],a[c])]
    inv=[row[n:] for row in a]
    assert all(sum(A[i][h]*inv[h][j] for h in range(n))==int(i==j) for i in range(n) for j in range(n))
    return inv
def exceptional_graph(profile):
    edges=list(combinations(range(8),2))+list(combinations(range(8,16),2))+list(combinations(range(16,22),2))
    ia,ib=0,8
    for i,a in enumerate(profile):
        for _ in range(a): edges.append((ia,16+i)); ia+=1
        for _ in range(3-a): edges.append((ib,16+i)); ib+=1
    edges.append((15,21)); assert ia==8 and ib==15 and len(edges)==87 and len(set(edges))==87
    deg=[0]*22
    for u,v in edges: deg[u]+=1;deg[v]+=1
    assert deg==[8]*21+[6]
    return edges
def exact_j0(edges):
    L=[[0]*21 for _ in range(21)]
    for u,v in edges:
        if u<21: L[u][u]+=1
        if v<21: L[v][v]+=1
        if u<21 and v<21: L[u][v]-=1;L[v][u]-=1
    P=invert(L)+[[F(0)]*21]; P=[row+[F(0)] for row in P]
    return sum((P[u][u]-P[v][u])**2+(P[v][v]-P[u][v])**2 for u,v in edges)
def main():
    assert TAU_NT-TAU==F(1,360) and F(16,71)>TAU_NT>TAU
    assert 4*TAU+4*TAU_NT==F(161,90) and ((8-F(161,90))/7)**7==P_NEW<P_OLD
    raw={20:{2:(5,5,7),4:(5,6,6),6:(5,5,7)},21:{2:(6,6,8),4:(6,7,7),6:(6,6,8)},22:{2:(7,7,9),4:(7,8,8),6:(7,7,9)}}
    for n in (20,21,22):
        for k in (2,4,6):
            counts=tuple(packing(n,k,K) for K in (8,10,12)); assert counts==raw[n][k]
            used=list(counts)
            if k==6: used[0]-=1
            bound,reserves=scalar_bound(n,k,used,n>=21,n==22)
            margin=target3(n,k)-bound
            assert margin==EXPECTED[n,k]>0
            print("profile",n,k,"q",tuple(used),"margin",margin,"reserve",reserves)
    j0s=[F(570058421,193635468),F(8746170013,2981464200),F(19725817223,6745993956),F(14847221,5092308),F(306851681,105241032),F(24593537027,8457009444)]
    profiles=[p for p in combinations_with_replacement(range(4),5) if sum(p)==8]; assert len(profiles)==6
    for p,want in zip(profiles,j0s):
        got=exact_j0(exceptional_graph(p)); assert got==want
        assert target3(22,6)/3-got>0
        print("exception",p,"J0",got)
    print("PASS: independent packing, nine rational margins, six Green inverses")
if __name__=="__main__": main()
