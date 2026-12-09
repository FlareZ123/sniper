import networkx as nx
from collections import Counter

def T(x): return x*(x+1)//2

def rooted_counts(G):
    n=len(G); nodes=list(G); ids={u:i for i,u in enumerate(nodes)}
    nb=[sum(1<<ids[v] for v in G[u]) for u in nodes]
    N=0; R=[0]*n
    for mask in range(1,1<<n):
        visited=mask&-mask; frontier=visited
        while frontier:
            bit=frontier&-frontier; frontier^=bit
            new=nb[bit.bit_length()-1]&mask&~visited
            frontier|=new; visited|=new
        if visited==mask:
            N+=1; bits=mask
            while bits:
                bit=bits&-bits; bits^=bit; R[bit.bit_length()-1]+=1
    return N,dict(zip(nodes,R))

def canonical(k,r,kind):
    G=nx.path_graph(k); root=k-1
    G.add_nodes_from(range(k,k+r))
    if kind=='leaves': G.add_edges_from((root,j) for j in range(k,k+r))
    else:
        G.add_edges_from([(root,k)]+[(j,j+1) for j in range(k,k+r-1)]+[(k+r-1,root)])
        if kind=='chord': G.add_edge(k,k+r-1)
    return G

def iso(G,v,H,w):
    if len(G)!=len(H) or G.number_of_edges()!=H.number_of_edges(): return False
    G=G.copy();H=H.copy()
    nx.set_node_attributes(G,{u:int(u==v) for u in G},'r')
    nx.set_node_attributes(H,{u:int(u==w) for u in H},'r')
    return nx.is_isomorphic(G,H,node_match=lambda a,b:a['r']==b['r'])

def check_rooted():
    counters=Counter()
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        cuts=set(nx.articulation_points(G));N,Rs=rooted_counts(G)
        for v,R in Rs.items():
            k=1+len(cuts-{v});r=len(G)-k
            can=canonical(k,r,'leaves' if r<=2 else 'cycle')
            R0=k+T(r);N0=T(k)+(k+1)*T(r)-(r==2)
            assert R>=R0
            poss=[can]
            if r==2: poss.append(canonical(k,r,'cycle'))
            if r>=3: poss.append(canonical(k,r,'chord'))
            assert (R==R0)==any(iso(G,v,H,0) for H in poss),(G,v,k,r,R,R0)
            gap=N-N0+(r-1)*(R-R0)
            assert gap>=0,(G,v,k,r,gap)
            eq=[(can,0)]
            if r in [2,3]:
                H=canonical(k,r-1,'leaves');H.add_edge(0,k+r-1);eq.append((H,0))
            assert (gap==0)==any(iso(G,v,H,w) for H,w in eq),(G,v,k,r,gap)
            assert (N-N0+r*(R-R0)==0)==iso(G,v,can,0)
            counters['rooted']+=1;counters['R_equal']+=(R==R0);counters['sharp_equal']+=(gap==0)
            if G.number_of_edges()==len(G):
                assert r>=2
                NU=T(k)+(k+1)*T(r);lam=0 if r==2 else r-1
                assert N-NU+lam*(R-R0)>=0
                if r>=3: assert (N-NU+lam*(R-R0)==0)==iso(G,v,canonical(k,r,'cycle'),0)
                counters['unicyclic_rooted']+=1
    print(dict(counters))

def F(c,r,a):
    b=r-a
    return T(c-2)+(c-1)*(2**a+1+T(b))+2**a*(1+T(b))+a+T(b)

def D(c,r,a):
    b=r-a
    return 2**a*(c+b*(b-3)//2)-c*b+1

def check_phases():
    cases=ties=0; minc={};minn={}
    for r in range(3,121):
        plateau=next(a for a in range(1,r-1) if 2**a>=r-a)
        for c in range(1,501):
            vals=[F(c,r,a) for a in range(1,r-1)]
            opt=[a for a in range(1,r-1) if vals[a-1]==min(vals)]
            predicted=[]
            for a in range(1,r-2):
                b=r-a; p=2**a;d=b-p;M=(p-1)*(p*p//2-p-1)
                assert vals[a]-vals[a-1]==D(c,r,a)
                assert D(c,r,a)==(p-b)*(c-p*(b+p-3)//2)+M
                if D(c,r,a)==0:
                    assert d>0 and M%d==0 and c==p*(b+p-3)//2+M//d
                    predicted.extend([a,a+1]);ties+=1
                    minc[a]=min(minc.get(a,c),c);minn[a]=min(minn.get(a,c+r),c+r)
            if predicted: assert opt==predicted
            assert max(opt)<=plateau
            cases+=1
    for a in range(2,25):
        p=2**a;M=(p-1)*(p*p//2-p-1)
        d=p-1;b=p+d;r=a+b;c=p*(b+p-3)//2+M//d
        assert c==2*p*p-3*p-1 and c+r==2*p*p-p+a-2 and D(c,r,a)==0
        for dd in [p-3,p-1,p+1]+([p-5] if p>=8 else []):
            if M%dd==0:
                cc=p*(2*p+dd-3)//2+M//dd
                assert cc>=c and cc+a+p+dd>=c+r
    print('phase pairs',cases,'ties',ties,'minimum c',minc,'minimum n',minn)
if __name__=='__main__':check_rooted();check_phases()
