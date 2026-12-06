"""Exact finite diagnostics for the cyclotomic chain-cut bound; not a proof premise."""
from itertools import product
from math import gcd, lcm
from random import Random
import networkx as nx


def divisors(n):
    return [d for d in range(1, n+1) if n%d == 0]


def cut_masses(n, edges, w):
    tree = nx.Graph(); tree.add_nodes_from(range(n)); tree.add_edges_from(edges)
    masses=[]
    for u,v in edges:
        tree.remove_edge(u,v)
        masses.append(sum(w[i] for i in nx.node_connected_component(tree,u)))
        tree.add_edge(u,v)
    return masses


def face_blocks(n, edges):
    """All connected equality partitions on a nonzero down-set."""
    for mask in range(1,1<<n):
        if any((mask>>v&1) and not (mask>>u&1) for u,v in edges):
            continue
        active=[(u,v) for u,v in edges if (mask>>u&1) and (mask>>v&1)]
        for eq in range(1<<len(active)):
            parent=list(range(n))
            def root(u):
                while parent[u]!=u: u=parent[u]
                return u
            for i,(u,v) in enumerate(active):
                if eq>>i&1: parent[root(v)]=root(u)
            blocks={}
            for i in range(n):
                if mask>>i&1: blocks.setdefault(root(i),[]).append(i)
            yield list(blocks.values())


def check(n,edges,w,J,ranks,rs=None):
    M=sum(w); out=[0]*n
    for u,v in edges: out[u]+=1
    cuts=cut_masses(n,edges,w)
    ds=[(r,R) for r in ranks for R in (divisors(M*(r+1)) if rs is None else rs(M,r))]
    caps={(r,R):J+sum(s%R==0 for s in cuts) for r,R in ds}
    faces=eligible=0
    for B in face_blocks(n,edges):
        faces+=1
        pairs=[(sum(w[i] for i in b),sum(1-out[i] for i in b)) for b in B]
        for r,R in ds:
            if all((a+M*r*d)%R==0 for a,d in pairs):
                eligible+=1
                assert len(B)<=caps[r,R], (n,edges,w,J,r,R,B,cuts)
    return faces,eligible


def main():
    rng=Random(40811247)
    examples=faces=eligible=0
    for n in range(3,8):
        for t in nx.nonisomorphic_trees(n):
            und=list(t.edges())
            for flags in range(1<<len(und)):
                edges=[(v,u) if flags>>j&1 else (u,v) for j,(u,v) in enumerate(und)]
                ind=[0]*n; out=[0]*n
                for u,v in edges: out[u]+=1; ind[v]+=1
                if any(t.degree(i)==1 and out[i]!=0 for i in range(n)):
                    continue  # pruned cores
                base=[i for i in range(n) if (ind[i],out[i]) not in [(1,1),(1,0)]]
                for trial in range(3):
                    w=[1]*n
                    for i in base: w[i]=rng.randint(1,5)
                    if trial==2:
                        w[rng.randrange(n)]=rng.randint(2,5)
                    J=sum(i in base or w[i]!=1 for i in range(n))
                    f,e=check(n,edges,w,J,[1,2,3]); examples+=1; faces+=f; eligible+=e
    print('unit-chain / defect cores:', examples, 'faces:',faces,'eligible face-level pairs:',eligible)
    examples=faces=eligible=0
    for _ in range(160):
        lengths=[rng.randint(1,3) for _ in range(rng.randint(2,3))]
        n=1+sum(lengths); edges=[]; w=[rng.randint(1,8)]; nxt=1; ws=[]
        for L in lengths:
            a=rng.randint(1,5); ws.append(a); parent=0
            for j in range(L):
                edges.append((parent,nxt)); w.append(a); parent=nxt; nxt+=1
        def rs(M,r):
            return [R for R in divisors(M*(r+1)) if all(M%gcd(a,R)==0 for a in ws)]
        f,e=check(n,edges,w,1,[1,2,3],rs); examples+=1; faces+=f; eligible+=e
    print('constant-mass arms:',examples,'faces:',faces,'eligible face-level pairs:',eligible)
    count=0
    for D,L,r in product(range(1,31),range(0,81),range(1,31)):
        if r>D: continue
        e=sum(j%D==r%D for j in range(1,L+1))
        assert e==(L+D-r)//D
        assert L//D<=e
        for b in range(L//D+1):
            if r+b*D<=L: assert b+1<=e
        count+=1
    print('progression checks:',count)


if __name__=='__main__': main()
