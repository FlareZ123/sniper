import itertools as it
import random
import networkx as nx
from fractions import Fraction as F

# Integer doubled virtual coordinates (T=2t, H=2h).
def ds(G): return dict(nx.all_pairs_shortest_path_length(G))
def norm(dist, x, S):
    z=dist[x][S[0]]
    return tuple(dist[x][s]-z for s in S[1:])
def drs(dist,S):
    S=tuple(S)
    return len(S)>0 and len({norm(dist,x,S) for x in dist})==len(dist)
def local_set(B,u,v,required,rng):
    d=ds(B);c=B.number_of_edges()-B.number_of_nodes()+1
    required=set(required)
    for k in range(c+3-len(required)):
        opts=list(it.combinations(set(B)-required,k));rng.shuffle(opts)
        for T in opts:
            S=required|set(T)
            if drs(d,S): return S
    raise AssertionError(('local D failed',list(B.edges),required))

def make_chain(parts,L):
    H=nx.Graph(); blocks=[];u=0;nextv=1;D=0;pos={0:0};owner={};data={}
    for base,a,b in parts:
        mp={a:u};
        for x in base:
            if x!=a: mp[x]=nextv;nextv+=1
        B=nx.relabel_nodes(base,mp); v=mp[b];d=ds(B);length=d[u][v];
        for x in B:
            T=2*D+d[u][x]-d[v][x]+length;h=d[u][x]+d[v][x]-length
            if x in data: assert data[x]==(T,h)
            data[x]=(T,h)
            if x not in (u,v):owner[x]=len(blocks)
        blocks.append((B,u,v,D,D+length));H.add_edges_from(B.edges);D+=length;pos[v]=2*D;u=v
    # L specified as excess over D
    L+=D;C=D+L;G=H.copy();ear={D:u,C:0}
    for i in range(D+1,C):ear[i]=nextv;nextv+=1;data[ear[i]]=(2*i,0)
    G.add_edges_from((ear[i],ear[i+1]) for i in range(D,C))
    return H,G,blocks,owner,data,ear,D,L,C

def construct(info,a,b,rng):
    H,G,blocks,owner,data,ear,D,L,C=info;K=F(C,2)
    def car(x):
        i=owner.get(x)
        return (i,blocks[i][3],blocks[i][4]) if i is not None else (None,data[x][0]//2,data[x][0]//2)
    A=car(a);B=car(b)
    if (A[1],A[2])>(B[1],B[2]):a,b=b,a;A,B=B,A
    marks={a,b};local={};t=lambda x:F(data[x][0],2)
    same=A[0] is not None and A[0]==B[0]
    for i,(J,u,v,l,r) in enumerate(blocks):
        c=J.number_of_edges()-len(J)+1
        if same and i==A[0]: S=local_set(J,u,v,{a,b},rng);R=S
        elif i==A[0]:S=local_set(J,u,v,{a,v},rng);R=S-{v}
        elif i==B[0]:S=local_set(J,u,v,{b,u},rng);R=S-{u}
        else:
            S=local_set(J,u,v,{u,v},rng);R=S-{u,v}
            if c and not R:R={rng.choice(list(set(J)-{u,v}))}
        local[i]=R;marks.update(R)
    grid=[F(z)-K for z in range(D,C+1) if 0<=F(z)-K<=D]
    if same:
        i,l,r=A;d=r-l;s=min(t(x)-l for x in local[i]);v=max(t(x)-l for x in local[i]);assert s<v
        g=min(t(x)-l for x in marks);h=max(t(x)-l for x in marks)
        low=max(d-v,g,0);high=min(d-s,h,d)
        if low<=high:m0=(low+high)/2
        elif h<d-v:m0=v
        else:assert g>d-s;m0=s
        m=min((m for m in grid if l<=m<=r),key=lambda m:abs(m-l-m0))
    else:
        l=A[2];r=B[1];assert l<=r
        opts=[m for m in grid if l<=m<=r]
        if opts:m=rng.choice([m for m in opts if 0<m<D] or opts)
        elif B[0] is not None:m=F(r)+F(1,2)
        else:assert A[0] is not None;m=F(l)-F(1,2)
    z=int(K+m);assert K+m==z and z in ear and D<=z<=C
    marks.add(ear[z]);c=G.number_of_edges()-len(G)+1
    assert len(marks)<=c+2
    return marks, (A,B,m,same)

def test(seed=20261214,trials=2500):
    rng=random.Random(seed);atlas=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7 and nx.is_biconnected(g) and g.number_of_edges()-len(g)+1<=5]
    ncases=nsame=nadj=nodd=nrep=0
    for _ in range(trials):
        parts=[]
        for k in range(rng.randrange(2,5)):
            if k and rng.randrange(3)==0:parts.append((nx.path_graph(2),0,1))
            base=rng.choice(atlas);u,v=rng.sample(list(base),2);parts.append((base,u,v))
        info=make_chain(parts,rng.randrange(1,5));H,G,blocks,owner,data,ear,D,L,C=info;dist=ds(G)
        for a,b in (rng.sample(list(H),2) for _ in range(12)):
            S,meta=construct(info,a,b,rng);A,B,m,same=meta
            ncases+=1;nsame+=same;nadj+=not same and A[2]==B[1];nodd+=C%2 and not same and A[2]==B[1];nrep+=not same and data[a][0]==data[b][0]
            if not drs(dist,S):
                seen={}
                for x in G:
                    sig=norm(dist,x,tuple(S))
                    if sig in seen:print('COLLISION',list(G.edges),a,b,S,meta,seen[sig],x,data.get(seen[sig]),data.get(x));break
                    seen[sig]=x
                raise AssertionError(meta)
    print(dict(cases=ncases,same=nsame,adjacent=nadj,odd_adjacent=nodd,repeated_virtual_gates=nrep))
if __name__=='__main__':test()
