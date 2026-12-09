import sympy as sp, itertools, collections, networkx as nx, time

def rank_mod(rows,p):
    if not rows:return 0
    if not p:return sp.Matrix(rows).rank()
    mat=[list(map(lambda x:int(x)%p,r)) for r in rows]
    nr,nc=len(mat),len(mat[0]);i=0
    for j in range(nc):
        q=next((k for k in range(i,nr) if mat[k][j]),None)
        if q is None:continue
        mat[i],mat[q]=mat[q],mat[i];iv=pow(mat[i][j],-1,p)
        for k in range(i+1,nr):
            v=mat[k][j]*iv%p
            if v:mat[k][j:]=[(a-v*b)%p for a,b in zip(mat[k][j:],mat[i][j:])]
        i+=1
        if i==nr:break
    return i

def first_chart(G,a,p=0,detail=False):
    n=len(G);q={};vars=[];weights=[]
    for i,w in enumerate(a):
        q[i]=[]
        for j in range(w):
            z=sp.Symbol(f'q{i}_{j}');q[i].append(z);vars.append(z);weights.append(w-j)
    polys=[]
    for i,j in G.edges:
        x=q[i]+[1];y=q[j]+[1]
        for d in range(2):
            poly=sum(x[h]*y[d-h] for h in range(d+1) if h<len(x) and d-h<len(y))
            if poly:polys.append(poly)
    if not vars:return not any(polys)
    if not polys:return False
    gb=sp.groebner(polys,*vars,order='grevlex',domain=sp.QQ if not p else sp.GF(p))
    lm=[tuple(poly.LM(order=gb.order).exponents) for poly in gb.polys]
    N=len(vars)
    if any(not any(m) for m in lm):return False
    def standard(m):return not any(all(x<=y for x,y in zip(g,m)) for g in lm)
    caps=[max(m[i] for m in lm)-1 for i in range(N)]
    if min(caps)<0:return False
    # initial monomial socle corners by enumerating Cartesian product of possible exponents (each requires generator with g_i=m_i+1)
    possible=[sorted(set(m[i]-1 for m in lm if m[i])) for i in range(N)]
    ds=set()
    for m in itertools.product(*possible):
        if not standard(m):continue
        if all(not standard(m[:i]+(m[i]+1,)+m[i+1:]) for i in range(N)):
            ds.add(sum(x*y for x,y in zip(weights,m)))
    if not ds:return False
    def monoms(d,i=0):
        if i==N:
            if d==0:yield ()
            return
        for x in range(d//weights[i]+1):
            for tail in monoms(d-x*weights[i],i+1):
                yield (x,)+tail
    for d in sorted(ds):
        ms=[m for m in monoms(d) if standard(m)]
        # build stacked normal form multiplication map columns, compute rank
        rowdict={};rows=[]
        for j,m in enumerate(ms):
            mon=sp.prod(x**a for x,a in zip(vars,m))
            for i,v in enumerate(vars):
                _,rem=gb.reduce(mon*v)
                if not rem:continue
                for ex,c in sp.Poly(rem,*vars,domain=gb.domain).terms():
                    key=(i,ex)
                    if key not in rowdict:
                        rowdict[key]=len(rows);rows.append([0]*len(ms))
                    rows[rowdict[key]][j]=c
        if rank_mod(rows,p)<len(ms):return (True,d,len(ms)) if detail else True
    return False

if __name__=='__main__':
 for G in nx.graph_atlas_g():
    if len(G)<2 or len(G)>5 or not nx.is_connected(G):continue
    for p in (0,2):
        a=(2,)*len(G)
        z=first_chart(G,a,p,True)
        if z:print('full embedded',len(G),list(G.edges),p,z,flush=True)
 print('done full')

def formula(G,a,p=0):
    n=len(G)
    if any(a[u]+a[v]<2 for u,v in G.edges):return False
    Z={i for i in G if a[i]==0}
    F={j for i in Z for j in G[i]}
    rem=set(G)-Z-F
    U={i for i in rem if a[i]==1};W=rem-U
    GU=G.subgraph(U)
    comps=list(nx.connected_components(GU));idx={v:i for i,C in enumerate(comps) for v in C}
    if any(len(C)==1 for C in comps):return False
    act=[p==2 or nx.is_bipartite(GU.subgraph(C)) for C in comps]
    for w in W:
        touch={idx[v] for v in G[w] if v in U};t=sum(act[i] for i in touch)
        if t>=2:continue
        if t==1 and p!=2:
            D={w}.union(*(comps[i] for i in touch))
            if not nx.is_bipartite(G.subgraph(D)):continue
        return False
    return True

if __name__=='__main__':
 start=time.time();total=emb=0
 for G in nx.graph_atlas_g():
    if len(G)>5:break
    if not len(G):continue
    for a in itertools.product(range(3),repeat=len(G)):
        if any(a[u]+a[v]<2 for u,v in G.edges):continue
        for p in (0,2,3):
            c=bool(first_chart(G,a,p));f=formula(G,a,p)
            if c!=f:raise AssertionError((list(G.edges),a,p,c,f))
            total+=1
            if f and any(a[i]>0 and not any(a[i]+a[j]==2 for j in G[i]) for i in G):emb+=1
    if total%1000<100:print('checked',total,'emb',emb,'sec',time.time()-start,flush=True)
 print('PASS',total,'embedded',emb,'seconds',time.time()-start)
