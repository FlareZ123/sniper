from itertools import product
from pathlib import Path
from runpy import run_path
import networkx as nx
codes = run_path(str(Path(__file__).with_name("check-reduction-agent39.py")))["codes"]

# literal=(variable index, truth value making literal true); positive=1.
def construct(n, clauses, d, gap=4):
    L=2*d+1
    clauses=list(clauses)+[((i,1),(i,0)) for i in range(n)]
    G=[]
    def vertex(): G.append(set());return len(G)-1
    def edge(a,b): G[a].add(b);G[b].add(a)
    cv=[vertex() for _ in clauses]
    cycles=[]
    for i in range(n):
        ports=[];last=-gap
        for j,c in enumerate(clauses):
            for k,(v,b) in enumerate(c):
                if v!=i:continue
                residue=1-b
                pos=last+gap
                while pos%L!=residue or pos%2:pos+=1
                ports.append((pos,j,k));last=pos
        size=max(2*L,((last+gap+2*L-1)//(2*L))*(2*L))
        cyc=[vertex() for _ in range(size)];cycles.append(cyc)
        for a,b in zip(cyc,cyc[1:]+cyc[:1]):edge(a,b)
        for pos,j,k in ports:
            a=cyc[pos]
            for _ in range(d-1):b=vertex();edge(a,b);a=b
            edge(a,cv[j])
    return G,cycles,clauses

def distances(G,lim):
    out=[]
    for i in range(len(G)):
        seen={i};fr={i};dist={i:0}
        for j in range(1,lim+1):
            fr=set().union(*(G[k] for k in fr))-seen
            seen|=fr;dist.update((k,j) for k in fr)
        out.append(dist)
    return out

def mincovers(G,cycles,d,p):
    D=distances(G,max(d,p));V=set(range(len(G)))
    core=set(sum(cycles,[]));balls=[set(k for k,v in x.items() if v<=d) for x in D]
    # Each candidate must cover exactly L cycle vertices to meet budget.
    candidates=[i for i,b in enumerate(balls) if len(b&core)==2*d+1]
    small={i:balls[i]&core for i in candidates}
    cont={x:[i for i in candidates if x in small[i]] for x in core}
    def rec(U,chosen):
        if not U:
            if set().union(*(balls[i] for i in chosen))==V:yield frozenset(chosen)
            return
        x=min(U,key=lambda x:sum(small[i]<=U and all(D[i].get(j,p+1)>p for j in chosen) for i in cont[x]))
        for i in cont[x]:
            if small[i]<=U and all(D[i].get(j,p+1)>p for j in chosen):
                yield from rec(U-small[i],chosen+[i])
    return set(rec(core,[]))

def check():
    tests=[(1,[]),(2,[((0,1),(1,0))]),(3,[((0,1),(1,1),(2,1))]),(3,[((0,1),(1,1)),((1,0),(2,1)),((2,0),(0,0))]),(2,[((0,1),(1,1)),((0,0),(1,0))]),(1,[((0,1),(0,1)),((0,0),(0,0))])]
    total=0
    for n,C in tests:
        for d in (1,2,3):
            G,cyc,clauses=construct(n,C,d,4)
            gr=nx.Graph();gr.add_nodes_from(range(len(G)));gr.add_edges_from((i,j) for i,a in enumerate(G) for j in a)
            assert nx.is_bipartite(gr) and max(map(len,G))<=3 and min(map(len,G))>=2
            # These test incidence orders are not required to be planar; analytical construction uses embedding.
            L=2*d+1
            A={}
            for bits in product((0,1),repeat=n):
                choice=frozenset(v for i,cycle in enumerate(cyc) for j,v in enumerate(cycle) if j%L==1-bits[i])
                A[bits]=choice
            for p in (0,2*d-1,2*d):
                expected={A[b] for b in A if all((sum(b[i]==val for i,val in c)==1 if p==2*d else any(b[i]==val for i,val in c)) for c in clauses)}
                got=mincovers(G,cyc,d,p)
                assert got==expected,(n,d,p,len(got),len(expected))
                if p==2*d:
                    got2=codes(G,d)
                    assert got2==expected,(n,d,p,len(got2),len(expected))
                total+=1
            print(n,d,len(G),len(A), 'ok',flush=True)
    print(total,'bounded-family tests and',len(tests)*3,'unbounded perfect-code tests')
if __name__=='__main__':check()
