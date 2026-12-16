from itertools import combinations, product
from random import Random

def peel_bound(s, k):
    return (s+k-2)*(1<<(s-1))+(s-k)*(1<<(s-k-1))+1

def check_peel(labels, edges):
    n=len(labels)
    palette=sorted({labels[u]+labels[v] for u,v in edges})
    s=len(palette)
    if s<2: return
    pairs=list(combinations(range(n),2))
    for k in range(1,s):
        order=palette[:s-k]+palette[s-k:][::-1]
        rank={a:i for i,a in enumerate(order)}
        h=[0]*n
        for u,v in edges:
            j=rank[labels[u]+labels[v]]
            x,y=sorted((u,v),key=labels.__getitem__)
            h[x if j<s-k else y] |= 1<<j
        M=2<<s
        F=[M*x+y for x,y in zip(labels,h)]
        T={F[u]+F[v] for u,v in edges}
        assert len(T)<=peel_bound(s,k)
        for u,v in pairs:
            assert (F[u]+F[v] in T)==((u,v) in edges)
            a=labels[u]+labels[v]
            if a in rank:
                i=rank[a]
                assert bool((h[u]+h[v])&(1<<i))==((u,v) in edges)

def check_graph(r,N,t):
    assert 1<=t<=N and r>=2
    B=N+1; c=t-B
    Q=list(product(range(N+1),repeat=r))
    ix={x:i for i,x in enumerate(Q)}; n=len(Q)
    def L(x): return sum(a*B**i for i,a in enumerate(x))
    E=[]
    for x in Q:
        i=ix[x]
        E.append((i,n+i))
        if any(x):
            j=next(j for j,a in enumerate(x) if a)
            y=list(x); y[j]-=1
            E.append((ix[tuple(y)],n+i))
    z=(0,)*r; w=(t,)+(0,)*(r-1)
    E.append((n+ix[z],n+ix[w]))
    f=[L(x) for x in Q]+[c-L(x) for x in Q]
    g=[2*L(x) for x in Q]+[2*L(x)-1 for x in Q]
    assert len(set(f))==len(set(g))==2*n
    assert len(E)==2*n
    assert {f[u]+f[v] for u,v in E}=={c}|{c-B**i for i in range(r)}
    assert {abs(g[u]-g[v]) for u,v in E}=={2*t}|{2*B**i-1 for i in range(r)}
    A=[[] for _ in range(2*n)]
    for u,v in E[:-1]: A[u].append(v); A[v].append(u)
    D=[-1]*(2*n); D[n+ix[z]]=0; q=[n+ix[z]]
    for u in q:
        for v in A[u]:
            if D[v]<0:D[v]=D[u]+1; q.append(v)
    assert len(q)==2*n and D[n+ix[w]]==2*t
    assert sum(0 in e for e in E)==r+1

cases=0
for n in range(1,6):
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        check_peel(list(range(-n//2,n-n//2)),{e for i,e in enumerate(pairs) if (mask>>i)&1}); cases+=1
rng=Random(20261202)
for _ in range(2000):
    n=rng.randrange(2,13); labels=rng.sample(range(-24,25),n)
    palette=rng.sample(range(-12,13),rng.randrange(1,9))
    edges={e for e in combinations(range(n),2) if sum(labels[i] for i in e) in palette and rng.randrange(3)}
    check_peel(labels,edges);cases+=1
print('PASS peeling',cases)
count=0
for r in range(2,6):
    for N in range(1,6):
        for t in range(1,N+1):
            check_graph(r,N,t); count+=1
print('PASS unicyclic constructions',count)
for r in range(2,31):
    for t in range(1,101):
        ell=2*t+1; C=8*r+2*ell+1
        N=ell*C**(r-1); L=2*r*N
        assert N>=t and ell*(4*L+2*ell+1)**(r-1)<=N**r<(N+1)**r
print('PASS 2900 exact growth inequalities')
