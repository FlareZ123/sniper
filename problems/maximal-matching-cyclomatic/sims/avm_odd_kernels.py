from itertools import product, permutations, groupby
from collections import Counter
from avm_tricyclic import canonical, counts, graph6
INF=10000

def table(L):
    out={(a,b,p,q):INF for a,b,p,q in product(range(2),repeat=4)}
    for X in product(range(2),repeat=L):
        if any(X[i]+X[i+1]>1 for i in range(L-1)):continue
        for a,b in product(range(2),repeat=2):
            if X[0]>a or X[-1]>b:continue
            cov=[a]+[X[i-1]|X[i] for i in range(1,L)]+[b]
            if any(not (cov[i] or cov[i+1]) for i in range(L)):continue
            k=(a,b,X[0],X[-1]);out[k]=min(out[k],sum(X))
    return out
T={L:table(L) for L in range(1,10)}

def cases(B,E):
    incident=[[i for i,(u,v) in enumerate(E) if u==x or v==x] for x in range(B)]
    ans=[]
    for choices in product(*[[-1]+x for x in incident]):
        ans.append(tuple((int(choices[u]>=0),int(choices[v]>=0),int(choices[u]==i),int(choices[v]==i)) for i,(u,v) in enumerate(E)))
    return ans

def graph(B,E,L):
    a=[0]*(B+sum(l-1 for l in L));cur=B
    for (u,v),l in zip(E,L):
        w=u
        for j in range(l-1):
            a[w]|=1<<cur;a[cur]|=1<<w;w=cur;cur+=1
        a[w]|=1<<v;a[v]|=1<<w
    return tuple(a)

def test_kernel(name,B,E):
    P=cases(B,E); tested=0; positives={}; maxn=0
    grouped=[list(g) for _,g in groupby(range(len(E)),key=lambda i:E[i])]
    for L in product(range(1,10),repeat=len(E)):
        n=B+sum(l-1 for l in L)
        if n%2==0:continue
        if any(any(L[i]>L[j] for i,j in zip(g,g[1:])) or sum(L[i]==1 for i in g)>1 for g in grouped):continue
        if sum((l-1)//5 for l in L)>=3:continue
        tested+=1; r=n//2; tables=[T[l] for l in L]
        for pattern in P:
            total=0
            for t,k in zip(tables,pattern):
                total+=t[k]
                if total>=r:break
            if total<r:break
        else:
            a=graph(B,E,L); k=canonical(a); exact=counts(a)
            assert set(exact)=={r},(name,L,exact)
            positives.setdefault(k,(L,graph6(a),exact));maxn=max(maxn,n)
    print(name,'tested',tested,'positive iso',len(positives),'maxn',maxn,flush=True)
    for L,g,k in sorted(positives.values(),key=lambda x:(len(x[1]),x[0])):print(' ',L,g,dict(k),flush=True)
    return positives

if __name__=='__main__':
    test_kernel('theta',2,[(0,1)]*3)
    test_kernel('four-path',2,[(0,1)]*4)
    test_kernel('3-3-4',3,[(0,1),(0,2),(0,2),(1,2),(1,2)])
    test_kernel('double-square',4,[(0,1),(0,1),(0,2),(1,3),(2,3),(2,3)])
    test_kernel('K4',4,[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)])
