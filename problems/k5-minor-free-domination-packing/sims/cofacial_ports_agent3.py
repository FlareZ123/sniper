import itertools as it
import random
from functools import lru_cache
import networkx as nx


def tables(g, targets):
    targets=list(targets); n=len(targets)
    covers=[]
    for v in g:
        m=sum(1<<i for i,t in enumerate(targets) if t==v or g.has_edge(t,v))
        if m: covers.append(m)
    cover_for=[[m for m in set(covers) if m>>i&1] for i in range(n)]
    conflict=[0]*n
    for i,ls in enumerate(cover_for):
        for m in ls: conflict[i]|=m
    @lru_cache(None)
    def gamma(m):
        if not m:return 0
        i=(m&-m).bit_length()-1
        return 1+min(gamma(m&~c) for c in cover_for[i])
    @lru_cache(None)
    def rho(m):
        if not m:return 0
        i=(m&-m).bit_length()-1
        return max(rho(m&~(1<<i)),1+rho(m&~conflict[i]))
    return gamma,rho


def cofacial(g, targets):
    h=g.copy(); apex=object(); h.add_node(apex);h.add_edges_from((apex,x) for x in targets)
    return nx.check_planarity(h)[0]


def doubled(g,s,t):
    h=nx.Graph()
    def v(x,i):return (x,-1 if x in (s,t) else i)
    for i in (0,1):
        h.add_nodes_from(v(x,i) for x in g)
        h.add_edges_from((v(x,i),v(y,i)) for x,y in g.edges)
    return h,v


def atlas():
    count=[0]*5
    for g in nx.graph_atlas_g():
        if not len(g) or not nx.is_connected(g) or not nx.check_planarity(g)[0]:continue
        vs=list(g); n=len(vs); ds=dict(nx.all_pairs_shortest_path_length(g)); ga,ro=tables(g,vs)
        for m in range(1,1<<n):
            X=[x for i,x in enumerate(vs) if m>>i&1]
            if cofacial(g,X):
                assert ga(m)<=2*ro(m),(g.edges,X,ga(m),ro(m));count[0]+=1
        for s,t in it.combinations(vs,2):
            if ds[s][t]<3:continue
            M=[x for x in vs if ds[s][x]==ds[t][x]==2]
            g2,r2=tables(g,M); co=cofacial(g,[s,t])
            for m in range(1,1<<len(M)):
                assert g2(m)<=r2(m)+1
                if co:assert g2(m)==r2(m),(g.edges,s,t,M,m)
                count[1+co]+=1
            if not co:continue
            h,v=doubled(g,s,t); assert nx.check_planarity(h)[0]
            T0=[x for x in vs if x not in (s,t)]
            G,R=tables(g,T0+[s,t]); z=len(T0)
            F0=sum(1<<i for i,x in enumerate(T0) if ds[x][s]>1 and ds[x][t]>1)
            A=sum(1<<i for i,x in enumerate(T0) if ds[x][s]>2)
            B=sum(1<<i for i,x in enumerate(T0) if ds[x][t]>2)
            for m in range(1,1<<z):
                p=R(m);f=m&F0
                if R(f)!=p or R(f&A)==p or R(f&B)==p:continue
                T=[x for i,x in enumerate(T0) if m>>i&1]
                Y=[v(x,i) for i in (0,1) for x in T]+[v(s,0),v(t,0)]
                G2,R2=tables(h,Y); full=(1<<len(Y))-1
                assert R2(full)==2*p
                assert G2(full)>=2*G(m|(3<<z))-2
                count[3]+=1
        for S in it.combinations(vs,3):
            if not all(ds[s][t]>=3 for s,t in it.combinations(S,2)) or not cofacial(g,S):continue
            M=[x for x in vs if all(ds[s][x]>=2 for s in S) and sum(ds[s][x]==2 for s in S)>=2]
            G,R=tables(g,M)
            for m in range(1,1<<len(M)):
                assert G(m)<=R(m)+1;count[4]+=1
    print('atlas [outerface, circular, linear, double, triple]:',count,flush=True)


def random_disk(seed=1145, trials=160):
    rng=random.Random(seed);total=0
    for _ in range(trials):
        n=rng.randrange(3,12); g=nx.cycle_graph(n);faces=[list(range(n))]
        for j in range(n):
            opts=[i for i,f in enumerate(faces) if len(f)>=4]
            if not opts or rng.random()<.30:break
            f=faces.pop(rng.choice(opts));a,b=sorted(rng.sample(range(len(f)),2))
            if b-a<=1 or b-a==len(f)-1:faces.append(f);continue
            g.add_edge(f[a],f[b]);faces += [f[a:b+1],f[b:]+f[:a+1]]
        for j,f in enumerate(faces):
            if rng.random()<.8:
                c=n+j;g.add_edges_from((c,x) for x in f if rng.random()<.8)
        for e in list(g.edges):
            if rng.random()<.2:g.remove_edge(*e)
        assert cofacial(g,list(range(n)))
        G,R=tables(g,range(n))
        for m in range(1,1<<n):
            assert G(m)<=2*R(m);total+=1
    print('random disks:',trials,total,flush=True)


def random_corridors(seed=31145,trials=300):
    rng=random.Random(seed);totals=[0,0]
    for _ in range(trials):
        k=rng.choice([2,3]);S=list(range(k));g=nx.Graph();g.add_nodes_from(S)
        pairs=list(it.combinations(S,2));arms={p:[(p,j) for j in range(rng.randrange(0,5))] for p in pairs};M=sum(arms.values(),[])
        z='triple' if k==3 and rng.random()<.35 else None
        if z is not None:M.append(z)
        g.add_nodes_from(M)
        for s in S:
            aa=[a for p,a in arms.items() if s in p];seq=aa[0][:]
            if z is not None:seq.append(z)
            if len(aa)==2:seq+=aa[1][::-1]
            blocks=[]
            for x in seq:
                if not blocks or rng.random()<.5:blocks.append([])
                blocks[-1].append(x)
            for j,b in enumerate(blocks):g.add_edges_from([(s,('leaf',s,j))]+[(('leaf',s,j),x) for x in b])
        for a,b in it.combinations(M,2):
            if rng.random()>.13:continue
            h=g.copy()
            if rng.random()<.5:h.add_edge(a,b)
            else:h.add_edges_from([(a,('pair',a,b)),(b,('pair',a,b))])
            if cofacial(h,S):g=h
        assert cofacial(g,S),(S,arms,z,g.edges)
        ds=dict(nx.all_pairs_shortest_path_length(g))
        assert all(ds[s].get(t,99)>=3 for s,t in it.combinations(S,2))
        G,R=tables(g,M)
        for m in range(1,1<<len(M)):
            assert G(m)<=R(m)+(k==3),(g.edges,M,m,G(m),R(m));totals[k-2]+=1
    print('random corridors:',trials,totals,flush=True)


def sharp():
    g=nx.cycle_graph(6);G,R=tables(g,[0,2,4]);assert (G(7),R(7))==(2,1)
    g=nx.Graph();g.add_edges_from([(0,'a'),(1,'b'),(2,'c'),('a','ab'),('a','ac'),('b','ab'),('b','bc'),('c','ac'),('c','bc')]);assert cofacial(g,[0,1,2]);G,R=tables(g,['ab','ac','bc']);assert (G(7),R(7))==(2,1)
    g=nx.Graph();M=[0,1,2]
    for j in range(3):g.add_edges_from([('s',('a',j)),(('a',j),j),(('a',j),(j+1)%3),('t',('b',j)),(('b',j),j)])
    assert nx.check_planarity(g)[0] and not cofacial(g,['s','t']);G,R=tables(g,M);assert (G(7),R(7))==(2,1)
    print('sharp examples passed',flush=True)


if __name__=='__main__':
    import sys
    for task in sys.argv[1:] or ['sharp','random_disk','random_corridors','atlas']:globals()[task]()
