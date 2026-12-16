"""Independent BFS diagnostic for layered geodesic counts, Python standard library."""
from collections import deque
from itertools import product
from math import prod

def bfs(a):
    v=[(i,j) for i,x in enumerate(a) for j in range(x)]
    adj=[[j for j,y in enumerate(v) if abs(x[0]-y[0])==1] for x in v]
    total=len(v)
    for i in range(len(v)):
        d=[-1]*len(v); w=[0]*len(v); d[i]=0; w[i]=1; q=deque([i])
        while q:
            x=q.popleft()
            for y in adj[x]:
                if d[y]<0: d[y]=d[x]+1;q.append(y)
                if d[y]==d[x]+1: w[y]+=w[x]
        total+=sum(w[i+1:])
    return total

def closed(a):
    return sum(prod(a[i:j+1]) for i in range(len(a)) for j in range(i,len(a)))+sum(x*y*(x+y-2)//2 for x,y in zip(a,a[1:]))

if __name__ == "__main__":
    n=0
    for t in range(2,7):
        for a in product(range(1,5),repeat=t):
            assert bfs(a)==closed(a),a;n+=1
    for k in range(1,21):
        h=(1,2)+(3,)*k+(2,1);u=(3,)*(k+2)
        assert bfs(h)==(121*3**k+66*k-9)//4
        assert bfs(u)==(81*3**k+66*k+51)//4
    print('PASS',n,'layer compositions, 40 benchmark graphs')
