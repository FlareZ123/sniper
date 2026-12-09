"""Exploratory exact alternating-free feedback matching search on seeded planar cores.
Requires networkx. Not a proof of the unrestricted planar assertion."""
import networkx as nx,random,collections,time
R=random.Random(301203)
def cycles(G):
    n=len(G); A=[list(G[i]) for i in range(n)]; out=[]
    for r in range(n):
        def rec(v,path,seen):
            for w in A[v]:
                if w==r and len(path)>=3 and path[1]<v:out.append(tuple(path))
                elif w>r and w not in seen: rec(w,path+[w],seen|{w})
        rec(r,[r],{r})
    return out

def solver(G,forbid='all',bound=500000):
    es=sorted(tuple(sorted(e)) for e in G.edges); emap={e:i for i,e in enumerate(es)}
    ec=[sum(1<<emap[tuple(sorted((c[i],c[(i+1)%len(c)])))] for i in range(len(c))) for c in cycles(G)]
    alt=[(m,m.bit_count()//2) for m in ec if m.bit_count()%2==0 and (m.bit_count()==10 if forbid=='ten' else forbid=='all' or m.bit_count()%4==2)]
    beta=len(es)-len(G)+nx.number_connected_components(G)
    opts=[sum(1<<i for i,f in enumerate(es) if set(e)&set(f)) for e in es]
    seen=set(); steps=0
    def dfs(M,F,b):
        nonlocal steps
        steps+=1
        if steps>bound:raise TimeoutError
        if M in seen:return
        seen.add(M)
        if any((M&m).bit_count()>=k for m,k in alt):return
        if b>beta:return
        unhit=[c&~F for c in ec if not c&M]
        if not unhit:return M
        if b==beta:return
        c=min(unhit,key=int.bit_count)
        while c:
            bit=c&-c;c-=bit;i=bit.bit_length()-1
            ans=dfs(M|bit,F|opts[i],b+1)
            if ans is not None:return ans
    try: sol=dfs(0,0,0)
    except TimeoutError:return 'timeout',steps
    return ([es[i] for i in range(len(es)) if sol>>i&1] if sol is not None else None),steps

def subd(H,L):
    G=nx.Graph();G.add_nodes_from(H);n=len(H)
    for (u,v),l in zip(H.edges,L):
        p=[u]+list(range(n,n+l-1))+[v];n+=l-1
        G.add_edges_from(zip(p,p[1:]))
    return G

def rand_weight(H):
    E=list(H.edges);idx={tuple(sorted(e)):i for i,e in enumerate(E)}
    C=[[idx[tuple(sorted((c[i],c[(i+1)%len(c)])))] for i in range(len(c))] for c in cycles(H)]
    L=[1]*len(E)
    while True:
        bad=[c for c in C if sum(L[i] for i in c)<8]
        if not bad:return L
        c=R.choice(bad);i=R.choice(c);L[i]+=1

if __name__=='__main__':
 Hs=[G for G in nx.graph_atlas_g() if len(G)>=4 and nx.is_connected(G) and min(dict(G.degree).values())>=3 and nx.check_planarity(G)[0]]
 Hs+= [nx.convert_node_labels_to_integers(nx.grid_2d_graph(a,b)) for a,b in [(3,3),(3,4),(4,4),(4,5)]]
 Hs += [nx.circular_ladder_graph(n) for n in range(3,10)]+[nx.dodecahedral_graph(),nx.cubical_graph(),nx.icosahedral_graph()]
 print('cores',len(Hs),flush=True)
 N=0;worst=0;start=time.time();counts=collections.Counter()
 for trial in range(1000):
    H=R.choice(Hs);L=rand_weight(H);G=subd(H,L)
    sol,steps=solver(G);N+=1
    if sol is None:
        print('NO',len(H),len(G),len(G.edges), list(H.edges),L,steps,flush=True)
        print('ODD',solver(G,'odd'),'TEN',solver(G,'ten'),flush=True);break
    if sol=='timeout':counts['timeout']+=1
    else:
        F=G.copy();F.remove_edges_from(sol)
        assert nx.is_forest(F)
        assert len({v for e in sol for v in e})==2*len(sol)
        counts['yes']+=1
    if steps>worst:worst=steps;print('worst',worst,'N',N,'core',len(H),flush=True)
    if N%100==0:print('progress',N,counts,time.time()-start,flush=True)
 else:print('PASS',N,counts,worst,time.time()-start)
