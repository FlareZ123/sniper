"""Exact diagnostics for the odd-bridge unit-arm theorem. No dependencies.
The theorem is analytic; these finite checks are not a proof.
"""
from collections import Counter
from functools import lru_cache
from itertools import product

@lru_cache(None)
def mat(w, d):
    n = w+1
    a = [[int(i == j) for j in range(n)] for i in range(n)]
    for _ in range(d):
        a = [[(row[j-1] if j else 0)+(row[j+1] if j<w else 0)
              for j in range(n)] for row in a]
    return a

def fold(w, d):
    n = w+1
    A, B = mat(w,d), mat(w,d+2)
    deg = [int(i>0)+int(i<w) for i in range(n)]
    m = w//2+1
    C = [[0]*m for _ in range(m)]
    for i,j in product(range(n),repeat=2):
        C[min(i,w-i)][min(j,w-j)] += deg[i]*A[i][j]*deg[j]-B[i][j]
    return C

def push(a,m):
    r = [[0]*m for _ in range(m)]
    for i,j in product(range(len(a)),repeat=2):
        r[min(i,m-1)][min(j,m-1)] += a[i][j]
    return r

def rectangle(a, i, j, step=1):
    return sum(a[x][y] for x in range(i,len(a),step) for y in range(j,len(a),step))

def check_cones(maxd=35,maxw=35):
    p=s=0
    for d in range(1,maxd+1):
        old = fold(0,d)
        for w in range(1,maxw+1):
            a = fold(w,d)
            if d%2 and not w%2:
                for i,j in product(range(len(a)),repeat=2):
                    if (i-j)%2:
                        assert rectangle(a,i,j,2)>=0, ('P',d,w,i,j)
                        p += 1
            b = push(a,len(old))
            z = [[b[i][j]-old[i][j] for j in range(len(old))] for i in range(len(old))]
            for i,j in product(range(len(z)),repeat=2):
                assert rectangle(z,i,j)>=0, ('S',d,w,i,j)
                s += 1
            old=a
    return p,s

def check_gradients(maxw=60, maxt=70):
    count=0
    for w in range(2,maxw+1):
        u,v=[1]*(w+1),[1]*(w+2)
        for _ in range(maxt+1):
            for i in range(1,w//2+1):
                assert 0<=u[i]-u[i-1]<=v[i]-v[i-1], (w,i)
                count+=1
            u=[(u[i-1] if i else 0)+(u[i+1] if i<w else 0) for i in range(w+1)]
            v=[(v[i-1] if i else 0)+(v[i+1] if i<w+1 else 0) for i in range(w+2)]
    return count

def counts(n,edges):
    adj=[[] for _ in range(n)]
    for u,v in edges:adj[u].append(v);adj[v].append(u)
    order=[0];parent={0:-1}
    for u in order:
        for v in adj[u]:
            if v not in parent:parent[v]=u;order.append(v)
    out=Counter()
    for signs in product((-1,1),repeat=n-1):
        h=[0]*n
        for v,s in zip(order[1:],signs):h[v]=h[parent[v]]+s
        if all(abs(h[u]-h[v])==1 for u,v in edges):out[max(h)-min(h)]+=1
    return out

def integrated_counterexample():
    e=[(0,10),(0,1),(0,9),(1,5),(2,6),(3,8),(4,9),(4,6),(5,7),(5,9),(5,10),(6,8),(8,10)]
    a,b=counts(11,e),counts(11,e+[(4,10)])
    assert [a[i] for i in range(1,6)]==[2,92,226,80,16]
    assert [b[i] for i in range(1,6)]==[2,92,194,80,16]
    H=lambda c:sum(v*max(5-r,0) for r,v in c.items())
    assert H(b)*sum(a.values())<H(a)*sum(b.values())
    return H(a),sum(a.values()),H(b),sum(b.values())

if __name__=='__main__':
    print('P/S exact rectangle checks', check_cones())
    print('adjacent-gradient checks',check_gradients())
    print('integrated edge counterexample H,N before/after',integrated_counterexample())
