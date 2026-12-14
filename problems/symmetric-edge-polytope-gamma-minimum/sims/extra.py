from theta import hstar,gamma
from math import comb
def balls(a,T):
    n=2;edges=[]
    for k in a:
        path=[0]+list(range(n,n+k-1))+[1]; n+=k-1
        edges+=list(zip(path,path[1:]))
    buckets=[set() for _ in range(T+1)]; b=[0]*n
    def f(i,cost):
        if i==len(edges):
            buckets[cost].add(tuple(b));return
        u,v=edges[i]
        for k in range(-(T-cost),T-cost+1):
            b[u]+=k;b[v]-=k;f(i+1,cost+abs(k));b[u]-=k;b[v]+=k
    f(0,0)
    all_b=set(); L=[]
    for s in buckets:all_b|=s;L.append(len(all_b))
    return L
for a in [(1,2),(2,2),(2,3),(3,3),(1,2,2),(2,2,2),(1,3,4),(2,3,4),(3,3,3),(2,2,2,2),(1,2,3,4)]:
    d=1+sum(k-1 for k in a); h=hstar(a)
    L=[sum(h[j]*comb(d+t-j,d) for j in range(min(t,d)+1)) for t in range(5)]
    assert L==balls(a,4),(a,L,balls(a,4))
print('literal flow balls: 55 counts passed')
for b in range(5,201):
    C=[comb(2*b,b-j) for j in range(b+1)]
    A=[sum(C[j]*(0,1,-1)[j%3] for j in range(r+1,b+1)) for r in range(b+1)]
    assert A[1]<0 and all(abs(v)<-A[1] for r,v in enumerate(A) if r!=1),(b,A)
    assert C[1]-2*A[0]>0
print('root-of-unity dominance: b=5..200 passed')
