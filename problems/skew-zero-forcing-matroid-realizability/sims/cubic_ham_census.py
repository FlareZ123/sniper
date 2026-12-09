import sys, itertools, collections, networkx as nx
from cubic_planar_saturation_agent34 import edge, realizes, iso_insert, hamilton_cycles

def matchings(n):
    def go(mask,es):
        if not mask:
            yield tuple(es);return
        x=(mask&-mask).bit_length()-1
        m=mask^(1<<x)
        cand=m&~((1<<((x+1)%n))|(1<<((x-1)%n)))
        while cand:
            b=cand&-cand; cand^=b
            yield from go(m^b,es+[(x,b.bit_length()-1)])
    yield from go((1<<n)-1,[])

def canonical(n,p):
    z=tuple(sorted(p))
    for a in range(n):
        for s in (-1,1):
            v=tuple(sorted(edge((a+s*x)%n,(a+s*y)%n) for x,y in p))
            if v<z:return False
    return True

def bond_shores(g):
    n=len(g); allmask=(1<<n)-1
    adj=[sum(1<<j for j in g[i]) for i in range(n)]
    def valid(mask):
        bits=[i for i in range(n) if mask>>i&1]
        if len(bits)<3 or not all((adj[i]&mask).bit_count()>=2 for i in bits): return False
        sub=g.subgraph(bits)
        return nx.is_connected(sub) and not nx.has_bridges(sub)
    for x in range(1,1<<(n-1)):
        y=allmask^x
        if valid(x) and valid(y):yield x

def census(n):
    count=collections.Counter(); bygraph=collections.defaultdict(list); pos=[]; sat=[]
    for p in matchings(n):
        if not canonical(n,p):continue
        count['dihedral']+=1
        g=nx.cycle_graph(n);g.add_edges_from(p)
        if nx.node_connectivity(g)<3:continue
        count['3conn']+=1
        if nx.check_planarity(g)[0]:continue
        count['nonplanar']+=1
        bs=[];boundaries=[];used=set();ok=True
        for x in bond_shores(g):
            b=tuple(i for i in range(n) if ((x>>i)^(x>>((i+1)%n)))&1)
            if len(b)!=2 or used.intersection(b):ok=False;break
            used.update(b); boundaries.append(b)
        if not ok:continue
        count['saturation']+=1
        sat.append(p)
        if any(all(edge((a-i)%n,(a-j)%n) in p for i,j in boundaries) for a in range(n)):
            count['yes']+=1
            iso_insert(bygraph,g);pos.append((p,boundaries))
    print(n, count, 'isotypes',sum(len(v) for v in bygraph.values()),flush=True)
    print('positive witnesses',pos[:15],flush=True)
    print('saturation witnesses',sat[:15],flush=True)
if __name__=='__main__':
    for n in range(6,int(sys.argv[1])+1,2):census(n)
