"""Exact certificate tests for the quantified-dicoloring and completion counting reductions.
The proofs are analytic; exhaustive finite gadget tests and small-instance diagnostics.
No external dependencies. All arithmetic in the count reduction is integer.
"""
from itertools import product, combinations
from collections import defaultdict
import random

G6=[(0,3),(0,4),(1,5),(2,0),(2,1),(2,3),(3,1),(3,4),(4,1),(4,2),(5,0),(5,2),(5,4)]
G10=[(0,6),(0,7),(0,8),(0,9),(1,3),(1,5),(1,7),(2,0),(2,5),(2,8),(3,0),(3,6),(3,7),(4,2),(4,5),(4,6),(4,9),(5,0),(5,3),(6,1),(6,2),(6,8),(7,2),(7,4),(7,6),(8,1),(8,3),(8,4),(8,5),(8,9),(9,1),(9,2),(9,3)]
CERT10=[(0,6,2),(0,8,3),(2,8,9),(0,9,3),(0,8,5),(2,5,3,7),(3,6,8),(1,7,6),(0,7,2),(2,5,3,6),(2,8,3,7),(2,8,4),(3,7,4,5)]
G12=G10+[(3,10),(10,1),(6,11),(11,7)]
C0=(0,1,4,2,3,5)  # all vertices color 0 iff x=0
C1=(0,1,6,3,2,7)  # all vertices color 0 iff x=1


def arcs(C):return [(C[i],C[(i+1)%len(C)]) for i in range(len(C))]
def edges(D):return sorted({tuple(sorted(e)) for e in D})
def acyclic(n,D,c):
    out=[[] for _ in range(n)];ind=[0]*n
    for u,v in D:
        if c[u]==c[v]:out[u].append(v);ind[v]+=1
    S=[i for i in range(n) if ind[i]==0];k=0
    while S:
        u=S.pop();k+=1
        for v in out[u]:
            ind[v]-=1
            if ind[v]==0:S.append(v)
    return k==n

def forest(n,E,c):
    p=list(range(n))
    def root(i):
        while i!=p[i]:i=p[i]
        return i
    for u,v in E:
        if c[u]!=c[v]:continue
        a,b=root(u),root(v)
        if a==b:return False
        p[a]=b
    return True

def orientations(E):
    for bits in product((0,1),repeat=len(E)):
        yield [(v,u) if b else (u,v) for (u,v),b in zip(E,bits)]

def gadget_tests():
    col6=(0,0,0,1,1,1)
    assert forest(6,edges(G6),col6) and col6[1]!=col6[5]
    sols6=[c for c in product((0,1),repeat=6) if acyclic(6,G6,c)]
    assert sols6 and all(c[1]!=c[5] for c in sols6)
    for D in orientations(edges(G6)):assert acyclic(6,D,col6)
    col12=(0,)*5+(1,)*5+(1,0)
    assert forest(12,edges(G12),col12) and col12[10]!=col12[11]
    assert max(sum(i in e for e in edges(G12)) for i in range(12))==8
    assert all(sum(i in e for e in edges(G12))==2 for i in (10,11))
    assert all(set(arcs(C))<=set(G10) for C in CERT10)
    sols10=[]
    for c in product((0,1),repeat=10):
        if all(len({c[i] for i in C})==2 for C in CERT10):
            assert c[1]==c[3]!=c[6]==c[7]
        if acyclic(10,G10,c):sols10.append(c)
    assert sorted(sum(x<<i for i,x in enumerate(c)) for c in sols10 if c[0])==[31,63,449,721,961]
    sols12=[c for c in product((0,1),repeat=12) if acyclic(12,G12,c)]
    assert sols12 and all(c[10]!=c[11] for c in sols12)
    E=edges(arcs(C0)+arcs(C1));counts=defaultdict(int)
    for D in orientations(E):
        allowed=tuple(x for x in (0,1) if acyclic(8,D,(0,)*4+(x,x,1-x,1-x)))
        assert allowed
        counts[allowed]+=1
    assert set(counts)=={(0,),(1,),(0,1)}
    print('gadget tests: 8192 orientations of G6; 64+1024+4096 colorings; 1024 universal gadget orientations',dict(counts))


def build(u,e,clauses,bounded):
    # Vertex labels in groups: same var with sign 0 is its color, sign 1 its complement.
    # Variable -1 is the false reference, always assigned color 0.
    groups=defaultdict(list);N=0;single=[];links=[];var_gadgets=[];clause_gadgets=[]
    def new(var=None,sign=0):
        nonlocal N
        i=N;N+=1
        if var is not None:groups[var].append((i,sign))
        return i
    for i in range(u):
        v=[new(-1) for _ in range(4)]+[new(i) for _ in range(2)]+[new(i,1) for _ in range(2)]
        A=tuple(v[j] for j in C0);B=tuple(v[j] for j in C1)
        E=edges(arcs(A)+arcs(B));single.extend(E);var_gadgets.append((A,B,E))
    for clause in clauses:
        C=(new(-1),)+tuple(new(i,s) for i,s in clause)
        assert len(C)>=3
        single.extend(edges(arcs(C)));clause_gadgets.append(C)
    for group in groups.values():
        for (i,s),(j,t) in zip(group,group[1:]):
            # length 2 or 3 parity path; fresh intermediates avoid pair collisions
            mid=[new() for _ in range(1+(s!=t))]
            links.extend(zip([i]+mid,mid+[j]))
    originals=N;gadget_specs=[]
    # replace each digon constraint by private oriented-graph gadget
    G,term,colors=(G12,(10,11),(0,)*5+(1,)*5+(1,0)) if bounded else (G6,(1,5),(0,0,0,1,1,1))
    for i,j in links:
        m={term[0]:i,term[1]:j}
        for k in range(len(colors)):
            if k not in m:m[k]=new()
        D=[(m[a],m[b]) for a,b in G]
        gadget_specs.append((i,j,m,D,term,colors))
    allE=single+[x for _,_,_,D,_,_ in gadget_specs for x in edges(D)]
    assert len(set(allE))==len(allE)
    deg=[0]*N
    for a,b in allE:deg[a]+=1;deg[b]+=1
    assert max(deg,default=0)<=(8 if bounded else 11)
    return N,groups,links,var_gadgets,clause_gadgets,gadget_specs,allE


def extend_colors(B,assign):
    N,groups,links,vg,cg,gs,allE=B
    c=[None]*N
    for v,group in groups.items():
        for i,s in group:c[i]=(0 if v==-1 else assign[v])^s
    # every parity link path has fixed endpoints and alternating colors
    adj=defaultdict(list)
    for i,j in links:adj[i].append(j);adj[j].append(i)
    Q=[i for i in adj if c[i] is not None]
    while Q:
        i=Q.pop()
        for j in adj[i]:
            if c[j] is None:c[j]=1-c[i];Q.append(j)
            else:assert c[i]!=c[j]
    for i,j,m,D,term,colors in gs:
        flip=c[i]^colors[term[0]]
        for k,a in m.items():
            col=colors[k]^flip
            if c[a] is not None:assert col==c[a]
            c[a]=col
    assert all(x is not None for x in c)
    return c


def formula_tests():
    rng=random.Random(20261204);sampled=forced=0
    for trial in range(140):
        u=rng.randrange(1,4);e=rng.randrange(1,4);n=u+e
        clauses=[tuple((rng.randrange(n),rng.randrange(2)) for j in range(3)) for k in range(rng.randrange(1,9))]
        B=build(u,e,clauses,trial%2==0)
        N,groups,links,vg,cg,gs,allE=B
        def sat(x):return all(any(x[i]^s for i,s in C) for C in clauses)
        xs=list(product((0,1),repeat=u));ys=list(product((0,1),repeat=e))
        truth=all(any(sat(x+y) for y in ys) for x in xs)
        # Every orientation has at least one permitted universal assignment; a true formula extends.
        for t in range(5):
            D=[(b,a) if rng.getrandbits(1) else (a,b) for a,b in allE]
            SD=set(D);eligible=[]
            for i,(A,C,E) in enumerate(vg):
                def cyc(Q):return all(e in SD for e in arcs(Q)) or all((b,a) in SD for a,b in arcs(Q))
                good=[x for x in (0,1) if not cyc(A if x==0 else C)]
                assert good;eligible.append(good)
            x=tuple(rng.choice(g) for g in eligible)
            if truth:
                y=next(y for y in ys if sat(x+y))
                assert acyclic(N,D,extend_colors(B,x+y));sampled+=1
        # All clause cycles active; force each requested universal assignment by incompatible cycles.
        for x in xs:
            D=[]
            for bit,(A,C,E) in zip(x,vg):
                chosen=set(arcs(C if bit==0 else A));D.extend(chosen)
                D.extend((a,b) for a,b in E if (a,b) not in chosen and (b,a) not in chosen)
            for C in cg:D.extend(arcs(C))
            for _,_,_,A,_,_ in gs:D.extend(A)
            assert edges(D)==sorted(allE)
            for xx in xs:
                for y in ys:
                    assert acyclic(N,D,extend_colors(B,xx+y))==(xx==x and sat(xx+y))
                    forced+=1
    print('quantified formula diagnostics: 140 formulas,',sampled,'arbitrary true-formula orientation extensions;',forced,'forced-assignment exact checks')


def coloring_count_tests():
    graphs=completed=0
    for n in range(1,5):
        poss=list(combinations(range(n),2))
        for m in range(1<<len(poss)):
            E=[e for i,e in enumerate(poss) if m>>i&1]
            count=sum(all(c[i]!=c[j] for i,j in E) for c in product(range(3),repeat=n))
            H=E[:]
            for i in range(n):H.extend([(i,n+2*i),(i,n+2*i+1),(n+2*i,n+2*i+1)])
            C=set()
            for base in product(range(3),repeat=n):
                if any(base[i]==base[j] for i,j in E):continue
                choices=[[(a,b),(b,a)] for a,b in ([x for x in range(3) if x!=c] for c in base)]
                for aux in product(*choices):
                    v=base+tuple(x for pair in aux for x in pair)
                    M=[]
                    for i,j in H:
                        for a,b in [(i,j),(j,i)]:
                            # double the completed entries; denominators are 1 or 2
                            col=tuple(2+2*(x-v[a])//(v[b]-v[a]) for x in v)
                            assert min(col)>=0 and col[a]==2 and col[b]==4
                            M.extend(col)
                    C.add(tuple(M));completed+=1
            assert len(C)==count*2**(n-1)
            graphs+=1
    print('counting diagnostics:',graphs,'graphs,',completed,'coloring-to-completion evaluations, exact quotient by reflection')

if __name__=='__main__':
    gadget_tests();formula_tests();coloring_count_tests();print('PASS')
