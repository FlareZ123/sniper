#!/usr/bin/env python3
"""Exact finite relation certificate for the h=2 planar hardness reduction.
Run next to nearhalf-triple-witness-agent19.py (Python 3 + NetworkX).
No SMT, floating-point, search cutoff, or preselected boundary restrictions.
"""
from collections import Counter
from pathlib import Path
import importlib.util
import networkx as nx

path=Path(__file__).with_name('nearhalf-triple-witness-agent19.py')
spec=importlib.util.spec_from_file_location('witness',path)
witness=importlib.util.module_from_spec(spec);spec.loader.exec_module(witness)
Q=sorted(witness.Q); mate=witness.mate; FULL=(1<<len(Q))-1
D0=(0,6); D1=(1,7); E2=(12,13); E0=(13,14)
M2=(49,60); M0=(49,122); M1=(13,49)
FVAR=(0,12,13,14,1,7,32,31,30,6)
F2=(12,48,63,64,65,62,61,60,49,13)
F0=(13,49,122,121,120,118,117,106,50,14)
FOP=(49,60,101,102,320,321,342,323,322,139,133,122)
FSA=(53,146,187,188,328,329,343,325,324,145,143,138,137,139,322,323,342,319,318,96,90,79,59,275,316,317,340,341,345,337,336,274,272,267,266,268,334,335,344,331,330,225,219,208)

def pair(x): return (x,mate(x))
def B(b): return pair(0 if b else -1)
def T(c,q): return pair(1-q if c==0 else q-1)
def expected_var(c): return Counter({pair(q)+pair(2-q)+T(c,q):1 for q in range(3)})
def expected_test(c):
    out=Counter({T(c,q)+B(q==c):1 for q in range(3)})
    if c==1:out[(-1,1,1,-2)]=1 # the sole unmatched-input row
    return out
AD=Counter({B(0)+B(0):2,B(1)+B(1):1})
ND=Counter({B(0)+B(0):1,B(0)+B(1):1,B(1)+B(0):1,(-1,2,0,-2):1,(0,-2,-1,2):1})
PATCHES={
 'V0':((D0,D1,E0),FVAR,expected_var(0)),
 'V2':((D0,D1,E2),FVAR,expected_var(2)),
 'T0':((E0,M0),F0,expected_test(0)),
 'T1':((E2,M1),F2,expected_test(1)),
 'T2':((E2,M2),F2,expected_test(2)),
 'NAND':((M1,M0),F0,ND),
 'Aopp':((M2,(60,101)),FOP,AD),
 'Asame':(((53,146),(90,79)),FSA,AD),
}

def cycles_equal(a,b):
    return len(a)==len(b) and any(tuple(a)==tuple(b[i:]+b[:i]) for i in range(len(b)))

def face_orders(g):
    H=nx.Graph(g.G); ok,em=nx.check_planarity(H); assert ok
    em.check_structure();seen=set();faces=[]
    for u,v in em.edges():
        if (u,v) not in seen:faces.append(em.traverse_face(u,v,seen))
    for name,(cuts,f,_) in PATCHES.items():
        assert any(cycles_equal(f,a) or cycles_equal(f,a[::-1]) for a in faces),(name,'face')
        positions={frozenset((u,v)):(j,g.G.nodes[u]['side']) for j,(u,v) in enumerate(zip(f,f[1:]+f[:1]))}
        assert all(g.G.number_of_edges(*e)==1 and frozenset(e) in positions for e in cuts)
        sides=[positions[frozenset(e)][1] for e in cuts]
        if name=='Asame':assert sides[0]==sides[1]
        if name=='Aopp':assert sides[0]!=sides[1]
        if name.startswith('V'):
            k=[positions[frozenset(e)][0] for e in cuts]
            assert (k[2]-k[0])%len(f)<(k[1]-k[0])%len(f)
        print(name,'cut-edge directions (0=A first,1=B first):',sides)

def enumerate_patch(g,cuts):
    """Exhaustive search in the seven ordered local port rows at every vertex."""
    G=g.G;n=len(G);assert set(G)==set(range(n));assert len(Q)==7
    cutset={frozenset(e) for e in cuts};ports={};adj=[[] for _ in range(n)]
    H=nx.Graph();H.add_nodes_from(G)
    tables={}
    for i in range(3):
        for k in range(3):
            images=[sum(1<<j for j,b in enumerate(Q) if mate(a[i])==b[k]) for a in Q]
            T=[0]*128
            for mask in range(1,128):
                b=mask&-mask;T[mask]=T[mask^b]|images[b.bit_length()-1]
            tables[i,k]=T
    for u,v,a in G.edges(data=True):
        p,q=a['p'],a['q']; assert {p[0],q[0]}=={u,v}
        if frozenset((u,v)) in cutset:
            if G.nodes[p[0]]['side']:p,q=q,p
            ports[frozenset((u,v))]=(p,q);continue
        H.add_edge(u,v)
        x,i=p;y,k=q;adj[x].append((y,tables[i,k]));adj[y].append((x,tables[k,i]))
    assert nx.is_connected(H);assert set(ports)==cutset
    boundary=[p for e in cuts for p in ports[frozenset(e)]]
    def propagate(d,stack):
        while stack:
            u=stack.pop();mask=d[u]
            if not mask:return False
            for v,table in adj[u]:
                a=d[v]&table[mask]
                if a!=d[v]:
                    if not a:return False
                    d[v]=a;stack.append(v)
        return True
    d=[FULL]*n;out=Counter();nodes=0
    work=[d] if propagate(d,list(range(n))) else []
    while work:
        d=work.pop();nodes+=1
        v=min((v for v in range(n) if d[v].bit_count()>1),
              key=lambda v:(d[v].bit_count(),-sum(d[w].bit_count()>1 for w,_ in adj[v])),default=None)
        if v is None:
            assert all(d[v]&table[d[u]] for u in range(n) for v,table in adj[u])
            row=tuple(Q[d[v].bit_length()-1][i] for v,i in boundary)
            out[row]+=1;continue
        mask=d[v]
        while mask:
            b=mask&-mask;mask^=b;a=d.copy();a[v]=b
            if propagate(a,[v]):work.append(a)
    return out,nodes

def main():
    g=witness.construct();face_orders(g);witness.simplify(g)
    witness.verify(g,7364,0)
    out,n=enumerate_patch(g,());assert out==Counter({():3});print('Closed witness: exactly 3 states, search nodes',n)
    for name,(cuts,f,expected) in PATCHES.items():
        out,n=enumerate_patch(g,cuts);assert out==expected,(name,out,expected)
        print(name,'PASS; nodes',n,'states',sum(out.values()),'table',sorted(out.items()))
    print('ALL EXACT PATCH TABLES PASS')
if __name__=='__main__':main()
