# Python 3; exact integer counts. Optional networkx for literal checks.
import random, math
from itertools import combinations

def T(a): return a*(a+1)//2
def A(a): return T(a)+1
def D(a): return T(a)-(a==2)
def chain_value(c,r,a):
    b=r-a
    return T(c-2)+(c-1)*(A(a)+A(b))+A(a)*A(b)+D(a)+D(b)
def chain_min(c,r):
    return min((chain_value(c,r,a),a) for a in range(1,r//2+1))

def cactus_count(blocks,n):
    inc=[[] for _ in range(n)]
    for i,B in enumerate(blocks):
        for v in B: inc[v].append(i)
    def vert(v,parent):
        root=1; off=0
        for i in inc[v]:
            if i==parent: continue
            R,O=block(i,v); root*=R; off+=O
        return root,off
    def block(i,v):
        B=blocks[i]; k=len(B); pos=B.index(v); B=B[pos:]+B[:pos]
        w=[1]; off=0
        for u in B[1:]:
            R,O=vert(u,i); w.append(R); off+=O
        if k==2: return 1+w[1],off+w[1]
        rt=math.prod(w); tot=rt
        for j in range(k):
            z=1
            for l in range(1,k):
                z*=w[(j+l-1)%k]; tot+=z
                if j==0 or j+l>k: rt+=z
        return rt,off+tot-rt
    R,O=vert(0,-1)
    return R+O,sum(len(b)>1 for b in inc)

def random_cactus(n,rng):
    blocks=[]; nextv=1
    while nextv<n:
        m=min(n-nextv,rng.choices([1,2,3,4,5,6,7,8,9],[8,5,3,2,2,1,1,1,1])[0])
        mode=rng.randrange(4)
        if mode==0: v=nextv-1
        elif mode==1: v=max(0,nextv-1-rng.randrange(min(5,nextv)))
        else: v=rng.randrange(nextv)
        blocks.append([v]+list(range(nextv,nextv+m))); nextv+=m
    return blocks

def scan(num=100000):
    rng=random.Random(2220261202); ok=0
    for _ in range(num):
        n=rng.randrange(5,101); B=random_cactus(n,rng); val,c=cactus_count(B,n); r=n-c
        if c<2: continue
        target,a=chain_min(c,r)
        assert val>=target,(n,c,val,target,a,B)
        ok+=1
    print("seeded cactus comparisons PASS",ok)
    assert num!=100000 or ok==96104

def literal():
    import networkx as nx
    def count(G):
        return sum(nx.is_connected(G.subgraph(S)) for k in range(1,len(G)+1) for S in combinations(G,k))
    def canonical(c,r,a):
        G=nx.path_graph(c)
        for v,m in [(0,a),(c-1,r-a)]:
            x=list(range(len(G),len(G)+m)); G.add_nodes_from(x)
            if m<=2: G.add_edges_from((v,u) for u in x)
            else: G.add_edges_from(zip([v]+x,x+[v]))
        return G
    checked=eligible=equal=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G): continue
        C=set(nx.articulation_points(G)); c=len(C); r=len(G)-c
        if c<3: continue
        val=count(G); target,_=chain_min(c,r); checked+=1
        assert val>=target
        if any(len(C&b)>2 for b in nx.biconnected_components(G)): continue
        eligible+=1
        if val==target:
            assert any(nx.is_isomorphic(G,canonical(c,r,a)) for a in range(1,r//2+1) if chain_value(c,r,a)==target)
            equal+=1
    assert (checked,eligible,equal)==(47,39,6)
    print("atlas c>=3",checked,"no branching block",eligible,"equal canonical",equal)
    chainchecks=0
    for c in range(2,8):
        for r in range(2,9):
            if c+r>13: continue
            for a in range(1,r//2+1):
                G=canonical(c,r,a)
                assert len(set(nx.articulation_points(G)))==c
                assert count(G)==chain_value(c,r,a)
                chainchecks+=1
    assert chainchecks==85
    print("chain literal checks",chainchecks)
    rng=random.Random(22)
    for i in range(500):
        n=rng.randrange(3,10); B=random_cactus(n,rng); G=nx.Graph(); G.add_nodes_from(range(n))
        for b in B: G.add_edges_from(zip(b,b[1:]+b[:1]))
        assert cactus_count(B,n)==(count(G),len(set(nx.articulation_points(G))))
    print("500 cactus DP brute checks PASS")

if __name__=="__main__":
    scan()
    literal()
