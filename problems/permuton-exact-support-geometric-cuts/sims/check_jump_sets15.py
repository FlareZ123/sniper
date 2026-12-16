"""Exact finite witnesses for jump-set classification and sharp insertion."""
from itertools import combinations
from fractions import Fraction
from check_forward_powers15 import solve

def max_reward(n, K, cap, marked):
    # Vertex-split bipartite min-cost full-marginal transport with diagonal fill.
    N=2*n+2; s=2*n; t=s+1; g=[[] for _ in range(N)]
    def arc(x,y,cap,cost):
        g[x].append([y,cap,cost,len(g[y])]); g[y].append([x,0,-cost,len(g[x])-1])
    total=sum(cap)
    for x,c in enumerate(cap):
        arc(s,x,c,0); arc(n+x,t,c,0)
        for y in {x}|{(x+k)%n for k in K}:
            arc(x,n+y,total,int((x,y) not in marked))
    sent=cost=0
    while sent<total:
        dist=[10**9]*N; prev=[None]*N; dist[s]=0
        for _ in range(N-1):
            change=False
            for u,ds in enumerate(dist):
                if ds==10**9: continue
                for i,(v,c,w,r) in enumerate(g[u]):
                    if c and ds+w<dist[v]:dist[v]=ds+w;prev[v]=(u,i);change=True
            if not change:break
        assert prev[t] is not None
        v=t;aug=total-sent
        while v!=s:
            u,i=prev[v];aug=min(aug,g[u][i][1]);v=u
        v=t
        while v!=s:
            u,i=prev[v];w,cap0,c,rev=g[u][i];g[u][i][1]-=aug;g[v][rev][1]+=aug;v=u
        sent+=aug;cost+=aug*dist[t]
    return total-cost

def classification():
    yes=no=0
    for M in range(1,13):
        for mask in range(1<<(M-1)):
            K={i+1 for i in range(M-1) if mask>>i&1}|{M}
            bad=[(a,b) for a,b in combinations(sorted(K),2) if b-a not in K]
            g=min(K)
            if not bad:
                assert K==set(range(g,M+1,g));yes+=1;continue
            a,b=bad[0]; n=a+b+M; C={0,a,b,a+b}
            assert all({(x+k)%n for k in K}&C=={a+b} for x in (a,b))
            for triple in [(0,a,a+b),(0,b,a+b)]:
                assert all((triple[(i+1)%3]-triple[i])%n in K for i in range(3))
            cap=[int(x in C) for x in range(n)]
            R={(x,(x+k)%n) for x in C for k in K if (x+k)%n in C}
            assert max_reward(n,K,cap,R)==3
            # Positive small capacities on the other cycle intervals: two
            # large source intervals still cannot both be saturated.
            cap=[n if x in C else 1 for x in range(n)]
            targets={y for x in (a,b) for y in ((x+k)%n for k in K)}
            assert sum(cap[y] for y in targets)<2*n
            no+=1
    return yes,no

def sharp():
    tests=0; last={}
    for j in range(1,9):
        for d in [2*j+1,3*j,5*j,10*j,20*j]:
            if d<=2*j:continue
            L=d+j;n=L+j+1
            cap=[0]*j+[1]*(d-j)+[d-j]*(n-d)
            T=tuple((x+1)%n for x in range(n));K=set(range(1,d+1))
            assert min(sum(cap[(x+k)%n] for k in range(d)) for x in range(n))==d-j
            # p*=cap follows from the window-cap theorem; separately check it.
            assert solve(T,tuple(cap),d)[1]==tuple(cap)
            starts=set(range(j,d-j))|set(range(L-j,L))
            marked={(x,(x+j)%n) for x in starts}
            M=sum(min(cap[x],cap[y]) for x,y in marked)
            assert M==(j+1)*(d-j)-j
            B=set(range(d,L));A=set(range(L))
            assert all((x+k)%n not in B for x in set(range(n))-A for k in K)
            assert all(x in A and y not in B for x,y in marked)
            assert sum(cap[x] for x in A-B)==d-j
            if d<=5*j or j<=2:
                v=max_reward(n,K,cap,marked)
                assert Fraction(M,j+1)<=v<=d-j
                tests+=1
            last[j]=Fraction(d-j,M)
    return tests,last
if __name__=='__main__':
    print('classification consecutive/obstruction',classification())
    print('sharp exact flow cases and final upper ratios',sharp())
