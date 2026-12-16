"""Independent exact regression for total/open uniformity and matroid recognition.
Python 3; networkx only needed for atlas and structural isomorphism checks.
"""
from itertools import combinations, product
from functools import lru_cache
import random

def neighbors(n,edges):
    a=[0]*n
    for u,v in edges: a[u]|=1<<v; a[v]|=1<<u
    return a

def circuit_test(N):
    if 0 in N: return False
    C=list(set(N)); F=(1<<len(N))-1
    for i,a in enumerate(C):
        for b in C[:i]:
            if a&b in (a,b): return False
            if a&b:
                U=a|b; I=F
                for c in C:
                    if c&~U==0: I &= c
                if I: return False
    return True

def closure_exchange_test(N):
    n=len(N); F=(1<<n)-1
    u=[0]*(1<<n)
    for S in range(1,1<<n):
        bit=S&-S; i=bit.bit_length()-1
        u[S]=u[S^bit]|N[i]
    for S in range(1<<n):
        a=u[S]
        for i in range(n):
            if N[i]&~a:
                for j in range(n):
                    if N[j]&~a and not N[j]&~(a|N[i]):
                        if N[i]&~(a|N[j]): return False
    return True

def brute(N):
    n=len(N); F=(1<<n)-1
    @lru_cache(None)
    def go(S):
        u=0
        for i in range(n):
            if S>>i&1: u|=N[i]
        if u==F: return (0,0,0,0)
        lows=[]; highs=[]; olows=[]; ohighs=[]
        if S|u==F: olows=[0]; ohighs=[0]
        for i in range(n):
            if not S>>i&1 and N[i]&~u:
                a,b,c,d=go(S|1<<i)
                lows.append(1+a); highs.append(1+b)
                olows.append(1+c); ohighs.append(1+d)
        assert lows
        return min(lows),max(highs),min(olows),max(ohighs)
    return go(0)

def false_twin_quotient(N):
    reps={}
    for i,a in enumerate(N): reps.setdefault(a,i)
    v=list(reps.values())
    return [sum((1<<j) for j,w in enumerate(v) if N[i]>>w&1) for i in v]

def check(N):
    if not N or 0 in N: return None
    a,b,c,d=brute(N)
    yes=circuit_test(N)
    assert yes==(a==b),(N,a,b)
    assert d==b
    assert (c==d)==(yes and all(N.count(x)>=2 for x in set(N)))
    if yes:
        assert a%2==0
        Q=false_twin_quotient(N)
        assert circuit_test(Q)
        assert brute(Q)[:2]==(a,b)
    assert closure_exchange_test(N)==yes
    return a if yes else 0

def projective_points(q,r):
    return [tuple([0]*i+[1]+list(t)) for i in range(r) for t in product(range(q),repeat=r-i-1)]

def rank(v,q,r):
    a=[list(x) for x in v]; i=0
    for j in range(r):
        k=next((k for k in range(i,len(a)) if a[k][j]%q),None)
        if k is None: continue
        a[i],a[k]=a[k],a[i]
        a[i]=[(x*pow(a[i][j],-1,q))%q for x in a[i]]
        for k in range(i+1,len(a)):
            if a[k][j]: a[k]=[(x-a[k][j]*y)%q for x,y in zip(a[k],a[i])]
        i+=1
    return i

def symplectic(q,r):
    P=projective_points(q,r); n=len(P)
    def B(x,y): return sum(x[i]*y[i+1]-x[i+1]*y[i] for i in range(0,r,2))%q
    N=[sum(1<<j for j,y in enumerate(P) if B(x,y)) for x in P]
    return P,N

def nonincidence(q,r):
    P=projective_points(q,r); m=len(P)
    E=[(i,m+j) for i,x in enumerate(P) for j,y in enumerate(P) if sum(a*b for a,b in zip(x,y))%q]
    return P,neighbors(2*m,E)

def verify_geom(q,r):
    rng=random.Random(q*100+r)
    P,N=symplectic(q,r); n=len(P)
    assert len(set(N))==n and {x.bit_count() for x in N}=={q**(r-1)}
    if n<=100: assert circuit_test(N)
    for _ in range(250):
        S=rng.sample(range(n),rng.randrange(min(n,r+2)+1)); U=0
        for i in S: U|=N[i]
        a=rank([P[i] for i in S],q,r)
        for j in rng.sample(range(n),min(n,12)):
            assert (N[j]&~U==0)==(rank([P[i] for i in S]+[P[j]],q,r)==a)
    print('symplectic',q,r,n,'PASS',flush=True)
    P,N=nonincidence(q,r); m=len(P)
    assert len(set(N))==2*m and {x.bit_count() for x in N}=={q**(r-1)}
    if 2*m<=100: assert circuit_test(N)
    for _ in range(250):
        S=rng.sample(range(2*m),rng.randrange(min(2*m,2*r+2)+1)); U=0
        for i in S: U|=N[i]
        v=[[P[i%m] for i in S if i//m==j] for j in range(2)]
        a=[rank(v[j],q,r) for j in range(2)]
        for i in rng.sample(range(2*m),min(2*m,12)):
            assert (N[i]&~U==0)==(rank(v[i//m]+[P[i%m]],q,r)==a[i//m])
    print('nonincidence',q,r,2*m,'PASS',flush=True)

def main():
    cnt=0; uni=0; k4=0
    for n in range(1,7):
        E=list(combinations(range(n),2)); checked=unif=four=0
        for mask in range(1<<len(E)):
            N=neighbors(n,[e for i,e in enumerate(E) if mask>>i&1]); k=check(N)
            if k is None: continue
            checked+=1; unif+=bool(k); four+=k==4
        cnt+=checked; uni+=unif;k4+=four
        print(n,checked,unif,four,flush=True)
    print('labeled PASS',cnt,uni,k4,flush=True)
    import networkx as nx
    checked=unif=four=0
    for G in nx.graph_atlas_g():
        N=neighbors(len(G),list(G.edges)); k=check(N)
        if k is None: continue
        checked+=1;unif+=bool(k);four+=k==4
        if k==4:
            Q=false_twin_quotient(N); H=nx.Graph(); H.add_nodes_from(range(len(Q)))
            H.add_edges_from((i,j) for i,a in enumerate(Q) for j in range(i) if a>>j&1)
            if nx.is_connected(H):
                assert nx.is_bipartite(H)
                parts=nx.bipartite.sets(H)
                assert len(parts[0])==len(parts[1])>=3 and all(d==len(parts[0])-1 for _,d in H.degree())
            else:
                cc=list(nx.connected_components(H)); assert len(cc)==2
                assert all(len(C)>=2 and H.subgraph(C).number_of_edges()==len(C)*(len(C)-1)//2 for C in cc)
    print('atlas PASS',checked,unif,four,flush=True)
    P,N=symplectic(2,4); assert brute(N)[:2]==(4,4)
    G=nx.Graph();G.add_nodes_from(range(len(N)));G.add_edges_from((i,j) for i,a in enumerate(N) for j in range(i) if a>>j&1)
    assert nx.is_isomorphic(G,nx.line_graph(nx.complete_graph(6)))
    for q,r in [(2,2),(2,4),(3,4),(2,6),(5,4)]: verify_geom(q,r)
    print('ALL PASS',flush=True)

if __name__=='__main__': main()
