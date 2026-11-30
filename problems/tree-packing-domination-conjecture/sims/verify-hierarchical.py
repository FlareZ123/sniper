from collections import deque

def instance(d,p,b,c,s):
    assert 4<=p<=d and 2<=b<=c and s>=1
    q=p//4;h=d-q
    adj=[[]]
    def path(v,l):
        for _ in range(l):
            w=len(adj);adj.append([v]);adj[v].append(w);v=w
        return v
    roots=[]; hubs=[]; leaves=[]
    for i in range(b):
        r=path(0,1);roots.append(r);hubs.append([]);leaves.append([])
        for j in range(c):
            u=path(r,q);hubs[i].append(u);leaves[i].append([path(u,h) for _ in range(s)])
    n=len(adj)
    def dist(v):
        a=[-1]*n;a[v]=0;todo=deque([v])
        while todo:
            x=todo.popleft()
            for y in adj[x]:
                if a[y]<0:a[y]=a[x]+1;todo.append(y)
        return a
    D=[dist(v) for v in range(n)]
    good=[[{v for v in range(n) if D[u][v]<=q} for u in us] for us in hubs]
    unions=[set.union(*gs) for gs in good]
    assert n==1+b+b*c*(q+s*h)
    assert all(D[x][y]<=p for U in unions for x in U for y in U)
    assert all(U.isdisjoint(V) for i,U in enumerate(unions) for V in unions[i+1:])
    assert all(B&C=={roots[i]} for i,gs in enumerate(good) for j,B in enumerate(gs) for C in gs[j+1:])
    assert all(D[r][v]<=p for i,r in enumerate(roots) for j,U in enumerate(unions) if j!=i for v in U)
    private=[]
    for i in range(b):
        for j in range(c):
            for ell in leaves[i][j]:
                private.append({v for v in range(n) if D[ell][v]<=d}-good[i][j])
    assert sum(map(len,private))==len(set.union(*private))
    assert set.union(*private).isdisjoint(set.union(*unions))
    W=[roots[0]]+[x for ls in leaves[1:] for l in ls for x in l]
    gamma=(b-1)*c*s+1
    assert len(W)==gamma
    assert all(D[v][w]>p for i,v in enumerate(W) for w in W[i+1:])
    assert all(any(D[v][w]<=d for w in W) for v in range(n))
    assert gamma<=b*(c-1)*s+b
    a=n+d+1-d*gamma
    return n,gamma,a<0 or 4*n>a*a

if __name__=='__main__':
    k=0
    for d in range(4,9):
        for p in range(4,d+1):
            for b in range(2,5):
                for c in range(b,5):
                    for s in range(1,4):instance(d,p,b,c,s);k+=1
    print('Checks:',k)
    print('p=4:',instance(4,4,4,4,3))
    print('p=5:',instance(5,5,5,5,3))
