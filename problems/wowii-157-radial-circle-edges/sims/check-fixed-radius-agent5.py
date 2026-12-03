"""Diagnostic, not a proof: reproduce the fixed-radius WOWII 157 constructions."""
import itertools
import math
import networkx as nx

def q_of(m):
    q = 2
    while q*(q-1)//2 < m:
        q += 1
    return q

def capgraph(r,q,m):
    g=nx.path_graph(2*r-1)
    a=2*r-1
    B=list(range(a+1,a+q))
    g.add_edge(0,a)
    g.add_edges_from((2*r-2,b) for b in B)
    g.add_edges_from((a,b) for b in B)
    g.add_edges_from(list(itertools.combinations(B,2))[:m-(q-1)])
    return g

def twiggraph(r,p,q,m):
    g=nx.Graph()
    g.add_node(0)
    nn=1
    hubs=[]
    for j in ((0,0) if r==1 else (r-2,r-1)):
        cur=0
        for _ in range(j):
            g.add_edge(cur,nn)
            cur=nn
            nn+=1
        hubs.append(cur)
    a,b=hubs
    for _ in range(p):
        g.add_edge(a,nn)
        nn+=1
    H=list(range(nn,nn+q))
    g.add_edges_from((b,x) for x in H)
    g.add_edges_from(list(itertools.combinations(H,2))[:m])
    return g

def params(g):
    p=sum(d==1 for _,d in g.degree())
    D=dict(nx.all_pairs_shortest_path_length(g))
    r=min(max(d.values()) for d in D.values())
    m=max(g.subgraph([v for v in g if d[v]==r]).number_of_edges()
          for d in D.values() if max(d.values())==r)
    return r,p,m

def maxleaves(g):
    n=len(g)
    if n<=2:
        return 0 if n==1 else 2
    for k in range(1,n-1):
        for S in itertools.combinations(g,k):
            if (k==1 or nx.is_connected(g.subgraph(S))) and all(
                v in S or any(g.has_edge(v,u) for u in S) for v in g):
                return n-k
    return 2

def main():
    checks=exact=0
    for r in range(1,8):
        for m in range(1,80):
            q=q_of(m)
            for p in (0,1,2,5):
                g=capgraph(r,q,m) if p==0 else twiggraph(r,p,q,m)
                assert params(g)==(r,p,m)
                assert len(g)==(1+p+q if r==1 else 2*r-1+q if p==0 else 2*r-2+p+q)
                if len(g)<=13:
                    assert maxleaves(g)==p+q
                    exact+=1
                checks+=1
    print(f"{checks} parameter/order checks; {exact} exact leaf checks")
if __name__=="__main__":
    main()
