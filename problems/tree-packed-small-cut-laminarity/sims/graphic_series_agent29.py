"""Exact finite base-support census for graphic_cut_matroids_agent29.md.
Python 3 standard library only; no LP, graph package, or floating point.
The argument in the manuscript covers arbitrary series multiplicities.
"""
from itertools import combinations, product
from collections import Counter
from heapq import heapify, heappop, heappush

def rank(vs):
    p={}
    for x in vs:
        while x:
            i=x.bit_length()-1
            if i in p:x^=p[i]
            else:p[i]=x;break
    return len(p)

def conn_vertices(V,E):
    V=set(V)
    if not V:return False
    R={next(iter(V))}
    while True:
        T=R|{v for a,b in E for u,v in ((a,b),(b,a)) if u in R and v in V}
        if T==R:return R==V
        R=T

def graph_info(n,E):
    E=tuple(sorted(E));m=len(E);F=(1<<m)-1
    cs=[]
    for a in range(1,1<<(n-1)):
        S={i for i in range(n) if a>>i&1}
        if conn_vertices(S,E) and conn_vertices(set(range(n))-S,E):
            cs.append(sum(1<<j for j,(u,v) in enumerate(E) if (u in S)!=(v in S)))
    vs=[]
    for l in range(3,n+1):
        for s in combinations(range(n),l):
            ed=[(u,v) for u,v in E if u in s and v in s]
            if not all(sum(v in e for e in ed)==2 for v in s) or not conn_vertices(s,ed):continue
            v=sum(1<<E.index(e) for e in ed)
            # Directly check nonseparation via all surviving bond circuits.
            cs2=[c for c in cs if not c&v];seen=(F^v)&-(F^v)
            while True:
                nex=seen
                for c in cs2:
                    if c&seen:nex|=c
                if nex==seen:break
                seen=nex
            if seen!=(F^v):continue
            vs.append(v)
    B=[]
    for v in vs:
        if rank(B+[v])>len(B):B.append(v)
    assert len(B)==m-n+1
    return E,cs,vs,B

def rooted_tree(prufer,n):
    d=[1]*n
    for v in prufer:d[v]+=1
    H=[v for v in range(n) if d[v]==1];heapify(H)
    A=[[] for _ in range(n)]
    for v in prufer:
        u=heappop(H);A[u].append(v);A[v].append(u);d[v]-=1
        if d[v]==1:heappush(H,v)
    u=heappop(H);v=heappop(H);A[u].append(v);A[v].append(u)
    return A

def canonical(A):return min(tuple(sorted(x^a for x in A)) for a in A)

def supports(cs,vs,B):
    n=len(B)+1;X=set(vs)-set(B);S=set();count=0
    for p in product(range(n),repeat=n-2):
        T=rooted_tree(p,n);A=[0]*n;stack=[(0,-1)]
        while stack:
            u,pa=stack.pop()
            for v in T[u]:
                if v==pa:continue
                A[v]=A[u]^B[v-1];stack.append((v,u))
        if not X<={a^b for a,b in combinations(A,2)}:continue
        if any(len({a&c for a in A})!=c.bit_count() for c in cs):continue
        count+=1;S.add(canonical(A))
    return S,count

def path_template(A,E,vs,j):
    """Assert the complete three-path geometry of the base nonsep pairs."""
    heavy={k for k,(u,v) in enumerate(E) if v<3}
    hmask=sum(1<<k for k in heavy)
    center=0
    for b in range(3,6):
        mask=sum(1<<k for k,(u,v) in enumerate(E) if v==b)
        P=Counter(a&mask for a in A)
        assert len(P)==3 and sorted(P.values())==[1,1,len(A)-2]
        center|=P.most_common(1)[0][0]
    L=[(a^center)&~hmask for a in A]
    zero=[i for i,v in enumerate(L) if not v]
    assert len(zero)==j-1
    petals={b:[] for b in range(3,6)}
    pairs={}
    for i,v in enumerate(L):
        if not v:continue
        es=[E[k] for k in range(len(E)) if v>>k&1]
        assert len(es)==2 and es[0][1]==es[1][1]
        b=es[0][1];petals[b].append(i)
        pairs[i]=tuple(sorted((es[0][0],es[1][0])))
    assert all(len(p)==2 and pairs[p[0]]!=pairs[p[1]] for p in petals.values())
    K={tuple(sorted((i,k))): (A[i]^A[k])&hmask
       for i,k in combinations(range(len(A)),2) if A[i]^A[k] in vs}
    def edge(i,k):return tuple(sorted((i,k)))
    def path_edges(P):return [edge(i,k) for i,k in zip(P,P[1:])]
    paths=[]; expected=set()
    if j==1:
        f=next(iter(heavy));u,v=E[f];w=3-u-v
        # Both endpoints of each path have a light edge to the third A vertex.
        for b,p in petals.items():
            i,k=sorted(p,key=lambda i:pairs[i]);assert set(pairs[i])=={u,w} or set(pairs[i])=={v,w}
            assert {pairs[i],pairs[k]}=={tuple(sorted((u,w))),tuple(sorted((v,w)))}
            paths.append((i,k))
        for t in (0,1):
            for i,k in combinations([p[t] for p in paths],2):
                assert K[edge(i,k)]==0;expected.add(edge(i,k))
    elif j==2:
        z=zero[0];missing=next(e for e in combinations(range(3),2) if e not in E)
        for b,p in petals.items():
            i,k=p
            if pairs[i]==missing:i,k=k,i
            assert pairs[k]==missing and pairs[i] in E
            paths.append((z,i,k))
        for i,k in combinations([p[-1] for p in paths],2):
            assert K[edge(i,k)]==0;expected.add(edge(i,k))
    else:
        z0,z1=zero;assert (A[z0]^A[z1])==hmask
        for b,p in petals.items():
            i,k=p
            if edge(z0,i) not in K:i,k=k,i
            paths.append((z0,i,k,z1))
    for P in paths:
        es=path_edges(P);assert {K[e] for e in es}=={1<<f for f in heavy}
        expected.update(es)
        # For a heavy coordinate f=uv the only zero-light cell at its
        # opposite A vertex w along a path is at a zero endpoint and
        # its adjacent petal if and only if that path edge is labeled f.
        for f in heavy:
            u,v=E[f];w=3-u-v
            for i in P:
                if i in zero:continue
                if w not in pairs[i]:
                    assert j>=2 and any(edge(i,z) in es and K[edge(i,z)]==1<<f for z in zero)
                else:
                    assert w in pairs[i]
    assert set(K)==expected
    # A pure-light terminal cluster has a common base heavy pattern;
    # opposite endpoint patterns differ in each heavy class.
    if j<=2:
        assert len({A[p[-1]]&hmask for p in paths})==1
        start=paths[0][0];end=paths[0][-1]
        assert ((A[start]^A[end])&hmask)==hmask


def main():
    K33=[(u,v) for u in range(3) for v in range(3,6)]
    expected=[(0,0),(6,1),(56,8),(864,108),(0,0)]
    for i,(label,n,E) in enumerate([(f'K33+{j}',6,K33+list(combinations(range(3),2))[:j]) for j in range(4)]+[('K5',5,list(combinations(range(5),2))) ]):
        E,cs,vs,B=graph_info(n,E);S,count=supports(cs,vs,B)
        assert (count,len(S))==expected[i]
        if 1<=i<=3:
            for A in S:path_template(A,E,vs,i)
        print(label,'rank',len(B),'nonsep cycles',len(vs),'bonds',len(cs),'rooted',count,'supports',len(S),flush=True)
    rows=[(1<<i)|sum(1<<(5+(i+d)%5) for d in (-1,0,1)) for i in range(5)]
    weights=set()
    for a in range(1,32):
        x=0
        for i in range(5):
            if a>>i&1:x^=rows[i]
        weights.add(x.bit_count())
    assert weights=={4,6,10}
    print('R10 nonzero row weights:',sorted(weights))
    print('PASS: all base supports have certified three-path geometry or are impossible')

if __name__=='__main__':main()
