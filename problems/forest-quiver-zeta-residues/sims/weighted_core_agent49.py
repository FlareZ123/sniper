"""Exact diagnostics for weighted-core valuation theorem; no floating point."""
from fractions import Fraction as F
from itertools import combinations
from random import Random
import networkx as nx


def ideals(N, edges):
    return [I for I in range(1, (1<<N)-1)
            if all(not(I>>v&1) or I>>u&1 for u,v in edges)]


def series_chain(N, edges, n, w, L):
    """Independent order-ideal chain recurrence for H(x) at 0."""
    m=sum(w); d=[1]*N
    for u,v in edges: d[u]-=1
    one=[1]+[0]*(L-1); ans=one[:]; dp={}
    for I in ideals(N,edges):
        a=one[:]
        for J,b in dp.items():
            if J&I==J:
                for j,v in enumerate(b): a[j]+=v
        e=sum(w[v]+m*(n-1)*d[v] for v in range(N) if I>>v&1)
        assert e
        b=[0]*L; h=abs(e)
        if e>0:
            for j in range(L): b[j]=-a[j]+(b[j-h] if j>=h else 0)
        else:
            for j in range(h,L): b[j]=a[j-h]+b[j-h]
        dp[I]=b
        for j,v in enumerate(b): ans[j]+=v
    return ans


def compatible(I,J):
    return I&J in (0,I,J)


def shiftgeom(a,h,shift=0,sign=1):
    b=[0]*len(a)
    for j in range(shift,len(a)):
        b[j]=sign*a[j-shift]+(b[j-h] if j>=h else 0)
    return b


def series_contracted(N,edges,n,w,L):
    """Negative-family expansion with the Euler characteristic formula."""
    m=sum(w); G=nx.Graph(); G.add_nodes_from(range(N)); G.add_edges_from(edges)
    cuts=[]; d=[1]*N
    for u,v in edges:
        d[u]-=1; G.remove_edge(u,v)
        S=sum(1<<j for j in nx.node_connected_component(G,u));G.add_edge(u,v)
        s=sum(w[j] for j in range(N) if S>>j&1);cuts.append((S,s))
    neg=[]
    for I in ideals(N,edges):
        if not nx.is_connected(G.subgraph(j for j in range(N) if I>>j&1)):continue
        e=sum(w[j]+m*(n-1)*d[j] for j in range(N) if I>>j&1)
        if e<0 and -e<L:neg.append((I,-e))
    ans=[0]*L
    def visit(start, chosen, degree):
        active=[(S,s) for S,s in cuts if all(compatible(S,I) for I,h in chosen)]
        H=[0]*L
        for v in range(N):
            if not d[v]:continue
            a=[d[v]]+[0]*(L-1)
            for S,s in active:
                if not S>>v&1: a=shiftgeom(a,s,s,-1)
            for I,h in chosen:a=shiftgeom(a,h,h,1)
            for j,c in enumerate(a):H[j]+=c
        for j,c in enumerate(H):ans[j]+=c
        for i in range(start,len(neg)):
            I,h=neg[i]
            if degree+h<L and all(compatible(I,J) for J,k in chosen):
                visit(i+1,chosen+[(I,h)],degree+h)
    visit(0,[],0)
    return ans


def chain_rational(N,edges,n,w,t):
    """Independent ideal-chain evaluation at rational t=x^-1."""
    m=sum(w);d=[1]*N
    for u,v in edges:d[u]-=1
    dp={}
    for I in ideals(N,edges):
        e=sum(w[v]+m*(n-1)*d[v] for v in range(N) if I>>v&1)
        z=t**e
        dp[I]=z/(1-z)*(1+sum(v for J,v in dp.items() if I&J==J))
    return 1+sum(dp.values())


def double_y_rational(a,b,d,e,c,n,t):
    m=a+b+d+e+c;q=t**(-m);U=t**(a+d);V=t**(b+e)
    D=q**(1-n)*t**d;E=q**(1-n)*t**e;Z=q**(-n)
    P=q**2*t**(d+e)-q*t**(a+d+e)-q*t**(b+d+e)+q**n*t**(a+b+d+e)+(1-q**n)*(U+V)-1+q**(n-1)*(t**a+t**b)-q**(n-2)*t**(a+b)
    den=(D-U)*(D-Z)*(E-V)*(E-Z)*(U-1)*(V-1)*(D*E-Z)
    return P*(D*E)**3/(q**2*t**(d+e)*den)


def test():
    rng=Random(49);nc=0;ns=0;ny=0
    for N in range(2,8):
        for G in nx.nonisomorphic_trees(N):
            E=list(G.edges())
            for bits in range(1<<(N-1)):
                edges=[(v,u) if bits>>i&1 else (u,v) for i,(u,v) in enumerate(E)]
                w=[rng.randint(1,4) for _ in range(N)]
                n=rng.choice([2,3,4]);L=min(2*sum(w)+2,45)
                assert series_chain(N,edges,n,w,L)==series_contracted(N,edges,n,w,L),(N,edges,n,w)
                nc+=1
    for k in range(2,6):
        E=[(i,0) for i in range(1,k+1)]+[(i,i+k) for i in range(1,k+1)]
        for _ in range(12):
            w=[rng.randint(1,6) for _ in range(2*k+1)];A=[w[i]+w[i+k] for i in range(1,k+1)]
            M=max(max(A),max(w[i]+w[j] for i,j in combinations(range(1,k+1),2)))
            C=A.count(M)-sum(w[i]+w[j]==M for i,j in combinations(range(1,k+1),2))
            S=sum(A);h=series_chain(2*k+1,E,2,w,S-M+1)
            # Unit factors in the normalized expression do not change this coefficient.
            assert all(v==0 for v in h[:S-M]),(k,w,h)
            assert h[S-M]==(-1)**k*C,(k,w,h,C,S,M)
            ns+=1
    for _ in range(100):
        a,b,d,e,c=[rng.randint(1,6) for _ in range(5)];n=rng.choice([2,3,4,5]);t=F(rng.randint(1,4),5)
        H=chain_rational(5,[(0,4),(1,4),(0,2),(1,3)],n,[a,b,d,e,c],t)
        assert H==double_y_rational(a,b,d,e,c,n,t),(a,b,d,e,c,n,t)
        ny+=1
    print(f'PASS {nc} weighted oriented tree series; {ns} arbitrary-size central-source leading coefficients; {ny} exact double-Y rational values')

if __name__=='__main__':test()
