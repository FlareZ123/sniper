from itertools import combinations
from functools import lru_cache
import random
import networkx as nx

def bits(x):
    while x:
        a=x&-x;yield a.bit_length()-1;x^=a

def neighbors(G):
    n=len(G);return [sum(1<<j for j in G[i]) for i in range(n)]

def zrank(N,active=None,loop=0):
    n=len(N);active=(1<<n)-1 if active is None else active
    C=[(N[i]|(1<<i))&active for i in range(n)]
    A=[(N[i]|((loop>>i&1)<<i))&active for i in range(n)]
    @lru_cache(None)
    def f(covered):return max([0]+[1+f(covered|C[i]) for i in bits(active) if A[i]&~covered])
    return f(0)

def upper_total(N):
    if not N or 0 in N:return None
    n=len(N);F=(1<<n)-1;best=0
    for s in range(1,1<<n):
        if s.bit_count()<=best:continue
        U=V=0
        for i in bits(s):V|=U&N[i];U|=N[i]
        if U==F and all(N[i]&~V for i in bits(s)):best=s.bit_count()
    return best

def true_twin_classes(N):
    D={}
    for i,x in enumerate(N):D.setdefault(x|(1<<i),[]).append(i)
    return list(D.values())

def alpha2(N):
    reps=[v[0] for v in true_twin_classes(N) if len(v)>=2]
    best=0
    for s in range(1<<len(reps)):
        r=[reps[i] for i in bits(s)]
        if len(r)>best and all(not(N[i]>>j&1) for i,j in combinations(r,2)):best=len(r)
    return best

def make_graph(l,H,labels,sizes=None):
    if sizes is None:sizes=[2]*l
    G=nx.Graph();r=[];n=0
    for k in sizes:r.append(list(range(n,n+k)));n+=k
    G.add_nodes_from(range(n+len(H)))
    for L in r:G.add_edges_from(combinations(L,2))
    for i,L in enumerate(labels):
        for j in bits(L):G.add_edges_from((n+i,x) for x in r[j])
    G.add_edges_from((n+i,n+j) for i,a in enumerate(H) for j in bits(a) if j>i)
    return G

def quotient(l,H,L):return [sum(1<<(l+j) for j,t in enumerate(L) if t>>i&1) for i in range(l)]+[(a<<l)|t for a,t in zip(H,L)]

def peel(l,H,L,X,B):
    W=X|(B<<l);Q=quotient(l,H,L);C=[a|1<<i for i,a in enumerate(Q)];A=[a|((i<l)<<i) for i,a in enumerate(Q)]
    while W:
        for i,a in enumerate(C):
            t=W&a
            if t and t&(t-1)==0 and A[i]&t:W^=t;break
        else:break
    return W

def stopping(l,H,L,X,B):
    if not X and not B:return False
    for i in range(l):
        c=sum(1 for j in bits(B) if L[j]>>i&1)
        if (X>>i&1 and c==0) or (not(X>>i&1) and c==1):return False
    for j,a in enumerate(H):
        c=(L[j]&X).bit_count()+(a&B).bit_count()
        if not(B>>j&1) and c==1:return False
    return True

def obstruction_check(l,H,L):
    F=(1<<l)-1;n=len(H)
    for b in range(1,min(l+1,n)+1):
        for I in combinations(range(n),b):
            B=sum(1<<i for i in I)
            for Y in combinations(range(l),b-1):
                X=F^sum(1<<i for i in Y)
                W=peel(l,H,L,X,B)
                if W==0:return False
                assert stopping(l,H,L,W&F,W>>l)
    return True

def maxminimalcover(labels,inds,l):
    if not inds:return 0
    n=len(inds);C=[sum(1<<j for j,i in enumerate(inds) if labels[i]>>u&1) for u in range(l)];F=(1<<n)-1;best=0
    for s in range(1,1<<l):
        if s.bit_count()<=best:continue
        U=V=0
        for i in bits(s):V|=U&C[i];U|=C[i]
        if U==F and all(C[i]&~V for i in bits(s)):best=s.bit_count()
    return best

def p17(l,H,L):
    for i in range(len(H)):
        for j in range(i):
            t=(L[i]&L[j]).bit_count()
            if (H[i]>>j&1 and t==0) or (not(H[i]>>j&1) and t==1):return False
    for B in range(1,1<<len(H)):
        X=0;iso=[]
        for j in bits(B):
            X|=L[j]
            if not(H[j]&B):iso.append(j)
        if zrank(H,B)+maxminimalcover(L,iso,l)>X.bit_count():return False
    return True

def main():
    eq=0;t=0
    for G in nx.graph_atlas_g():
        N=neighbors(G)
        if not N or 0 in N:continue
        a,b,c=upper_total(N),zrank(N),alpha2(N);assert (a==2*b)==(b==c),(N,a,b,c)
        t+=1;eq+=a==2*b
    print('atlas equality criterion PASS',t,eq,flush=True)
    rng=random.Random(9217);tested=0;equal=0
    for l in range(2,6):
        A=[s for s in range(1,1<<l) if s.bit_count()>=2]
        for h in range(0,8):
            for _ in range(100):
                L=[rng.choice(A) for _ in range(h)];H=[0]*h
                for i,j in combinations(range(h),2):
                    if rng.randrange(2):H[i]|=1<<j;H[j]|=1<<i
                Q=quotient(l,H,L);z=zrank(Q,loop=(1<<l)-1);G=make_graph(l,H,L);a=zrank(neighbors(G));assert a==z
                ok=obstruction_check(l,H,L);assert ok==(z==l),(l,H,L,z,ok)
                tested+=1;equal+=ok
    print('decomposition tests PASS',tested,equal,flush=True)
    t=0
    for H0 in nx.graph_atlas_g():
        H=neighbors(H0);q=zrank(H);r=H.count(0)
        for l in (1,2,3):
            G=make_graph(l,H,[(1<<l)-1]*len(H));assert zrank(neighbors(G))==max(l,q+min(r,2)),(H,l)
            if r:assert upper_total(neighbors(G))==2*l
            t+=1
    print('full join formula PASS',t,flush=True)
    for l in range(2,7):
        H=[1<<(i^1) for i in range(2*(l-1))]+[0,0];L=[(1<<l)-1]*len(H)
        assert p17(l,H,L);assert zrank(quotient(l,H,L),loop=(1<<l)-1)==l+1
        if l<=4:assert upper_total(neighbors(make_graph(l,H,L)))==2*l
    print('counterexample family PASS l=2..6',flush=True)
if __name__=='__main__':main()
