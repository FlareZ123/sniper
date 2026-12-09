from itertools import combinations, permutations
from random import Random
from math import comb

rng = Random(501224)

def check_order(order):
    n = len(order); m = n.bit_length()-1; D = n//2
    counts = [[0]*(n>>i) for i in range(m)]
    cross = [0]*m; diag = [0]*m; first = [0]*m; z2 = l1 = 0
    for v in order:
        z = 0
        for i in range(m):
            x = counts[i][(v>>i)^1]*(D>>i)
            cross[i] += x*z; diag[i] += x*x; first[i] += x
            z += (-1 if i%2==0 else 1)*x
            counts[i][v>>i] += 1
        z2 += z*z; l1 += abs(z)
    assert all(2*x==n*D for x in first)
    assert all(2*x<=n*D*D for x in diag)
    assert all(abs(x)<=n*D*D for x in cross)
    assert 2*z2<=5*m*n*D*D
    assert 4*l1*l1<=10*m*n*n*D*D

def threshold(adj):
    mask = (1<<len(adj))-1
    while mask:
        found = False
        for i in range(len(adj)):
            if mask>>i&1 and adj[i]&mask in (0,mask^(1<<i)):
                mask ^= 1<<i; found = True; break
        if not found: return False
    return True

def check_quotient(n, edges):
    N=3*n
    owner={e:e[0] for e in edges}
    def H(Q):
        u=tuple(x for x in Q if x<n)
        w=tuple(x for x in Q if x>=n)
        if len(u)<=1: return True
        if len(u)>=3: return False
        i=owner.get(u,-1)
        return all((x-n)//2==i for x in w)
    for a,b in combinations(range(N),2):
        V=[v for v in range(N) if v not in (a,b)]
        adj=[0]*len(V)
        for i,j in combinations(range(len(V)),2):
            if H(sorted((a,b,V[i],V[j]))):
                adj[i]|=1<<j; adj[j]|=1<<i
        assert threshold(adj)
    for e in combinations(range(n),2):
        assert sum(H((*e,*f)) for f in combinations(range(n,N),2))==(e in edges)
    for colour in (False,True):
        E=[Q for Q in combinations(range(N),4) if H(Q)==colour]
        if not E: continue
        # Connected under shared triples, using a union-find of edge indices.
        parent=list(range(len(E))); seen={}
        def root(i):
            while parent[i]!=i:
                parent[i]=parent[parent[i]]; i=parent[i]
            return i
        for i,Q in enumerate(E):
            for T in combinations(Q,3):
                j=seen.setdefault(T,i); parent[root(i)]=root(j)
        assert len({root(i) for i in range(len(E))})==1
        if colour:
            assert {p for Q in E for p in combinations(Q,2) if p[1]<n}==edges

if __name__=='__main__':
    count=0
    for m in (1,2,3):
        for p in permutations(range(1<<m)):
            check_order(p); count+=1
    print('exhaustive creation orders:',count,flush=True)
    for m in range(4,9):
        for _ in range(100):
            p=list(range(1<<m)); rng.shuffle(p); check_order(p)
    print('seeded larger creation orders: 500',flush=True)
    count=0
    for n in (2,3,4):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            check_quotient(n,{e for i,e in enumerate(E) if mask>>i&1}); count+=1
    for n in (5,6,7,8):
        E=list(combinations(range(n),2))
        for _ in range(20):
            check_quotient(n,{e for e in E if rng.randrange(2)}); count+=1
    print('exact quotient and tight-component instances:',count,flush=True)
    print('PASS',flush=True)
