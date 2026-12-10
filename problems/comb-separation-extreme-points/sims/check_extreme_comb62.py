from itertools import combinations
from fractions import Fraction

def graph(n,root,ports,half,unit):
    edges=[(*e,1) for e in half]+[(*e,2) for e in unit]
    full=(1<<n)-1
    internal=[i for i,(u,v,w) in enumerate(edges) if root not in (u,v)]
    imask=sum(1<<i for i in internal)
    def crossing(s):
        return sum(1<<i for i,(u,v,w) in enumerate(edges) if ((s>>u)^(s>>v))&1)
    def weight(e):
        return sum(w for i,(u,v,w) in enumerate(edges) if e>>i&1)
    def cut(s): return weight(crossing(s))
    assert all(sum(w for u,v,w in edges if k in (u,v))==4 for k in range(n))
    assert min(map(cut,range(1,full)))==4
    tight=[s for s in range(1,full) if cut(s)==4]
    # Unordered domino halves; semicut is the edge mask between them.
    D=[]
    for a,b in combinations(tight,2):
        if a&b or (a|b) not in tight: continue
        e=crossing(a)&crossing(b)
        assert weight(e)==2
        D.append((a,b,a|b,e))
    def packings(ds,i=0,used=0,semis=0,chosen=()):
        yield used,semis,chosen
        for j in range(i,len(ds)):
            a,b,t,e=ds[j]
            if used&t==0:
                yield from packings(ds,j+1,used|t,semis|e,chosen+(j,))
    # For each packing, color by solving edge parity constraints on all vertices.
    # A required cut uniquely determines the coloring up to complement on a connected graph.
    def realize(es,semis):
        adj=[[] for _ in range(n)]
        for i in es:
            u,v,w=edges[i]; bit=semis>>i&1
            adj[u].append((v,bit));adj[v].append((u,bit))
        color=[None]*n
        roots=[]
        for k in range(n):
            if color[k] is not None: continue
            roots.append(k);color[k]=0;queue=[k]
            for u in queue:
                for v,b in adj[u]:
                    if color[v] is None:color[v]=color[u]^b;queue.append(v)
                    elif color[v]!=(color[u]^b):return None
        assert len(roots)==1+(root not in {u for i in es for u in edges[i][:2]})
        if color[root]:color=[v^1 for v in color]
        return sum(v<<i for i,v in enumerate(color))
    def aligned(h,ds,chosen):
        return all(((h&a==a and h&b==0) or (h&b==b and h&a==0)) for a,b,t,e in (ds[j] for j in chosen))
    pack=list(packings(D))
    feasible=[]
    for used,semis,chosen in pack:
        if len(chosen)<3 or len(chosen)%2==0:continue
        h=realize(range(len(edges)),semis)
        if h is not None and aligned(h,D,chosen):feasible.append((h,chosen))
    assert not feasible,feasible
    local=[d for d in D if not d[2]>>root&1]
    table={};local_witnesses={}
    for used,semis,chosen in packings(local):
        h=realize(internal,semis)
        if h is None or not aligned(h,local,chosen):continue
        for h in (h,h^(full^(1<<root))):
            key=''.join(str(h>>i&1) for i in ports)
            table.setdefault(key,set()).add(len(chosen))
            local_witnesses.setdefault((key,len(chosen)),[]).append((h,tuple((local[j][0].bit_count(),local[j][1].bit_count()) for j in chosen)))
    print(n, 'edges',len(edges),'tight',len(tight),'dominoes',len(D),'packings',len(pack),'odd >=3 packings',sum(len(p[2])>=3 and len(p[2])%2 for p in pack),'local',len(local))
    print('table',table,'witnesses',local_witnesses)
    assert all(any(all(s in ((1,1),(2,2)) for s in sizes) for h,sizes in witnesses) for witnesses in local_witnesses.values())
    # independent exact rank of all tight cuts (degrees are singleton cuts)
    M=[[Fraction(int(bool(crossing(s)>>i&1))) for i in range(len(edges))] for s in tight]
    rank=0
    for j in range(len(edges)):
        k=next((k for k in range(rank,len(M)) if M[k][j]),None)
        if k is None:continue
        M[rank],M[k]=M[k],M[rank];p=M[rank][j];M[rank]=[x/p for x in M[rank]]
        for k in range(rank+1,len(M)):
            p=M[k][j];M[k]=[x-p*y for x,y in zip(M[k],M[rank])]
        rank+=1
    print('rank',rank)
    return table, rank

R=graph(11,1,(0,2,3,4),[(0,1),(1,2),(2,3),(1,3),(1,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),(0,10)],[(2,6),(3,10),(5,9),(0,7),(4,8)])
L=graph(7,6,(0,5,2,3),[(0,1),(1,2),(3,4),(4,5),(0,6),(2,6),(3,6),(5,6)],[(0,3),(1,4),(2,5)])
assert R==({'0000':{0},'1111':{0},'0110':{2},'1001':{2}},17)
assert L[0]=={'0000':{0},'1111':{0},'1010':{3},'0101':{3},'1001':{1},'0110':{1}}
