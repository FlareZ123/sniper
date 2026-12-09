"""Direct exact invariant checks and necessary-parameter enumeration for WOWII 104."""
from itertools import combinations
from collections import deque

def independence(adj, vertices):
    return max(len(S) for k in range(len(vertices)+1)
               for S in combinations(vertices,k)
               if all(y not in adj[x] for x,y in combinations(S,2)))

def distances(adj, v):
    d={v:0}
    q=deque([v])
    while q:
        x=q.popleft()
        for y in adj[x]:
            if y not in d:
                d[y]=d[x]+1
                q.append(y)
    return d

def witness():
    adj=[set() for _ in range(12)]
    for i in range(6):
        for j in (0,1,3):
            v=6+(i+j)%6
            adj[i].add(v)
            adj[v].add(i)
    delta=max(map(len,adj))
    S={i for i in range(12) if len(adj[i])==delta}
    B={v for v in range(12) if v not in S and any(v not in adj[s] for s in S)}
    ds=[distances(adj,v) for v in range(12)]
    assert all(len(d)==12 for d in ds)
    R=min(max(d.values()) for d in ds)
    L=max(independence(adj,sorted(a)) for a in adj)
    alpha=independence(adj,list(range(12)))
    assert (len(S),delta,R,L,alpha,len(B))==(12,3,3,3,6,0)
    assert alpha>R+L+len(B)-1
    print("witness PASS: k=12, Delta=3, R=L=3, alpha=6, B empty")

def tuples():
    rows=[]
    for k in range(1,12):
        for R in range(2,k+1):
            for L in range(2,k+1):
                for t in range((k+1)//2,k-R-L+1):
                    d=L*t//(k-t)
                    if d>=2:
                        rows.append((k,R,L,t,d))
                        if (R,L)==(2,2):
                            bound=5 if d==2 else 8
                            assert k>bound
                        elif (R,L)==(2,3):
                            assert d<=3
                            assert k>=10
                            assert k>10 or (k==10 and t==5 and d==3)
                        else:
                            assert (R,L)==(3,2) and d<=2 and k>7
    assert len(rows)==10
    print("ten necessary tuples PASS:", rows)
    # Exceptional k=n=10 cubic alpha=5 implies bipartite by degree sum.
    # Its two sides have five vertices, and degree three precludes radius 2.

if __name__=="__main__":
    witness()
    tuples()
