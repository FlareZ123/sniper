from collections import deque

def instance(d,p,b,s):
    assert 3<=p<=d and b,s>=1
    adj=[[]]
    def path(v,l):
        for _ in range(l):
            w=len(adj);adj.append([v]);adj[v].append(w);v=w
        return v
    short=path(0,1); shortleaves=[path(short,d-1) for _ in range(s)]
    long=[];longleaves=[]
    for _ in range(b):
        v=path(0,1);long.append(v);longleaves.append([path(v,d) for _ in range(s)])
    n=len(adj)
    def dist(v):
        a=[-1]*n;a[v]=0;todo=deque([v])
        while todo:
            x=todo.popleft()
            for y in adj[x]:
                if a[y]<0:a[y]=a[x]+1;todo.append(y)
        return a
    D=[dist(v) for v in range(n)]
    good=[{v for v in range(n) if D[short][v]<=1}]+[{v} for v in long]
    U=set.union(*good)
    assert sum(map(len,good))==len(U)
    assert all(D[x][y]<=p for x in U for y in U)
    private=[]
    for g,leaves in zip(good,[shortleaves]+longleaves):
        for ell in leaves:private.append({v for v in range(n) if D[ell][v]<=d}-g)
    assert sum(map(len,private))==len(set.union(*private))
    assert set.union(*private).isdisjoint(U)
    S=[0]+[v for group in longleaves for v in group]
    gamma=b*s+1
    assert len(S)==gamma
    assert all(D[v][w]>p for i,v in enumerate(S) for w in S[i+1:])
    assert all(any(D[v][w]<=d for w in S) for v in range(n))
    assert n==b+2+(b+1)*s*d-s
    a=n+d+1-d*gamma
    return n,gamma,a<0 or 4*n>a*a

if __name__=='__main__':
    k=0
    for d in range(3,10):
        for p in range(3,d+1):
            for b in range(1,6):
                for s in range(1,4):instance(d,p,b,s);k+=1
    print('Checks:',k)
    print('27 vertices:',instance(3,3,3,2))
    for d in range(3,13):
        assert instance(d,d,2*d+1,2)[2]
    print('Fixed-radius examples passed for d=3,...,12.')
