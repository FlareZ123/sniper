"""Exact O(n p) binary feasibility on cacti, with independent small brute force tests."""
from itertools import product
from math import gcd
import random
import networkx as nx

def attainable(r,L,U,step,p):
    # L <= U, progression L,L+step,...,U; p arbitrary prime including 2.
    if step==1:return L+(r-L)%p<=U
    if p==2:return (r-L)%2==0
    # 2 invertible modulo p.
    return L+2*((r-L)*((p+1)//2)%p)<=U

def merge(A,B):
    # A and B store min, max, and whether a nonsingleton consecutive set was used.
    # B is a subset of {0,1} or {0,1,2}.
    if A is None or not B:return None
    lo,hi,d=A
    return lo+min(B),hi+max(B),d or any(x+1 in B for x in B)

def summary(xs):return tuple(sorted(set(xs))[:2])
def possible(A,t,equal):return bool(A) and (not equal or len(A)>=2 or A[0]!=t)

def binary(G,p):
    # Root each connected component via its cactus block-incidence tree.
    D=dict(G.degree()); deg={v:d%p for v,d in D.items()}
    blocks=[tuple(s) for s in nx.biconnected_components(G)]
    which={v:[] for v in G}
    cycles={}
    for i,b in enumerate(blocks):
        for v in b:which[v].append(i)
        if len(b)>2:
            # Recover cyclic order; networkx cycle_basis only for diagnostic convenience.
            cyc=nx.cycle_basis(G.subgraph(b));assert len(cyc)==1 and len(cyc[0])==len(b);cycles[i]=cyc[0]
    F={}; order=[]; parents={};children={v:[] for v in G};roots=[]
    for r in G:
        if r in parents:continue
        roots.append(r);parents[r]=None;todo=[r]
        while todo:
            v=todo.pop();order.append(v)
            for i in which[v]:
                if i==parents[v]:continue
                if i in cycles:
                    cyc=cycles[i];j=cyc.index(v);others=cyc[j+1:]+cyc[:j]
                else:others=[u for u in blocks[i] if u!=v]
                children[v].append(others)
                for u in others:assert u not in parents;parents[u]=i;todo.append(u)
    def feas(v,t,ext):
        A=F[v][t]
        return A is not None and attainable((t-ext)%p,A[0],A[1],1 if A[2] else 2,p)
    def base(v):return [tuple(t for t in range(p) if feas(v,t,e))[:3] for e in range(3)]
    for v in reversed(order):
        rows=[(0,0,False) for _ in range(p)]
        for path in children[v]:
            Ts=[base(u) for u in path]
            if len(path)==1:
                u=path[0];T=Ts[0]
                for w in range(p):
                    B={x for x in (0,1) if possible(T[x],w,deg[v]==deg[u])}
                    rows[w]=merge(rows[w],B)
            else:
                # For each root residue and first edge bit, retain up to 2 distinct
                # reachable preceding residues per last edge bit. Candidate tables
                # keep 3, since a single forbidden residue may be removed.
                for w in range(p):
                    B=set()
                    for a in (0,1):
                        R=[(),()];R[a]=(w,);prev=v
                        for u,T in zip(path,Ts):
                            R=[summary(t for x in (0,1) for t in T[x+y] if possible(R[x],t,deg[prev]==deg[u])) for y in (0,1)]
                            prev=u
                        for b in (0,1):
                            if possible(R[b],w,deg[prev]==deg[v]):B.add(a+b)
                    rows[w]=merge(rows[w],B)
        F[v]=rows
    return all(any(feas(r,w,0) for w in range(p)) for r in roots)

def brute(G,p):
    edges=list(G.edges());D=dict(G.degree());required=[(v,w) for v,w in edges if (D[v]-D[w])%p==0]
    for colors in product((0,1),repeat=len(edges)):
        x={v:0 for v in G}
        for (v,w),c in zip(edges,colors):x[v]+=c;x[w]+=c
        if all((x[v]-x[w])%p for v,w in required):return True
    return False

def bouquet_counts(n0,n1,n2,n3,b):
    G=nx.Graph();G.add_node(0)
    for k,t in ((4,n0),(5,n1),(6,n2),(3,n3)):
        for _ in range(t):
            cyc=[0]+list(range(len(G),len(G)+k-1));G.add_edges_from(zip(cyc,cyc[1:]+cyc[:1]))
    for _ in range(b):G.add_edge(0,len(G))
    return G

def bouquet_binary(n0,n1,n2,n3,b,p):
    # Exact center-count sumset test, independent of graph DP.
    t=n0+n1+n2+n3;D=2*t+b
    for w in range(p):
        if D%p==1%p:
            leaves={x for x in (0,1) if x%p!=w}
        else:leaves={0,1}
        if b and not leaves:continue
        R={0}
        for k,n in enumerate((n0,n1,n2,n3)):
            vals=set()
            for a,h in product((0,1),repeat=2):
                z=[a,h,1-a,1-h];s=a+z[(k-1)%4];r1=a+h;r2=z[(k-2)%4]+z[(k-1)%4]
                if D%p!=2%p or (w!=r1%p and w!=r2%p):vals.add(s)
            for _ in range(n):R={(x+y)%p for x in R for y in vals}
        for _ in range(b):R={(x+y)%p for x in R for y in leaves}
        if w in R:return True
    return False

def bouquet_K(n0,n1,n2,n3,b):
    A=n0+n2;B=n1;C=n3;t=A+B+C
    assert t
    if b%2==0:
        return 3 if B+C or (b==0 and t%2 and n2%2) else 2
    if A==0 and C%2==0:return 3
    if b==1 and A==0 and B==0 and C>1:return 3
    if b==1 and A==0 and B%3==2 and C%3==0:return 3
    return 2

def primes(D):return [p for p in range(2,D+1) if all(p%d for d in range(2,int(p**.5)+1))]

def random_cactus(rng):
    G=nx.Graph();G.add_node(0)
    while G.number_of_edges()<rng.randint(2,11):
        v=rng.choice(list(G));k=rng.choice((1,1,3,4,5))
        if k==1:G.add_edge(v,len(G))
        else:
            cyc=[v]+list(range(len(G),len(G)+k-1));G.add_edges_from(zip(cyc,cyc[1:]+cyc[:1]))
    return G

if __name__=='__main__':
    # Exact progression arithmetic for small intervals.
    for p in (2,3,5,7,11):
        for L in range(15):
            for step in (1,2):
                for n in range(10):
                    U=L+step*n
                    for r in range(p):assert attainable(r,L,U,step,p)==any(x%p==r for x in range(L,U+1,step))
    rng=random.Random(5415);n=0
    for _ in range(300):
        G=random_cactus(rng)
        for p in (2,3,5,7):
            assert binary(G,p)==brute(G,p),(G.edges,p);n+=1
    m=0;q=0
    for n0,n1,n2,n3,b in product(range(5),range(5),range(5),range(5),range(6)):
        t=n0+n1+n2+n3
        if not t:continue
        ps=primes(2*t+b)
        got=2 if all(bouquet_binary(n0,n1,n2,n3,b,p) for p in ps) else 3
        assert got==bouquet_K(n0,n1,n2,n3,b),(n0,n1,n2,n3,b,got);m+=1
        if rng.randrange(20)==0:
            G=bouquet_counts(n0,n1,n2,n3,b)
            for p in ps:
                assert binary(G,p)==bouquet_binary(n0,n1,n2,n3,b,p);q+=1
    print(f'PASS binary_vs_brute={n} bouquet_formula={m} bouquet_dp={q}')
