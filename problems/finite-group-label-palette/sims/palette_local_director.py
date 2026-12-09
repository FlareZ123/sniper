"""Independent exact full-K profiles and one literal low-cut example.
Run Python 3; networkx is required only for the example.
A36 proper profiles are not repeated.
"""
from itertools import product
from functools import lru_cache

SECTORS=[[0,0],[0,0,1],[0,0,1,1],[0,0,2,1,1],[0,0,2,1,1,1],
         [0,0,2,2,1,1,1],[0,0,0,2,2,1,1,1],[0,0,0,2,2,1,1,1,1],
         [0,0,0,0,2,2,1,1,1,1],[0,0,0,0,0,2,1,1,1,1,1],
         [0,0,0,0,0,2,1,1,1,1,1,1]]

def D(h,c,p,a,z):
    return c*(h-p)+a*max(h-z,0)+p*max(h-a-c,1-c)+(z-p)*max(h-a,0)

@lru_cache(None)
def lower(h,c,p,f,sec):
    # Enumerate the finite breakpoint interval, not just its endpoints.
    if sec==2:
        return min(D(h,c,p,a,p+f) for a in range(h+2))
    return min(D(h,c,p,f,z) for z in range(p,max(p,h)+2))

def check_full():
    bad=[]; count=0; minimum=0
    for h in range(1,12):
        for k in range(h+1):
            sec=SECTORS[h-1][k]; high=h-k if sec==1 else k
            for (cx,cy),hx,lx in product([(1,0),(0,1)],range(high+1),range(h-high+1)):
                hy=high-hx; ly=h-high-lx
                cp=(2*(cx-cy)+2*(hx-hy)-2*(lx-ly)) if sec==2 else (4 if sec==1 else 0)*(cx-cy)-4*(hx-hy)
                if cp>=-3: continue
                budget=(-4-cp)//2
                for fx in range(budget+1):
                    for fy in range(budget-fx+1):
                        if sec!=2 and fx+fy<h-1: continue
                        e0=cx*(hy+ly)+cy*(hx+lx)
                        L=lower(h,cx,hx+lx,fx,sec)+lower(h,cy,hy+ly,fy,sec)
                        C=cp+2*(fx+fy)
                        B=max(2*((L+1)//2),2*e0)+C
                        count+=1; minimum=min(minimum,B)
                        if B<=-4: bad.append((h,k,sec,cx,cy,hx,hy,lx,ly,fx,fy,B))
    assert bad==[(1,1,0,1,0,1,0,0,0,0,0,-4),
                 (7,4,2,0,1,0,4,0,3,0,0,-4),
                 (9,5,2,0,1,0,5,0,4,0,0,-4)]
    assert count==2243
    print('full K:',count,'profiles; minimum',minimum,'exceptions',bad)

def check_example():
    import networkx as nx
    G=nx.Graph(); G.add_edges_from(product(range(3),range(3,6)))
    for i in range(3):
        s=6+6*i
        G.add_edges_from(product(range(s,s+3),range(s+3,s+6)))
        G.add_edge(i,s); G.add_edge(i+3,s)
    H=nx.Graph(); H.add_nodes_from(G)
    H.add_edges_from((u,v) for u,v in G.edges if G.degree(u)%2==G.degree(v)%2)
    c=nx.bipartite.color(H)
    assert sum(c.values())%2==0 and sum(d//2 for _,d in G.degree)%2==1
    assert nx.edge_connectivity(G)==2 and nx.edge_connectivity(G.subgraph(range(6)))==3
    p={u:(c[u]-G.degree(u)//2)%2 for u in G}; p[0]^=1
    T=nx.bfs_tree(G,0); edge=lambda u,v:tuple(sorted((u,v)))
    non=[edge(u,v) for u,v in G.edges if edge(u,v) not in {edge(a,b) for a,b in T.edges}]
    for bits in product([0,1],repeat=len(non)):
        rem=p.copy(); red=set()
        for (u,v),b in zip(non,bits):
            if b: red.add((u,v)); rem[u]^=1; rem[v]^=1
        for v in reversed(list(T.nodes)[1:]):
            u=next(T.predecessors(v))
            if rem[v]: red.add(edge(u,v)); rem[u]^=1
        assert rem[0]==0
        W={u:(G.degree(u)+2*sum(edge(u,v) in red for v in G[u]))%8 for u in G}
        if all(W[u]!=W[v] for u,v in G.edges):
            print('literal example:',len(G),G.number_of_edges(),'edges, cut 2; red',sorted(red)); return
    raise AssertionError('no witness')

if __name__=='__main__':
    check_full(); check_example()
