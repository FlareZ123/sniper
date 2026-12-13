import collections
import networkx as nx

def cyl(rows):
    g=nx.Graph()
    for r in range(rows):
        for c in range(3):
            g.add_edge((r,c),(r,(c+1)%3))
            if r+1<rows:
                g.add_edge((r,c),(r+1,c))
                g.add_edge((r,c),(r+1,(c+1)%3))
    return g

def make(a,d,k):
    t=d-6
    if a==4:
        g=cyl(4*k+2)
        for r in range(1,4*k+1):
            if r%4 not in (2,3): continue
            for c in range(3):
                u,v=(r,c),(r,(c+1)%3)
                x,y=(r-1,c),(r+1,(c+1)%3)
                # Note: selected edge is from c to c+1; the cross neighbors
                # common to endpoints are x (previous row c), y (next c+1).
                if t:
                    assert all(g.has_edge(p,q) for p,q in [(u,v),(x,u),(x,v),(y,u),(y,v)])
                    g.remove_edge(u,v)
                    path=[u]+[('insert',r,c,i) for i in range(t)]+[v]
                    g.add_edges_from(zip(path,path[1:]))
                    for w in path[1:-1]:
                        g.add_edge(w,x);g.add_edge(w,y)
        target={d:12*k,4:6+6*k*t}
    else:
        g=cyl(2*k)
        if a==1:
            for v,deg in list(g.degree()):
                for i in range(d-deg):
                    g.add_edge(v,('leaf',v,i))
            target={d:6*k,1:6*k*t+12}
        else:
            for r in (0,2*k-1):
                for c in range(3):
                    w=('boundary',r,c)
                    g.add_edge((r,c),w);g.add_edge((r,(c+1)%3),w)
            for r in range(0,2*k,2):
                for c in range(3):
                    for i in range(t):
                        w=('pair',r,c,i)
                        g.add_edge((r,c),w);g.add_edge((r+1,c),w)
            target={d:6*k,2:3*k*t+6}
    return g,target

if __name__=='__main__':
    n=0
    for a in (1,2,4):
        for d in range(6,31):
            for k in range(1,7):
                g,want=make(a,d,k)
                assert collections.Counter(dict(g.degree()).values())==want,(a,d,k,collections.Counter(dict(g.degree()).values()),want)
                assert nx.check_planarity(g)[0],(a,d,k)
                n+=1
    print(f'{n} constructed graph profiles and planarity checks PASS')
