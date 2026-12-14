"""Independent Review B of A145 CLZ Q6-Q7. Python 3; networkx for the complete order<=7 atlas."""
from itertools import combinations
from collections import defaultdict, Counter
import networkx as nx

def make(n, edges):
    g=[0]*n
    for u,v in edges:
        assert 0<=u<v<n and not(g[u]>>v&1)
        g[u]|=1<<v;g[v]|=1<<u
    return tuple(g)

def add(g,u,v):
    q=list(g);q[u]|=1<<v;q[v]|=1<<u;return tuple(q)

def witness(g,k):
    # State (S,v) records a path with exact vertex set S and last vertex v.
    n=len(g); d=[a.bit_count() for a in g]
    allowed=[sum(1<<j for j in range(n) if (g[i]>>j&1) and d[j]>=d[i]) for i in range(n)]
    states={(1<<v,v):(v,) for v in range(n)}
    for t in range(1,k):
        nxt={}
        for (s,v),p in states.items():
            a=allowed[v]&~s
            while a:
                b=a&-a;a-=b;w=b.bit_length()-1
                nxt.setdefault((s|b,w),p+(w,))
        states=nxt
        if not states:return None
    return next(iter(states.values()),None)

def sat(g,k):
    if witness(g,k):return False
    return all(witness(add(g,u,v),k) for u,v in combinations(range(len(g)),2) if not(g[u]>>v&1))

G={4:(4,[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]),6:(6,[(0,1),(0,2),(1,3),(2,3),(2,4),(3,5),(4,5)]),7:(7,[(0,1),(0,5),(0,6),(1,2),(2,3),(2,6),(3,4),(4,5),(4,6)]),8:(8,[(0,3),(0,4),(0,5),(0,6),(1,3),(1,4),(1,5),(2,3),(2,6),(2,7),(3,7)]),9:(9,[(0,4),(0,5),(0,6),(1,2),(1,3),(1,6),(2,3),(2,7),(3,8),(4,5),(4,7),(5,8)]),11:(11,[(0,4),(0,5),(0,6),(1,4),(1,5),(1,6),(2,4),(2,7),(2,9),(3,4),(3,8),(3,10),(7,8),(9,10)]),'9star':(9,[(0,1),(0,2),(0,3),(0,4),(1,5),(1,7),(2,6),(2,8),(3,4),(5,6),(7,8)])}

def run():
    guards=0
    for name,(n,e) in G.items():
        g=make(n,e);assert sat(g,5),name
        guards+=n*(n-1)//2-len(e)
    for j in [4,6,7,8,9,11]:
        n,e=G[j]; g=make(n+6,G[6][1]+[(u+6,v+6) for u,v in e]);assert sat(g,5),j
        guards+=(n+6)*(n+5)//2-len(e)-7
    print('13 exact gadget/union saturation checks,',guards,'nonedge additions PASS')
    stats=defaultdict(Counter);mins={}
    for h in nx.graph_atlas_g():
        n=len(h)
        if n<1:continue
        es=sorted(tuple(sorted(e)) for e in h.edges)
        g=make(n,es)
        for k in range(5,n+1):
            if sat(g,k):
                e=len(es); stats[(n,k)][e]+=1;mins[n,k]=min(mins.get((n,k),e),e)
                assert 6*e>=7*n
                if k==5: assert (n==5 and e>=9) or (n>5 and (6*e-7*n==0 or 6*e-7*n>=5))
    print('Exact graph atlas n<=7:',dict(sorted(mins.items())))
    print('Saturation counts:',{k:dict(v) for k,v in sorted(stats.items())})
    assert mins[5,5]==9 and mins[6,5]==7 and mins[7,5]==9
    # Five 2-regular loop-permitted multigraphs on the three highs,
    # center 0 and cubic endpoints 1,2.
    patterns=[[(0,1),(1,2),(0,2)],[(0,0),(1,1),(2,2)]]
    patterns += [[(i,i)]+[tuple(x for x in range(3) if x!=i)]*2 for i in range(3)]
    passed=[]
    for m in patterns:
        e=[(0,1),(0,2)]; t=3
        for u,v in m:
            e += [(u,t),(v,t+1),(t,t+1)];t+=2
        g=make(9,e)
        if sat(g,5):passed.append(m)
    assert passed==[[(0,0),(1,2),(1,2)]]
    print('Exceptional uniqueness: five patterns, exactly the central loop and double endpoints pass')

if __name__=='__main__':run()
