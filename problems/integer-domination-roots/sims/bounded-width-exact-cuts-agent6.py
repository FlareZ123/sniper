import itertools
import math
import networkx as nx
import sympy as sp

x=sp.Symbol('x')

def poly(G):
    n=len(G); nodes=list(G); ids={u:i for i,u in enumerate(nodes)}
    nb=[sum(1<<ids[v] for v in set(G[u])|{u}) for u in nodes]
    full=(1<<n)-1; out=[0]*(n+1)
    def go(i,covered,k):
        if covered==full:
            for j in range(n-i+1):out[k+j]+=math.comb(n-i,j)
            return
        if i==n:return
        go(i+1,covered,k);go(i+1,covered|nb[i],k+1)
    go(0,0,0)
    return sp.Poly(sum(c*x**i for i,c in enumerate(out)),x)

def join_parts(parts):
    G=nx.Graph(); n=0
    for size,edges in parts:
        G.add_nodes_from(range(n,n+size))
        G.add_edges_from((i,j) for i in range(n) for j in range(n,n+size))
        G.add_edges_from((i+n,j+n) for i,j in edges)
        n+=size
    return G

def complete_ports(H,P):
    G=H.copy();G.add_edges_from(itertools.combinations(P,2));return G

def cutrank(G,S):
    T=list(set(G)-set(S));basis={}
    for u in S:
        row=sum(1<<i for i,v in enumerate(T) if G.has_edge(u,v))
        while row:
            j=row.bit_length()-1
            if j in basis:row^=basis[j]
            else:basis[j]=row;break
    return len(basis)

def path9(G):
    def go(path):
        if len(path)==9:return True
        return any(go(path+[u]) for u in G[path[-1]] if u not in path and not any(G.has_edge(u,v) for v in path[:-1]))
    return any(go([u]) for u in G)

count=0
for extra in [[],[(0,1)]]:
    seed=join_parts([(1,[]),(1,[]),(3,extra)])
    for nbranches in (1,2,3):
        H=nx.Graph();H.add_edge('h','l');P=['h']
        for i in range(nbranches):
            B=nx.relabel_nodes(seed,{v:(i,v) for v in seed})
            H=nx.compose(H,B);H.add_edge('h',(i,2));P.append((i,0))
        G=complete_ports(H,P)
        assert poly(H)==poly(G) and nx.diameter(G)<=3 and not path9(G)
        for sz in range(1,len(H)//2+1):
            if len(H)>12 and sz>2:break
            for S in itertools.combinations(H,sz):
                assert cutrank(G,S)<=cutrank(H,S)+1
        count+=1
print('Safe-port completion checks:',count)

H=nx.path_graph(4);G=complete_ports(H,[1,2]);B=nx.Graph()
m=2
for u in G:B.add_edge((u,0),(u,1))
for u,v in G.edges():
    B.add_edges_from(((u,i),(v,j)) for i in range(m) for j in range(m))
F=poly(B)
count=0
for r,s in [(1,1),(1,2),(2,2),(2,3),(2,4)]:
    for k in (0,1,2):
        t=s+2*k+3
        Q=nx.complete_graph(t)
        Q.remove_edges_from((t-2-2*i,t-3-2*i) for i in range(k))
        universals=[v for v in Q if Q.degree(v)==t-1]
        assert len(universals)>=s+1
        Q=nx.relabel_nodes(Q,{v:('q',v) for v in Q})
        C=nx.compose(B,Q)
        qgroups=[[] for _ in range(r)]
        for j,v in enumerate(universals[:s]):qgroups[min(j,r-1)].append(('q',v))
        for i,grp in enumerate(qgroups):C.add_edges_from(((1,i),v) for v in grp)
        assert poly(Q)==sp.Poly((1+x)**t-1-2*k*x,x)
        assert poly(C)==F*poly(Q)
        assert nx.diameter(C)<=4 and not path9(C)
        assert nx.node_connectivity(C)==r
        assert nx.edge_connectivity(C)==min(s,nx.edge_connectivity(B))
        units=[{(1,i),*grp} for i,grp in enumerate(qgroups)]
        units.extend([{(1,i)} for i in range(r,m)])
        for i in range(k):
            units.append({('q',t-2-2*i),('q',t-3-2*i)})
        assigned=set().union(*units)
        units.extend([{v} for v in Q if v not in assigned])
        for mask in range(1,1<<len(units)):
            S=set().union(*(U for j,U in enumerate(units) if mask>>j&1))
            assert cutrank(C,S)<=2
        count+=1
print('Attachment and explicit cut-rank checks:',count)

P=sp.Poly((x+2)**2*(x+4),x,domain='QQ')
def R(v):return sp.rem(sp.Poly(v,x,domain='QQ'),P).as_expr()
def mul(a,b):return R(a*b)
def inv(a):return sp.invert(sp.Poly(a,x,domain='QQ'),P).as_expr()
def div(a,b):return mul(a,inv(b))
def unit(a):return sp.gcd(sp.Poly(a,x,domain='QQ'),P).degree()==0
T=div(-(1+x)**2,x)
rr=[T,div(2,T)]
assert unit(T) and unit(T-1) and unit(2-T)
assert not unit(rr[0]-T)
steps=[]
for j in range(P.degree()+1):steps += [R(x**j)]*int(P.nth(j))
partial=[0]
for z in steps:partial.append(R(partial[-1]+z))
assert partial[-1]==0 and partial[1]==1
C=10000
for u in range(500):
    points=[R(C+u+z) for z in partial]
    if not all(map(unit,points)):continue
    edges=[div(a,b) for a,b in zip(points,points[1:])]
    fs=edges[:1]+rr+edges[1:]
    cur=1;phis=[]
    for fac in fs:
        new=mul(cur,fac)
        if not unit(new-T):break
        phis.append(div(new-T,cur-T));cur=new
    else:
        ans=1
        for v in phis:ans=mul(ans,v)
        assert cur==2 and ans==div(2-T,1-T)
        print('Buffered nonreduced quotient: unbuffered prefix singular; successful offset',u,'with',len(fs),'steps')
        break
else:raise AssertionError('no buffer')
