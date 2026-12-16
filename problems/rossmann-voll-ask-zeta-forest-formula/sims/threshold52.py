"""Independent exact diagnostics for Q10.5; Python 3 + networkx."""
from itertools import combinations, product
from math import comb
from random import Random
import networkx as nx


def rank1(n, E, U):
    p = list(range(n)); nb = U; c = U.bit_count()
    def root(i):
        while p[i] != i: i = p[i]
        return i
    for i, j in E:
        a, b = (U >> i) & 1, (U >> j) & 1
        if a: nb |= 1 << j
        if b: nb |= 1 << i
        if a and b:
            x, y = root(i), root(j)
            if x != y: p[x] = y; c -= 1
    return nb.bit_count() - c


def mst_rank(n, E, b):
    p = list(range(n+1)); M = 0
    def root(i):
        while p[i] != i: i = p[i]
        return i
    A = [(b[i]+b[j], i,j) for i,j in E] + [(b[i],n,i) for i in range(n)]
    for w,i,j in sorted(A, reverse=True):
        x,y = root(i),root(j)
        if x != y: p[x] = y; M += w
    return M - sum(b)


def small_support_rank(n,E,b):
    U = {i for i in range(n) if b[i]}
    assert len(U) <= 3
    ext = [0]*n
    F = []
    for i,j in E:
        if i in U and j in U: F.append((i,j))
        elif i in U: ext[j] = max(ext[j], b[i])
        elif j in U: ext[i] = max(ext[i], b[j])
    if len(F) == 0: r = 0
    elif len(F) == 1: r = max(b[i] for i in F[0])
    elif len(F) == 2:
        c, = set(F[0]) & set(F[1]); r = b[c] + max(b)
    else: r = 2*max(b)
    return sum(ext) + r


def delta_formula(n,E,U,W):
    # K on W keeps only edges touching U; count components containing U.
    G=nx.Graph(); G.add_nodes_from(i for i in range(n) if W >> i & 1)
    G.add_edges_from((i,j) for i,j in E if W>>i&1 and W>>j&1)
    K=G.copy(); K.remove_edges_from((i,j) for i,j in G.edges if not (U>>i&1 or U>>j&1))
    ct=lambda H:sum(any(U>>i&1 for i in C) for C in nx.connected_components(H))
    return ct(K)-ct(G)


def bnm(z,j):
    r=1
    for i in range(j): r=r*(z-i)//(i+1)
    return r


def conv(a,b,d=4):
    return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(d+1)]


def taylor(n,E,k):
    c=[0]*5
    for s in range(min(n,4)+1):
        for U in combinations(range(n),s):
            if s==4: c[4]+=k**4; continue
            for v in product(range(1,k+1),repeat=s):
                b=[0]*n
                for i,x in zip(U,v): b[i]=x
                z=sum(v)-s-small_support_rank(n,E,b)
                for j in range(s,5): c[j]+=bnm(z,j-s)
    return c


def defects(n,E):
    # leading coefficient by pair enumeration, independently by motifs
    r=[rank1(n,E,1<<i) for i in range(n)]
    a=0
    for i,j in combinations(range(n),2):
        R=rank1(n,E,(1<<i)|(1<<j))
        a+=2*(R-r[i])*(R-r[j])
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(E)
    c=[0,0,0]
    for U in combinations(range(n),4):
        ds=sorted(d for _,d in G.subgraph(U).degree())
        if ds==[1,1,2,2]:c[0]+=1
        elif ds==[2,2,2,2]:c[1]+=1
        elif ds==[1,1,1,1]:c[2]+=1
    return a,4*c[0]+8*c[1]+8*c[2]


def check():
    atlas=nx.graph_atlas_g(); tests=0; shapes=0
    for G in atlas:
        n=len(G); E=list(G.edges)
        F=taylor(n,E,1); H=taylor(n,E,2)
        # t'=X^2-1=2t+t^2.
        E2=[0]*5
        for i in range(5):
            for j in range(i,min(2*i,4)+1):
                E2[j]+=F[i]*comb(i,j-i)*2**(2*i-j)
        D=[a+b-2*c for a,b,c in zip(conv(F,F),E2,H)]
        # taylor function uses rank formula only for <=3; s=4 term independent of rank.
        lhs,rhs=defects(n,E)
        assert lhs==rhs and D==[0,0,0,0,rhs], (n,E,D,lhs,rhs)
        tests+=1;shapes+=rhs>0
    print('atlas exact fourth-order defects',tests,'nonthreshold',shapes,flush=True)
    rng=Random(520105); low=0; nested=0; polynomial=0
    for t in range(600):
        n=rng.randrange(1,11); E=[(i,j) for i,j in combinations(range(n),2) if rng.random()<rng.random()]
        U=rng.sample(range(n),rng.randrange(min(3,n)+1)); b=[0]*n
        for i in U:b[i]=rng.randrange(1,15)
        assert mst_rank(n,E,b)==small_support_rank(n,E,b);low+=1
        U=rng.randrange(1<<n);V=rng.randrange(1<<n);W=U|V
        b=[(U>>i&1)+(W>>i&1) for i in range(n)]
        delta=delta_formula(n,E,U,W)
        assert delta>=0 and (not delta or W.bit_count()>=4)
        assert mst_rank(n,E,b)==rank1(n,E,U)+rank1(n,E,W)-delta
        nested+=1
    for t in range(24):
        n=rng.randrange(1,8); E=[(i,j) for i,j in combinations(range(n),2) if rng.randrange(2)]
        V=[taylor(n,E,k) for k in range(10)]
        for j in range(5):
            v=[x[j] for x in V]
            for _ in range(j+1):v=[b-a for a,b in zip(v,v[1:])]
            assert all(x==0 for x in v),(E,j,V)
            polynomial+=1
    print('rank profile checks',low,'nested corrections',nested,'polynomial difference checks',polynomial)

if __name__=='__main__':check()
