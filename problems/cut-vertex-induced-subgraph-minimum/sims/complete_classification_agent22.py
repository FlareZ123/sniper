"""Exact diagnostics for complete-classification-agent22.md. Requires networkx.
Run from this directory; imports the earlier chain_cactus_agent22.py.
All inequalities in the manuscript are proved independently of this test.
"""
import itertools, random, math
import networkx as nx
from chain_cactus_agent22 import T, random_cactus, chain_value as F

def count_root(blocks,n,v):
    inc=[[] for _ in range(n)]
    for i,B in enumerate(blocks):
        for u in B: inc[u].append(i)
    def vert(u,parent):
        root=1; off=0
        for i in inc[u]:
            if i==parent: continue
            R,O=block(i,u); root*=R; off+=O
        return root,off
    def block(i,u):
        B=blocks[i]; k=len(B); pos=B.index(u); B=B[pos:]+B[:pos]
        w=[1]; off=0
        for z in B[1:]:
            R,O=vert(z,i); w.append(R); off+=O
        if k==2: return 1+w[1],off+w[1]
        rt=math.prod(w); tot=rt
        for j in range(k):
            z=1
            for l in range(1,k):
                z*=w[(j+l-1)%k]; tot+=z
                if j==0 or j+l>k: rt+=z
        return rt,off+tot-rt
    R,O=vert(v,-1)
    k=1+sum(len(b)>1 for u,b in enumerate(inc) if u!=v)
    return R+O,R,k

def canonical(n,c,a):
    g=nx.Graph(); g.add_nodes_from(range(c))
    g.add_edges_from((i,i+1) for i in range(c-1)); j=c
    for v,b in [(0,a),(c-1,n-c-a)]:
        u=list(range(j,j+b)); j+=b; g.add_nodes_from(u)
        if b<=2: g.add_edges_from((v,z) for z in u)
        else: g.add_edges_from(zip([v]+u,u+[v]))
    return g

def atlas():
    ng=nr=ne=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G): continue
        ng+=1; C=set(nx.articulation_points(G)); c=len(C); r=n-c
        N=0; R=[0]*n
        for k in range(1,n+1):
            for S in itertools.combinations(range(n),k):
                if nx.is_connected(G.subgraph(S)):
                    N+=1
                    for v in S: R[v]+=1
        if c:
            vals=[(F(c,r,a),a) for a in range(1,r//2+1)]
            opt=min(x[0] for x in vals); assert N>=opt
            if N==opt:
                ne+=1
                assert any(nx.is_isomorphic(G,canonical(n,c,a)) for z,a in vals if z==opt)
        else:
            assert N>=1+2*T(n-1) if n>=3 else N==3
        for v in G:
            k=1+len(C-{v}); q=n-k; rs=k+T(q); ns=T(k)+(k+1)*T(q)-(q==2)
            assert R[v]>=rs
            assert N+q*R[v]>=ns+q*rs
            nr+=1
    print('atlas graphs',ng,'roots',nr,'chain equality graphs',ne,flush=True)

def randomroots():
    rng=random.Random(2220261202)
    for _ in range(20000):
        n=rng.randrange(3,101); B=random_cactus(n,rng); v=rng.randrange(n)
        N,R,k=count_root(B,n,v); r=n-k; rs=k+T(r); ns=T(k)+(k+1)*T(r)-(r==2)
        assert R>=rs and N+r*R>=ns+r*rs
    print('rooted cactus PASS 20000',flush=True)

def lower(s,a,x):
    t=len(a); m=s+t; r=s+sum(a); c=t+sum(x)
    es=[1]+[0]*t
    for z in [T(ai)+xi for ai,xi in zip(a,x)]:
        for j in range(t,0,-1): es[j]+=es[j-1]*z
    L=1+2*T(m-1)
    for j in range(1,t+1):
        q,e=divmod(m-j,j)
        L+=(1+(j-e)*T(q)+e*T(q+1))*es[j]
    L+=sum(T(xi)+(xi+1)*T(ai)-(ai==2) for ai,xi in zip(a,x))
    return L,F(c,r,1)

def central():
    rng=random.Random(222); count=0; mn=None
    for _ in range(200000):
        t=rng.randrange(3,10); s=rng.randrange(0,100)
        a=[rng.randrange(1,20) for _ in range(t)]; r=s+sum(a)
        if any(T(ai)>=r-ai for ai in a): continue
        x=[rng.randrange(r-ai-T(ai)) for ai in a]
        L,H=lower(s,a,x); assert L>H; count+=1
        if mn is None or L-H<mn: mn=L-H
    print('random central',count,'min gap',mn,flush=True)
    count=0; mn=None
    for t in range(3,6):
        for s in range(12):
            for a0 in itertools.combinations(range(1,10+t),t):
                a=[a0[j]-j for j in range(t)]; r=s+sum(a)
                if any(T(ai)>=r-ai for ai in a): continue
                for x in itertools.product(*[(0,max(0,r-ai-T(ai)-1)) for ai in a]):
                    L,H=lower(s,a,x); assert L>H; count+=1
                    if mn is None or L-H<mn: mn=L-H
    print('small central box vertices',count,'min gap',mn,flush=True)
if __name__=='__main__':
    atlas(); randomroots(); central()
