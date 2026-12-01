"""Exhaustive labeled-partition regression for weak intersection triangle normality."""
from itertools import combinations,product
def max_sets(adj):
    n=len(adj); V=(1<<n)-1; out=[]
    def bk(R,P,X):
        if not(P|X): out.append(R); return
        U=P|X; pivot=(U&-U).bit_length()-1
        cand=P&~adj[pivot]
        while cand:
            b=cand&-cand; v=b.bit_length()-1; cand-=b
            bk(R|b,P&adj[v],X&adj[v]); P-=b; X|=b
    bk(0,V,0); return out
def good(adj,S):
    outside=((1<<len(adj))-1)^S
    for v in range(len(adj)):
        if outside>>v&1:
            Q=adj[v]&outside&~((1<<(v+1))-1)
            while Q:
                b=Q&-Q; Q-=b; u=b.bit_length()-1
                if not(S&adj[u]&adj[v]): return False
    return True
def pairs(adj):
    return [(1<<u)|(1<<v) for u,v in combinations(range(len(adj)),2) if adj[u]>>v&1]
def covers(F,P): return all(any(Q&p==p for Q in F) for p in P)
def check(a,b):
    n=len(a); V=(1<<n)-1; B=(1<<b)-1; S=V^B
    c=[V^x^(1<<i) for i,x in enumerate(a)]
    gc=[K for K in max_sets(a) if good(c,K)]
    gs=[I for I in max_sets(c) if good(a,I)]
    if not(covers(gc,pairs(a)) and covers(gs,pairs(c))): return None
    Z=sum(1<<v for v in range(b) if not a[v]&S)
    K=[Q for Q in gc if Q&(S|Z)]
    I=[J for J in gs if all(J&Q for Q in K)]
    assert all(any(Q>>v&1 for Q in K) for v in range(n))
    assert all(any(J>>v&1 for J in I) for v in range(n))
    return bool(Z)
def exhaustive(b,s):
    n=b+s; e=list(combinations(range(b),2)); xs=list(product(range(b),range(b,n)))
    count=[0,0,0,0]
    for h in range(1<<len(e)):
        H=[0]*b
        for i,(u,v) in enumerate(e):
            if h>>i&1:H[u]|=1<<v;H[v]|=1<<u
        if any(H[u]&H[v] for u,v in e if H[u]>>v&1):continue
        base=[((1<<b)-1)^H[u]^(1<<u) for u in range(b)]+[0]*s
        for x in range(1<<len(xs)):
            a=base[:]
            for i,(u,v) in enumerate(xs):
                if x>>i&1:a[u]|=1<<v;a[v]|=1<<u
            z=check(a,b);count[0]+=1
            if z is None:count[1]+=1
            else:count[2+int(z)]+=1
    return count
if __name__=="__main__":
    expected={(2,3):[128,42,56,30],(3,3):[3584,2334,565,685],
              (4,2):[10496,7956,501,2039],(4,3):[167936,145386,7115,15435],
              (5,2):[397312,364248,4128,28936]}
    for (b,s),e in expected.items():
        r=exhaustive(b,s); print(b,s,r,flush=True); assert r==e
    print("PASS")
