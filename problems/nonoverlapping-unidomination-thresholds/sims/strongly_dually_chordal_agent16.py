import itertools as it
import networkx as nx
from chordal_full_cover_agent16 import brute,masks,split_graph,split_formula

def simple(g,v):
    nv=[set(g[w])|{w} for w in set(g[v])|{v}]
    return all(a<=b or b<=a for a,b in it.combinations(nv,2))

def strongly(g):
    h=g.copy()
    while h:
        v=next((v for v in h if simple(h,v)),None)
        if v is None:return False
        h.remove_node(v)
    return True

def nonoverlap(g):
    N=masks(g);n=len(g);best=0
    for s in range(1,1<<n):
        c=[(s&z).bit_count() for z in N]
        if max(c)<=1:best=max(best,sum(c))
    return best

def peo(h):
    h=h.copy(); out=[]
    while h:
        v=next((v for v in h if all(h.has_edge(x,y) for x,y in it.combinations(h[v],2))),None)
        if v is None:return None
        out.append(v);h.remove_node(v)
    return out

def dual_certificate(g):
    H=nx.power(g,2); order=peo(H)
    if order is None:return None
    N={v:set(g[v])|{v} for v in g};K={v:{v}|set(H[v])&set(order[i+1:]) for i,v in enumerate(order)}
    centers={v:next((c for c in g if K[v]<=N[c]),None) for v in order}
    if any(c is None for c in centers.values()):return None
    y={}; coverage={v:0 for v in g}
    for v in order:
        y[v]=max(0,len(N[v])-coverage[v])
        for w in K[v]:coverage[w]+=y[v]
    S=set()
    for v in reversed(order):
        if y[v] and not S.intersection(H[v]):S.add(v)
    z={v:0 for v in g}
    for v in order:z[centers[v]]+=y[v]
    f=sum(z.values())
    assert f==sum(len(N[v]) for v in S)==nonoverlap(g)
    assert all(sum(z[c] for c in N[v])>=len(N[v]) for v in g)
    assert all(not H.has_edge(v,w) for v,w in it.combinations(S,2))
    h=sum(z[v]>1 for v in g)
    if h: assert len(g)<=h*(f+1-h) and h<=f//2
    else:assert f>=len(g)
    return f

def cap_f(t):return 1 if t==1 else (t//2)*((t+1)//2+1)
def cap_u(t):return 1+t*t//4

def main():
    ns=nd=0; gap=[]; mins={}
    for g in nx.graph_atlas_g():
        if not g:continue
        g=nx.convert_node_labels_to_integers(g)
        f=dual_certificate(g)
        if f is not None:
            nd+=1;assert len(g)<=cap_f(f)
        if strongly(g):
            ns+=1;u=brute(g)
            assert len(g)<= (u+1)**2//4
            assert f is not None
            if len(g)>cap_u(u):gap.append((len(g),u,list(g.edges)))
            if nx.is_connected(g):mins[u]=max(mins.get(u,0),len(g))
    print('atlas strong, dual',ns,nd,'strong U capacity gaps',len(gap),gap[:10], 'connected maxima',mins)
    count=0
    for m in range(2,8):
        for h in range(1,8-m):
            for rows in it.product(range(1<<m),repeat=h):
                g=split_graph(m,h,rows)
                if strongly(g) and nx.is_connected(g):
                    u=split_formula(m,rows);q=u-m
                    assert h<=max((m-1)*q,1+m*(q-1)),(m,h,rows,u)
                    count+=1
    print('strong split presentations',count)
    for t in range(2,21):
        h=t//2;l=t-h
        g=split_graph(h*l,h,[sum(1<<(i*l+j) for j in range(l)) for i in range(h)])
        assert len(g)==cap_f(t) and strongly(g)
        if t>=4:
            m=t//2;q=t-m;rows=[0]+[1<<i for i in range(m) for j in range(q-1)]
            g=split_graph(m,len(rows),rows)
            assert strongly(g) and nx.is_connected(g) and len(g)==cap_u(t) and split_formula(m,rows)==t
    print('constructions up to t=20 OK')
if __name__=='__main__':main()
