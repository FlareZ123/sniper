"""Exact independent-support certificate for the twelve finite edge-free trees.
Run with Python 3, NetworkX, SymPy, and g++ (C++17).
"""
from pathlib import Path
import itertools
import subprocess
import tempfile
import networkx as nx
import sympy as sp

def add_arms(g,root,a,b):
    for _ in range(a):
        u=len(g);g.add_edge(root,u);g.add_edge(u,u+1)
    if b:g.add_edge(root,len(g))

def build5(p,q):
    g=nx.Graph([(0,1)]);add_arms(g,0,*p);add_arms(g,1,*q);return g

def build6(groups,a,b):
    g=nx.Graph();g.add_node(0);add_arms(g,0,a,b)
    for p in groups:
        w=len(g);g.add_edge(0,w);add_arms(g,w,*p)
    return g

def trees():
    pairs=[((1,0),x) for x in [(1,0),(1,1),(2,0),(2,1),(3,0),(3,1)]]
    pairs += [((2,0),(2,0)),((2,0),(3,0)),((3,0),(3,0))]
    return [build5(*p) for p in pairs]+[build6(((1,0),(1,0)),a,b) for a,b in [(0,0),(0,1),(1,0)]]

def root_data(g,o):
    U=[v for v in g if v!=o]
    L=sp.Matrix([[g.degree(v) if v==w else -int(g.has_edge(v,w)) for w in U] for v in U])
    return U,L.inv(),sp.Matrix([g.degree(v) for v in U])

def K(g):
    U,M,d=root_data(g,0)
    return sum(d[i]*M[i,i] for i in range(len(U)))-(d.T*M*d)[0]/(2*g.number_of_edges())

def max_ind_reps(g,autos):
    unseen={tuple(sorted(x)) for x in nx.find_cliques(nx.complement(g))}
    reps=[]
    while unseen:
        x=min(unseen);reps.append(x)
        unseen.difference_update(tuple(sorted(f[i] for i in x)) for f in autos)
    return reps

def main():
    gs=trees();rows=[];cases=[]
    for gi,g in enumerate(gs):
        S=int(2*g.number_of_edges()*K(g))
        autos=list(nx.algorithms.isomorphism.GraphMatcher(g,g).isomorphisms_iter())
        for X in max_ind_reps(g,autos):
            root=next(v for v in g if v not in X)
            U,M,d=root_data(g,root);ids=[U.index(x) for x in X]
            H=M.extract(ids,ids);D=int(H.det());A=H.adjugate();V=M[:,ids]
            W=V*A;Z=D*M-W*V.T
            Zmu=sum(d[i]*Z[i,i] for i in range(len(U)));ZA=(d.T*Z*d)[0]
            Q=W.T*sp.diag(*d)*W;v=W.T*d
            pairs=list(itertools.combinations(X,2));pidx={p:i for i,p in enumerate(pairs)}
            perms={tuple(pidx[tuple(sorted([a[x],a[y]]))] for x,y in pairs) for a in autos if {a[x] for x in X}==set(X)}
            values=[gi,len(X),g.number_of_edges(),S,D,Zmu,ZA,*list(A),*list(Q),*list(v),len(perms),*(z for p in sorted(perms) for z in p)]
            assert all(sp.sympify(x).is_Integer for x in values)
            rows.append(" ".join(map(str,values)))
            cases.append((gi,X,pairs,root))
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/"check"
        subprocess.run(["g++","-O3","-std=c++17",str(Path(__file__).with_suffix(".cpp")),"-o",str(exe)],check=True)
        ans=subprocess.run([str(exe)],input=str(len(rows))+"\n"+"\n".join(rows)+"\n",text=True,capture_output=True,check=True)
    out=[list(map(int,l.split())) for l in ans.stdout.splitlines()]
    assert len(out)==len(cases)==91
    assert sum(x[3] for x in out)==668072
    assert sum(x[4] for x in out)==4 and sum(x[5] for x in out)==4
    expected=[15,154,231,2392,2203,49974,1341,41687,568026,63,628,1358]
    for gi,g in enumerate(gs):
        r=[x for x in out if x[1]==gi]
        vals=(sum(x[3] for x in r),sum(x[4] for x in r),sum(x[5] for x in r))
        print(gi,vals)
        assert vals==(expected[gi],int(gi==9)+int(gi==10)+2*int(gi==11),4*int(gi==11))
    for cc,gi,k,nrep,pos,zero,mask in out:
        if pos:
            assert pos==1
            _,X,pairs,root=cases[cc];F=[p for j,p in enumerate(pairs) if mask>>j&1]
            g=gs[gi];h=g.copy();h.add_edges_from(F)
            diff=K(h)-K(g)
            assert diff=={9:sp.Rational(1,24),10:sp.Rational(1,63),11:sp.Rational(2,15)}[gi]
            assert len(F)==2
            print("positive",gi,X,F,diff)
    print("PASS: 91 maximal independent-set orbits, 668072 edge-set orbit checks")
if __name__=="__main__":
    main()
