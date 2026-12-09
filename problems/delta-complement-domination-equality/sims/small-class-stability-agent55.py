import networkx as nx
import itertools,random

def gamma_t(G):
    n=len(G)
    if n==0:return 0
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    if 0 in N:return None
    target=(1<<n)-1
    for k in range(1,n+1):
        for inds in itertools.combinations(range(n),k):
            v=0
            for i in inds:v|=N[i]
            if v==target:return k
    raise AssertionError

def local(G):
    I=list(nx.isolates(G));H=G.copy();H.remove_nodes_from(I)
    return len(I)+gamma_t(nx.convert_node_labels_to_integers(H))

def check(G):
    groups={}
    for i,d in G.degree():groups.setdefault(d,[]).append(i)
    D=G.copy()
    for C in groups.values():
        for i,j in itertools.combinations(C,2):
            if D.has_edge(i,j):D.remove_edge(i,j)
            else:D.add_edge(i,j)
    a,b=gamma_t(G),gamma_t(D)
    if a is None or b is None:return None
    s1=sum(len(C)==1 for C in groups.values());s2=sum(len(C)==2 for C in groups.values());s=s1+s2
    t=len(G)+2*len(groups)-s1-a-b
    A=B=0
    for C in groups.values():
        a0=local(G.subgraph(C));b0=local(D.subgraph(C))
        A+=a0;B+=b0
        if len(C)>=2:
            delta=len(C)+2-a0-b0
            assert delta>=0 and len(C)-max(a0,b0)<=2*delta
    lam=len(G)+2*len(groups)-s1-A-B
    assert lam>=0 and A>=a and B>=b
    assert s1<=2*t+2 and s<=2*t+2+int(s2>0) and t>=int(s>0), (G.edges(),s,t,lam)
    return s1,s2,t,lam

m=0;bad=[]
for G in nx.graph_atlas_g():
    if len(G)<3:continue
    z=check(G)
    if z is None:continue
    m+=1;s1,s2,t,lam=z
    if t<s1+s2:bad.append(z)
print('atlas defined',m,'violations stronger t>=s',len(bad))
r=random.Random(550003);m=0;bad=[]
for n in range(8,15):
    for i in range(200):
        p=r.uniform(.05,.95);G=nx.gnp_random_graph(n,p,seed=r.randrange(2**32));z=check(G)
        if z is None:continue
        m+=1;s1,s2,t,lam=z
        if t<s1+s2:bad.append((n,z,list(G.edges())))
print('random defined',m,'violations stronger t>=s',len(bad))
print(bad[:2])
