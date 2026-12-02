import networkx as nx
from collections import Counter
INF=10**9

def gamma(T):
    root=next(iter(T)); par={root:None}; order=[root]
    for v in order:
        for w in T[v]:
            if w!=par[v]:par[w]=v;order.append(w)
    dp={}
    for v in reversed(order):
        ch=[w for w in T[v] if w!=par[v]]
        for sel in (0,1):
            base=sum(min(dp[w,0,sel],dp[w,1,sel]) for w in ch)
            delta=min((dp[w,1,sel]-min(dp[w,0,sel],dp[w,1,sel]) for w in ch),default=INF)
            dp[v,sel,1]=sel+base
            dp[v,sel,0]=sel+base+delta
    return min(dp[root,s,0] for s in (0,1))

def shape(T,k):
    if k in (1,2):return len(T)==3*k+2 and max(dict(T.degree()).values())==2
    hubs=[v for v in T if T.degree(v)>=3]
    if len(hubs)!=1:return False
    h=hubs[0]; lengths=[]
    for w in T[h]:
        prev,v=h,w; l=1
        while T.degree(v)==2:
            prev,v=v,next(x for x in T[v] if x!=prev);l+=1
        lengths.append(l)
    c=Counter(lengths); leaves=c.pop(1,0)
    return leaves>=1 and (c==Counter({3:1,5:k-1}) or c==Counter({6:1,5:k-2}))

def metrics(T):
    S={next(iter(T[v])) for v in T if T.degree(v)==1}
    I={v for v in S if not S.intersection(T[v])}
    k=gamma(T)-len(I);m=sum(T.degree(u)==T.degree(v)==2 for u,v in T.edges)
    return k,m

if __name__=='__main__':
    count=0;eq=Counter()
    for n in range(3,18):
        for T in nx.nonisomorphic_trees(n):
            k,m=metrics(T); equal=m==3*k-(1 if k<=2 else 2)
            assert m<=3*k-(1 if k<=2 else 2)
            assert equal==shape(T,k),(n,k,m,list(T.edges))
            count+=1
            if equal:eq[k]+=1
    print('PASS',count,'trees; equality counts',dict(sorted(eq.items())))
