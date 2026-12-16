"""Exact finite obstruction table and independent literal PSD exchange diagnostics."""
from itertools import combinations
from pathlib import Path
import random, subprocess, tempfile
import networkx as nx
HERE=Path(__file__).resolve().parent

def edges(g): return sorted(tuple(sorted(e)) for e in g.edges())
def pair(a,b): return tuple(sorted((a,b)))

def bases():
    g={f'K{n}': nx.complete_graph(n) for n in range(3,7)}
    g['diamond']=nx.complete_graph(4);g['diamond'].remove_edge(2,3)
    g['K23']=nx.complete_bipartite_graph(2,3)
    g['K23+edge']=g['K23'].copy();g['K23+edge'].add_edge(2,3)
    g['K5-2K2']=nx.complete_graph(5);g['K5-2K2'].remove_edges_from([(0,1),(2,3)])
    g['prism']=nx.circular_ladder_graph(3)
    g['K33']=nx.complete_bipartite_graph(3,3)
    return g

def enumerate_forbidden(H):
    E=edges(H);bad={};proper=0
    for mask in range(1,1<<len(E)):
        C=nx.Graph(); C.add_edges_from(e for i,e in enumerate(E) if mask>>i&1)
        if C.number_of_edges()<2 or len(C)==len(H) or not nx.is_connected(C):continue
        proper+=1
        R=frozenset(pair(x,next(iter(C[x]))) for x in C if C.degree(x)==1 and not set(H[x])<=set(C))
        B={pair(*e) for e in nx.bridges(C)}
        if B-R: bad.setdefault(R,tuple(sorted(C.edges())))
    return {r:bad[r] for r in bad if not any(t<r for t in bad)},proper

def table(name,H):
    E=edges(H); single=[]; double=[]
    if name in ('K3','K4'):pass
    elif name=='K5':double=[(e,f) for e,f in combinations(E,2) if not set(e)&set(f)]
    elif name in ('K6','K23'):single=E
    elif name=='diamond':single=[(0,1)]
    elif name=='K23+edge':single=[(0,2),(0,3),(1,2),(1,3)];double=[((0,4),(2,3)),((1,4),(2,3))]
    elif name=='K5-2K2':single=[e for e in E if 4 in e];double=[((0,2),(1,3)),((0,3),(1,2))]
    elif name=='prism':single=[e for e in E if (e[0]<3)==(e[1]<3)];double=list(combinations([(0,3),(1,4),(2,5)],2))
    elif name=='K33':double=list(combinations(E,2))
    else: raise ValueError(name)
    return {frozenset([e]) for e in single}|{frozenset(t) for t in double}

def predicted(H,counts):
    I={e for e,c in counts.items() if c>=2}; n=len(H)
    if n==2:return True, int(sum(counts.values())>1)
    if nx.is_tree(H):
        return all(min(H.degree(u),H.degree(v))==1 for u,v in I), n-sum(d==1 for _,d in H.degree())
    if all(d==2 for _,d in H.degree()):
        return n<=4 or len(I)<=1 or (len(I)==2 and len(set.intersection(*map(set,I)))>0),n-2
    for name,G in bases().items():
        if len(G)!=n or G.number_of_edges()!=H.number_of_edges():continue
        gm=nx.algorithms.isomorphism.GraphMatcher(H,G)
        if gm.is_isomorphic():
            J={pair(gm.mapping[u],gm.mapping[v]) for u,v in I}
            return not any(r<=J for r in table(name,G)),n-2
    return False,None

def main():
    proper=0
    for name,H in bases().items():
        f,p=enumerate_forbidden(H);proper+=p
        assert set(f)==table(name,H),(name,set(f)^table(name,H))
        print(name,p,'proper connected supports',len([r for r in f if len(r)==1]),'singleton',len([r for r in f if len(r)==2]),'pair obstructions')
    print('Exact table PASS:',proper,'proper connected supports.')
    cases=[];seen=set()
    def add(H,counts):
        seq=tuple((u,v,counts[u,v]) for u,v in edges(H));key=(len(H),seq)
        if key in seen:return
        seen.add(key)
        if sum(counts.values())>22:return
        cases.append((H,counts.copy(),predicted(H,counts)))
    for name,H in list(bases().items())+[(f'C{n}',nx.cycle_graph(n)) for n in range(3,9)]:
        E=edges(H)
        if name=='K6':
            add(H,dict.fromkeys(E,1))
            for e in E:
                c=dict.fromkeys(E,1);c[e]=2;add(H,c)
        else:
            for mask in range(1<<len(E)):
                add(H,{e:1+((mask>>i)&1) for i,e in enumerate(E)})
    for H in nx.graph_atlas_g():
        if 2<=len(H)<=6 and nx.is_tree(H):
            E=edges(H)
            for mask in range(1<<len(E)):
                add(H,{e:1+((mask>>i)&1) for i,e in enumerate(E)})
    for H in nx.graph_atlas_g():
        if 2<=len(H)<=6 and nx.is_connected(H):
            E=edges(H)
            for e in E:
                c=dict.fromkeys(E,1);c[e]=2;add(H,c)
    rng=random.Random(63183)
    pool=[H for H in nx.graph_atlas_g() if 2<=len(H)<=7 and nx.is_connected(H)]
    pool+=list(bases().values())+[nx.cycle_graph(n) for n in range(4,10)]
    for _ in range(400):
        H=rng.choice(pool);E=edges(H);c=dict.fromkeys(E,1)
        for e in rng.sample(E,rng.randint(1,min(3,len(E)))):c[e]+=rng.randint(1,3)
        if sum(c.values())<=18:add(H,c)
    text=''.join(' '.join(map(str,[i,len(H),sum(c.values()),*(v for e in edges(H) for _ in range(c[e]) for v in e)]))+'\n' for i,(H,c,_) in enumerate(cases))
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp)/'line_multi'
        subprocess.run(['g++','-O3','-std=c++17',str(HERE/'psd_line_multi_agent3.cpp'),'-o',str(exe)],check=True)
        p=subprocess.run([str(exe)],input=text,text=True,capture_output=True,check=True)
        print(p.stderr.strip());rows=[list(map(int,l.split())) for l in p.stdout.splitlines()]
    assert len(rows)==len(cases)
    for i,n,m,mat,pt,pb,rank,W,x,y in rows:
        H,c,(ok,r)=cases[i]
        assert bool(mat)==ok,(i,edges(H),c,mat,ok)
        if ok: assert rank==r,(i,edges(H),c,rank,r)
        else: assert W and x and y
    print('Literal exchange PASS:',len(cases),'distinct multigraph tests; all ranks and negative witnesses checked.')

if __name__=='__main__':main()
