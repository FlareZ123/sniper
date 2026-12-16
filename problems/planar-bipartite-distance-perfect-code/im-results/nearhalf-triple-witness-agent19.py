"""Deterministic h=2 planar nonaffinity witness. Requires networkx; no search."""
from itertools import product
from collections import Counter
import networkx as nx

Q={(0,0,0)} | {(r,-r,-r) for r in (1,2)} | {(-r,r,-r) for r in (1,2)} | {(-r,-r,r) for r in (1,2)}
labels=list(product(range(-2,3),repeat=3))
ix={t:i for i,t in enumerate(labels)}
N=125
def mate(x): return 2-x if x>=0 else -3-x
def mt(t): return tuple(map(mate,t))
def tok(s,t): return s*N+ix[tuple(t)]
def diag(s,x): return tok(s,(x,)*3)
def mono(s,common,exc,c): return tok(s,tuple(exc if i==c else common for i in range(3)))
def coord(t,perm):
    out=[None]*3
    for i,j in enumerate(perm): out[j]=t[i]
    return tuple(out)

# (position, number of consumed consecutive ports, emitted tokens).
MOVES=[
(2,1,(68,56)), (2,1,(131,131)), (2,2,(99,)),
(1,1,(181,181)), (2,1,(0,24)), (3,2,(162,)),
(2,1,(218,156)), (3,2,(100,)), (2,1,(31,31)),
(2,2,(249,)), (2,1,(62,62)), (2,1,(125,125)),
(2,2,(93,)), (2,1,(156,156)), (1,2,(24,)),
(1,1,(212,162)), (2,2,(100,)), (1,1,(25,25)),
(1,2,(243,)), (0,2,(56,)), (2,1,(125,125)),
(2,2,(93,)), (2,1,(156,156)), (1,1,(193,181)),
(2,2,(24,)), (3,1,(24,100)), (4,2,(193,)),
(2,2,(212,)), (1,1,(6,6)), (1,2,(224,)),
(0,1,(125,149)), (1,2,(37,)), (2,1,(25,25)),
(2,2,(243,)), (1,1,(125,225)), (2,2,(56,)),
(0,2,(93,)), (2,1,(6,6)), (2,2,(224,)),
(2,1,(37,37)), (1,2,(125,)), (2,2,(125,))
]
CYCLE=[14,13,49,122,121,120,118,117,106,50]

class Graph:
    def __init__(self):
        self.G=nx.MultiGraph(); self.ports={}; self.edges=[]
    def new(self,side,ports,kind):
        assert len(ports)==3 and all(tuple(x) in Q for x in zip(*ports))
        v=len(self.G)
        self.G.add_node(v,side=side,kind=kind,ports=tuple(ports))
        for i,t in enumerate(ports): self.ports[v,i]=(side,t)
        return [(v,i) for i in range(3)]
    def token(self,p):
        s,t=self.ports[p]; return tok(s,t)
    def edge(self,p,q):
        s,x=self.ports.pop(p); t,y=self.ports.pop(q)
        assert s!=t and mt(x)==y
        self.G.add_edge(p[0],q[0],p=p,q=q,label=x if s==0 else y)
        self.edges.append((p,q))
    def attach(self,inp,out,kind="fill"):
        a=[self.token(p) for p in inp]; s=1-a[0]//N
        assert all(t//N==1-s for t in a) and all(t//N==s for t in out)
        new=self.new(s,[mt(labels[t%N]) for t in a]+[labels[t%N] for t in out],kind)
        for p,q in zip(inp,new): self.edge(p,q)
        return new[len(inp):]

def fill_cap(g,cap,side,cols):
    L=len(cap); P=[]; E=[]
    for i,c in enumerate(cols):
        P.extend(g.attach([cap[i-1][2],cap[i][0]],[mono(side,1,2,c)],"A-pair"))
        E.append(g.attach([cap[i][1]],[mono(1-side,-2,2,c),mono(1-side,-2,2,cols[(i+1)%L])],"Y"))
    diagonal=[]
    for i,c in enumerate(cols):
        w=[E[i-1][1],P[i],E[i][0]]
        perm=(c,)+tuple(j for j in range(3) if j!=c)
        def translate(t): return tok((t//N)^side,coord(labels[t%N],perm))
        initial=[tok(1,(2,-2,-2)),tok(0,(2,1,1)),tok(1,(2,-2,-2))]
        assert [g.token(p) for p in w]==list(map(translate,initial))
        for j,count,outs in MOVES:
            assert 0<=j<=len(w)-count
            fresh=g.attach(w[j:j+count],list(map(translate,outs)),"block")
            w=w[:j]+fresh+w[j+count:]
        assert [g.token(p) for p in w]==[diag(side,1),diag(1-side,-2),diag(1-side,-2)]
        diagonal.extend(w[:1]+g.attach(w[1:],[diag(side,1)],"diagonal-pair"))
    assert len(diagonal)%3==0
    pos=[]
    for p in diagonal:
        w=g.attach([p],[diag(1-side,-1)]*2,"diagonal")
        pos.extend(g.attach(w,[diag(side,2)],"diagonal"))
    for i in range(0,len(pos),3): g.attach(pos[i:i+3],[],"root")

def construct(L=6):
    assert L>=6 and L%6==0
    g=Graph(); T={}; caps={}; cols={}
    for s in (0,1):
        caps[s]=[]; cols[s]=[]
        for i in range(L):
            p=(0,1,2) if (i+s)%2==0 else (2,1,0)
            a=coord((0,-1,-2),p); d=coord((0,1,2),p)
            T[s,i]=g.new(s,[a,a,d],"T"); cols[s].append(p[2])
    for i in range(L): g.edge(T[0,i][2],T[1,i][2])
    for s in (0,1):
        for i in range(L):
            perm=(0,1,2) if (i+s)%2==0 else (2,1,0)
            def p(x): return coord(x,perm)
            r1=g.new(1-s,[p((2,-2,-1)),p((-2,2,1)),p((-2,-2,-1))],"R")
            r2=g.new(s,[p((-1,0,1)),p((1,0,-1)),p((-1,0,-1))],"R")
            r3=g.new(1-s,[p((1,2,-2)),p((-1,-2,2)),p((-1,-2,-2))],"R")
            g.edge(T[s,i][1],r1[0]); g.edge(r1[1],r2[0]); g.edge(r2[1],r3[0])
            g.edge(r3[1],T[s,(i+1)%L][0])
            caps[s].append([r1[2],r2[2],r3[2]])
    for s in (0,1): fill_cap(g,caps[s],s,cols[s])
    assert not g.ports
    return g

def wire():
    # Theorem 3, nearhalf-switch-agent39.md, k=1.
    G=nx.Graph()
    for ring in (0,1):
        for i in range(24): G.add_edge((ring,i),(ring,(i+1)%24))
    for i in range(24):
        if i%4!=2: G.add_edge((0,i),(1,i))
    for ring in (0,1):
        for j in range(3):
            p=(ring,"p",j)
            G.add_edge(p,(ring,8*j+2)); G.add_edge(p,(ring,8*j+6)); G.add_edge(p,(ring,"r"))
    H=[]
    for flip in (0,1):
        ht={}
        for ring in (0,1):
            for i in range(24):
                a=min(i%8,8-i%8); ht[ring,i]=(4-a if flip else a)+ring
            for j in range(3): ht[ring,"p",j]=1 if ring==0 else 4
            ht[ring,"r"]=0 if ring==0 else 5
        H.append(ht)
    assert len(G)==56 and nx.check_planarity(G)[0] and nx.is_connected(G)
    for ht in H:
        assert all(abs(ht[u]-ht[v])==1 for u,v in G.edges())
        assert all(sum(ht[w]==ht[v]+1 for w in G[v])==[3,2,1,2,1,0][ht[v]] for v in G)
    def label(v,w,j):
        i=H[j][v]; a=H[j][w]; side=i%2; mag=i//2 if not side else (5-i)//2
        return mag if a-i==1-2*side else -mag
    assert tuple(label((1,1),(0,1),j) for j in (0,1))==(-1,-2)
    assert tuple(label((0,1),(1,1),j) for j in (0,1))==(-2,-1)
    G2=G.copy(); G2.remove_edge((1,1),(0,1)); assert nx.is_connected(G2)
    return G,H,label

def simplify(g):
    W,H,label=wire(); cut=((1,1),(0,1))
    seen=set(); remove=[]
    for p,q in g.edges:
        uv=tuple(sorted((p[0],q[0])))
        if uv in seen: remove.append((p,q))
        seen.add(uv)
    for p,q in remove:
        if g.G.nodes[p[0]]["side"]: p,q=q,p
        x=g.G.nodes[p[0]]["ports"][p[1]]; y=g.G.nodes[q[0]]["ports"][q[1]]
        assert all(a in (-1,-2) for a in x) and mt(x)==y
        key=next(k for k,a in g.G.get_edge_data(p[0],q[0]).items() if {a["p"],a["q"]}=={p,q})
        g.G.remove_edge(p[0],q[0],key)
        g.edges.remove((p,q) if (p,q) in g.edges else (q,p))
        g.ports[p]=(0,x); g.ports[q]=(1,y)
        choose=[0 if a==-1 else 1 for a in x]; ps={}
        for v in W:
            ns=list(W[v]); ports=[tuple(label(v,w,j) for j in choose) for w in ns]
            arr=g.new(H[0][v]%2,ports,"wire")
            for w,r in zip(ns,arr): ps[v,w]=r
        for v,w in W.edges():
            if {v,w}!=set(cut): g.edge(ps[v,w],ps[w,v])
        g.edge(p,ps[cut[1],cut[0]]); g.edge(q,ps[cut[0],cut[1]])
    assert not g.ports and len(g.G.edges())==len(nx.Graph(g.G).edges())
    return g

def verify(g,order,parallel):
    G=g.G
    assert len(G)==order and G.number_of_edges()==3*order//2
    assert all(d==3 for _,d in G.degree())
    assert nx.is_connected(G) and nx.is_bipartite(G) and nx.check_planarity(nx.Graph(G))[0]
    seen=set()
    for u,v,a in G.edges(data=True):
        p,q=a["p"],a["q"]; s=G.nodes[p[0]]["side"]; t=G.nodes[q[0]]["side"]
        assert p not in seen and q not in seen
        seen.update((p,q))
        assert s!=t and mt(G.nodes[p[0]]["ports"][p[1]])==G.nodes[q[0]]["ports"][q[1]]
    assert seen=={(v,i) for v in G for i in range(3)}
    ts=[]
    for v in G:
        ports=G.nodes[v]["ports"]; assert all(tuple(x) in Q for x in zip(*ports))
        if len(set(map(abs,ports[0])))==3: ts.append(v)
    assert ts==list(range(12))
    assert len([1 for u,v in nx.Graph(G).edges() if G.number_of_edges(u,v)>1])==parallel
    for j in range(3):
        ht={v:2*abs(G.nodes[v]["ports"][0][j]) if G.nodes[v]["side"]==0 else 5-2*abs(G.nodes[v]["ports"][0][j]) for v in G}
        for v in G:
            assert all(abs(ht[v]-ht[w])==1 for w in G.neighbors(v))
            assert sum((ht[w]==ht[v]+1)*G.number_of_edges(v,w) for w in G.neighbors(v))==[3,2,1,2,1,0][ht[v]]
        a=order//14
        assert Counter(ht.values())==Counter({0:a,1:3*a,2:3*a,3:3*a,4:3*a,5:a})
    bits=[]; circulation=0
    for u,v in zip(CYCLE,CYCLE[1:]+CYCLE[:1]):
        a=next(iter(G[u][v].values())); p,q=a["p"],a["q"]; port=p if p[0]==u else q
        bit=sum(x>=0 for x in G.nodes[u]["ports"][port[1]])%2
        bits.append(bit); circulation+=(2*bit-1)*(1-2*G.nodes[u]["side"])
    assert bits==[0,1,1,1,0,1,0,1,1,0] and circulation==4
    print("PASS",order,"vertices",G.number_of_edges(),"edges",len(ts),"T",parallel,"parallel pairs; XOR circulation",circulation)

if __name__=="__main__":
    g=construct(); verify(g,644,120)
    simplify(g); verify(g,7364,0)
