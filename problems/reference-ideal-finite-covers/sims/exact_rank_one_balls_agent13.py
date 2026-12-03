"""Exact rank-one radial minima and width-two weighted antichain diagnostics."""
from collections import Counter, deque
from itertools import product, combinations
from random import Random
from residue_growth_agent13 import ideals, thick_rank
from interval_order_radial_agent13 import radial_bound


def balanced(a,s,N):
    w=len(a);q,r=divmod((s-sum(a))//N,w)
    assert (s-sum(a))%N==0
    top=set(sorted(range(w),key=lambda i:(a[i],i))[:r])
    return tuple(a[i]+N*(q+(i in top)) for i in range(w))


def in_band(x,N):
    return all(1-N<=x[i]-x[j]<=N for i in range(len(x)) for j in range(i+1,len(x)))


def diamond(w,R):
    def go(x,rem):
        if len(x)==w:
            yield x;return
        for a in range(-rem,rem+1):yield from go(x+(a,),rem-abs(a))
    yield from go((),R)


def band_profiles(w,N):
    for j in range(w):
        for left in product(range(1,N+1),repeat=j):
            for right in product(range(N),repeat=w-j-1):yield left+(0,)+right


def maxflow(V,weights,N):
    # Capacitated Dilworth bipartite graph. Extract a max-weight antichain.
    n=len(V);src=2*n;snk=2*n+1;adj=[[] for _ in range(2*n+2)]
    def edge(u,v,c):
        adj[u].append([v,c,len(adj[v])]);adj[v].append([u,0,len(adj[u])-1])
    total=sum(weights);inf=total+1
    for i,c in enumerate(weights):edge(src,i,c);edge(n+i,snk,c)
    for i,(x,y) in enumerate(V):
        for j,(a,b) in enumerate(V):
            if a-x>=N and y-b>=N:edge(i,n+j,inf)
    flow=0
    while True:
        par={src:None};Q=deque([src])
        while Q and snk not in par:
            u=Q.popleft()
            for k,(v,c,rev) in enumerate(adj[u]):
                if c>0 and v not in par:par[v]=(u,k);Q.append(v)
        if snk not in par:break
        amt=inf;v=snk
        while v!=src:u,k=par[v];amt=min(amt,adj[u][k][1]);v=u
        v=snk
        while v!=src:
            u,k=par[v];rev=adj[u][k][2];adj[u][k][1]-=amt;adj[v][rev][1]+=amt;v=u
        flow+=amt
    A=[v for i,v in enumerate(V) if i in par and n+i not in par]
    assert sum(weights[i] for i,v in enumerate(V) if v in A)==total-flow
    return total-flow,set(A)


def support_extension(S):
    S=sorted(S);w=len(S[0]);lo=tuple(min(x[i] for x in S) for i in range(w));hi=tuple(max(x[i] for x in S) for i in range(w));nodes=[];chains=[]
    for i in range(w):
        C=[]
        for a in range(lo[i]+1,hi[i]+1):
            C.append(len(nodes));nodes.append((i,a,sum(1<<j for j,x in enumerate(S) if x[i]>=a)))
        chains.append(C)
    le=[[a==b or (nodes[a][2]!=nodes[b][2] and nodes[b][2]&~nodes[a][2]==0) or (nodes[a][2]==nodes[b][2] and a<b) for b in range(len(nodes))] for a in range(len(nodes))]
    return le,chains,lo


def main():
    rng=Random(131306);vectors=cases=profiles=0
    for w in range(2,7):
        for N in range(2,6):
            pp=list(band_profiles(w,N));assert len(pp)==w*N**(w-1)
            C=Counter(sum(x)%w for x in pp);assert set(C.values())=={N**(w-1)}
            profiles+=len(pp)
            for R in range(0,min(9,(w-1)*(N-1)+3)):
                classes=set();actual=0
                for x in diamond(w,R):
                    s=sum(x);a=tuple(v%N for v in x);y=balanced(a,s,N)
                    assert sum(y)==s and tuple(v%N for v in y)==a and in_band(y,N)
                    assert sum(map(abs,y))<=sum(map(abs,x))
                    classes.add((s,a));actual+=in_band(x,N);vectors+=1
                assert actual==len(classes),(w,N,R,actual,len(classes))
                b=(w-1)*(N-1)
                if R>=b+1:assert actual==(2*R+1)*N**(w-1)
                if R==b:
                    deficit=N-1 if w==2 else w-1 if N==2 else 2
                    assert actual==(2*R+1)*N**(w-1)-deficit
                if N==2:assert actual==radial_bound(w,[1]*(R+1))
                cases+=1
            for _ in range(1000):
                x=tuple(rng.randrange(-1000,1001) for i in range(w));s=sum(x);a=tuple(v%N for v in x);y=balanced(a,s,N)
                assert in_band(y,N) and sum(y)==s and tuple(v%N for v in y)==a and sum(map(abs,y))<=sum(map(abs,x))
                vectors+=1
    wc=realized=0
    for N in range(2,6):
        for R in range(0,7):
            V=[x for x in diamond(2,R) if not(x[0]>=N and x[1]<=-N or x[0]<=-N and x[1]>=N)]
            for c in ([1]*(R+1),[0]*R+[1],[rng.randrange(6) for i in range(R+1)]):
                val,A=maxflow(V,[c[abs(x)+abs(y)] for x,y in V],N);A.add((0,0))
                assert all(not(a-x>=N and y-b>=N) for x,y in A for a,b in A)
                le,chains,lo=support_extension(A);L=ideals(le,chains)
                S={tuple(x[i]+lo[i] for i in range(2)) for x,_ in L}
                assert A<=S and thick_rank(le,N,2)<=1
                got=sum(c[d] for x in S if (d:=sum(map(abs,x)))<=R)
                assert got==val,(N,R,c,val,got)
                if c==[1]*(R+1):assert val==(2*R*R+2*R+1 if R<N else (2*R+1)*N)
                if N==2:assert val==radial_bound(2,c)
                wc+=1;realized+=len(S)
    print(f'PASS {cases} band/radius cases, {vectors:,} lattice vectors, {profiles:,} normalized profiles; {wc} weighted antichains, {realized:,} realized ideals')


if __name__=='__main__':main()
