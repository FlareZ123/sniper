"""Independent finite diagnostics for regular-port companion (stdlib only)."""
from itertools import combinations

def adjacency(n, edges):
    A=[set() for _ in range(n)]
    for u,v in edges:
        A[u].add(v); A[v].add(u)
    return A

def max_path(A, starts=None, ends=None):
    if starts is None: starts=range(len(A))
    if ends is None: ends=set(range(len(A)))
    best=0
    def dfs(u,mask,k):
        nonlocal best
        if u in ends: best=max(best,k)
        for v in A[u]:
            if not (mask>>v)&1: dfs(v,mask|(1<<v),k+1)
    for u in starts: dfs(u,1<<u,1)
    return best

def petersen():
    return ([(i,(i+1)%5) for i in range(5)]
            + [(5+i,5+(i+2)%5) for i in range(5)]
            + [(i,5+i) for i in range(5)])

def weighted_cut(n,edges,M,m,f):
    E=[(u,v,m if frozenset((u,v)) in M else f) for u,v in edges]
    return min(sum(w for u,v,w in E if ((s>>u)&1)!=((s>>v)&1))
               for s in range(1,(1<<n)-1))

def binary_terminal(h):
    k=(1<<(h+1))-1
    E=[((i-1)//2,i) for i in range(1,k)]
    A=adjacency(k,E); n=k
    for v in range(k):
        for _ in range(3-len(A[v])):
            a,b,c,d,w=range(n,n+5); n+=5
            E.extend([(a,c),(a,d),(b,c),(b,d),(c,d),(a,w),(b,w),(v,w)])
    return adjacency(n,E),E

def expand(n,edges,r):
    d=3*r
    E=[]
    for i in range(n):
        E.extend((i*d+a,i*d+b) for a,b in combinations(range(d),2))
    next_port=[0]*n
    for u,v in edges:
        for _ in range(r):
            E.append((u*d+next_port[u],v*d+next_port[v]))
            next_port[u]+=1; next_port[v]+=1
    assert next_port==[d]*n
    return adjacency(n*d,E)

def main():
    E=petersen()
    # Remove outer vertex zero; compact labels 1..9.
    A=adjacency(9,[(u-1,v-1) for u,v in E if u and v])
    ports=[0,3,4]
    transit=[]
    for u,v in combinations(ports,2):
        transit.append(max_path(A,[u],{v}))
    assert transit==[8,8,8],transit
    print('Petersen three port-to-port maxima:',transit)
    for d in range(3,101):
        r,s=divmod(d,3); m=r+(s==1); f=r+(s==2)
        assert m+2*f==d
        assert weighted_cut(4,list(combinations(range(4),2)),
                            {frozenset((0,2)),frozenset((1,3))},m,f)==d
        assert weighted_cut(10,E,{frozenset((i,i+5)) for i in range(5)},m,f)==d
    print('196 weighted minimum-cut base checks passed, degrees 3..100')
    for h in range(4):
        A,E=binary_terminal(h)
        n=len(A)
        assert all(len(a)==3 for a in A)
        assert n==6*(1<<(h+1))+4
        assert max_path(A)==2*h+11
        for r in range(1,4):
            G=expand(n,E,r); d=3*r
            assert len(G)==n*d
            assert all(len(a)==d for a in G)
            assert all(sum(v in G[u] for u,v in combinations(a,2))==(d-1)*(d-2)//2
                       for a in G)
    print('4 exact quotient longest paths and 12 regular expansion/triangle-count checks passed')
    j=7
    assert (60*8**j-4)//7<4*9**j
    print('Explicit j=7 bound:',(60*8**j-4)//7,'<',4*9**j)

if __name__=='__main__': main()
