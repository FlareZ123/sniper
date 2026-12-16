"""Exact face-level diagnostics for the degree-five slit-gluing families."""
from collections import Counter, defaultdict
import networkx as nx


def mod(a):
    p, q = ('P',), ('Q',)
    u = lambda i: ('U', i % a)
    v = lambda i: ('V', i % a)
    f = []
    for i in range(a):
        f += [(p,u(i),u(i+1)), (u(i),v(i),v(i+1)),
              (u(i),v(i+1),u(i+1)), (q,v(i+1),v(i))]
    branch = [p,u(0),v(0),q]
    port = [u(1),u(2),u(3),v(4)] if a >= 5 else [v(1),v(2),v(3),u(3)]
    return f, branch, port


def rotations(f):
    links = defaultdict(dict)
    for x,y,z in f:
        for a,b,c in [(x,y,z),(y,z,x),(z,x,y)]:
            assert b not in links[a]
            links[a][b] = c
    for v,l in links.items():
        assert set(l)==set(l.values())
        x=next(iter(l)); seen=set()
        while x not in seen:
            seen.add(x);x=l[x]
        assert len(seen)==len(l)
    return links


def signature(f,path):
    l=rotations(f); sig=[]
    for i in range(1,len(path)-1):
        x, y = path[i-1], path[i+1]
        n=0
        while x!=y:
            x=l[path[i]][x];n+=1
            assert n<=len(l[path[i]])
        sig.append(n-1)
    return tuple(sig)


def cut(f,path,tag):
    l=rotations(f)
    for i,x in enumerate(path):
        for j,y in enumerate(path):
            assert ((y in l[x]) == (abs(i-j)==1))
    # Arc from previous to next in positive link orientation is R;
    # remaining incident faces are L. Cut endpoint is not split.
    right={}
    for i in range(1,len(path)-1):
        x, v, y = path[i-1:i+2]
        rr=set()
        while x!=y:
            rr.add(x);x=l[v][x]
        right[v]=rr
    def vv(v,nxt):
        if v==path[0]:return ('end',0)
        if v==path[-1]:return ('end',1)
        if v not in right:return (tag,v)
        r=(nxt in right[v]); i=path.index(v)
        return ('seam',i,r if tag=='A' else not r)
    faces=[(vv(a,b),vv(b,c),vv(c,a)) for a,b,c in f]
    return faces, lambda v:(tag,v)


def glue(f,p,g,q,newport):
    s,t=signature(f,p),signature(g,q)
    if s!=t:
        g=[(a,c,b) for a,b,c in g]
        assert signature(g,q)==s,(s,t)
    a,_=cut(f,p,'A'); b,embed=cut(g,q,'B')
    h=a+b
    # Relabel to flat integers so repeated gluing has linear-sized names.
    labels={v:i for i,v in enumerate(dict.fromkeys(v for face in h for v in face))}
    port=[labels[embed(v)] for v in newport]
    return [tuple(labels[v] for v in face) for face in h], port


def verify(f,want):
    l=rotations(f)
    undirected=Counter(frozenset((u,v)) for a,b,c in f for u,v in [(a,b),(b,c),(c,a)])
    directed=Counter((u,v) for a,b,c in f for u,v in [(a,b),(b,c),(c,a)])
    assert all(n==2 for n in undirected.values())
    assert all(n==1 and directed[v,u]==1 for (u,v),n in directed.items())
    assert all(len(s)==2 for s in undirected)
    assert len(l)-len(undirected)+len(f)==2
    assert Counter(map(len,l.values()))==want,(Counter(map(len,l.values())),want)
    g=nx.Graph();g.add_edges_from(tuple(e) for e in undirected)
    assert nx.is_connected(g) and nx.check_planarity(g)[0]


def test():
    trials=0
    for d in range(9,41):
        f,_,p=mod(5); want=Counter({5:12})
        for k in range(1,7):
            g,q,new=mod(d-5)
            f,p=glue(f,p,g,q,new)
            want[d]+=2;want[5]+=2*(d-6)
            verify(f,want); trials+=1
    f,_,p=mod(5);want=Counter({5:12})
    for d in [9,20,10,37,9,11,40,13,9,12,10,15]*3:
        g,q,new=mod(d-5); f,p=glue(f,p,g,q,new)
        want[d]+=2;want[5]+=2*(d-6)
        verify(f,want);trials+=1
    print(f'{trials} oriented slit-gluing triangulations, exact links/degrees/Euler/planarity PASS')

if __name__=='__main__':test()
