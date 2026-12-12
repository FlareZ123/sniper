import networkx as nx
from collections import Counter, defaultdict
from pathlib import Path
import time

# Exact enumeration of literal, disjoint, nonempty server color classes.
def ds(G):
    n=len(G)
    A=[sum(1<<j for j in G[i]) for i in range(n)]
    full=(1<<n)-1
    U=[0]*(1<<n)
    for i in range(1,1<<n):
        x=i&-i
        U[i]=U[i^x]|A[x.bit_length()-1]
    best=n
    for a in range(1,1<<n):
        pa=a.bit_count()
        if pa+1>=best: continue
        must=full&~(a|U[a])
        other=full&~a
        rest=other^must
        b=rest
        while True:
            y=b|must
            if y and pa+y.bit_count()<best and (full&~(a|y))&~U[y]==0:
                best=pa+y.bit_count()
            if not b: break
            b=(b-1)&rest
    return best

def pair(g):
    return tuple(sorted((ds(g),ds(nx.complement(g)))))

def report(n, hist):
    maxprod=max(a*b for a,b in hist)
    count=sum(v for (a,b),v in hist.items() if a*b==maxprod)
    print("END",n,sum(hist.values()),maxprod,count,dict(sorted(hist.items())),flush=True)
    assert sum(hist.values())==EXPECTED[n][0]
    assert (maxprod,count)==EXPECTED[n][1:]

EXPECTED={
    2:(2,4,2),3:(4,6,4),4:(11,9,5),5:(34,12,12),
    6:(156,16,8),7:(1044,20,6),8:(12346,25,4),9:(274668,25,79)
}

if __name__=="__main__":
    atlas=nx.graph_atlas_g()
    for n in range(2,8):
        report(n,Counter(pair(g) for g in atlas if len(g)==n))
    prev=[g for g in atlas if len(g)==7]
    for n in [8,9]:
        start=time.time()
        buckets=defaultdict(list)
        hist=Counter()
        count=0
        for i,g0 in enumerate(prev):
            g=g0.copy()
            g.add_node(n-1)
            for mask in range(1<<(n-1)):
                g.remove_edges_from([(n-1,x) for x in list(g[n-1])])
                g.add_edges_from((n-1,x) for x in range(n-1) if mask>>x&1)
                key=(tuple(sorted(dict(g.degree()).values())),
                     nx.weisfeiler_lehman_graph_hash(g,iterations=n))
                if any(nx.is_isomorphic(g,old) for old in buckets[key]):
                    continue
                buckets[key].append(g.copy())
                count+=1
                hist[pair(g)]+=1
            if i%100==0:
                print("progress",n,i,len(prev),count,round(time.time()-start,1),flush=True)
        report(n,hist)
        prev=[g for bucket in buckets.values() for g in bucket]
        with open("ngatlas"+str(n)+".g6","wb") as f:
            for g in prev: f.write(nx.to_graph6_bytes(g,header=False))

# Recorded exact n=8 histogram:
# {(2,4):80,(2,5):252,(2,6):206,(2,7):54,(2,8):10,(3,3):99,
#  (3,4):5232,(3,5):2584,(3,6):262,(3,7):12,(4,4):3321,(4,5):230,(5,5):4}
# Recorded exact n=9 histogram:
# {(2,4):256,(2,5):1704,(2,6):1630,(2,7):432,(2,8):76,(2,9):10,
#  (3,3):306,(3,4):67250,(3,5):60190,(3,6):6492,(3,7):358,(3,8):12,
#  (4,4):121161,(4,5):14590,(4,6):122,(5,5):79}
