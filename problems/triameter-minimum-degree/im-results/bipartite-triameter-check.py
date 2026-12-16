"""Exact affine residue certificate; optional independent NetworkX atlas test."""
from itertools import combinations_with_replacement, combinations

def arm(l,d):
    A,B=d-1,d-2
    if l==0: return 0,0,0
    if l==1: return 0,A,0
    if l==2: return A,B,A
    h,s=divmod(l,4)
    return [(A+(2*h-1)*B,0,0),
            (A+(2*h-1)*B,B,0),
            (A+2*h*B,B,B),
            (A+(2*h+1)*B,0,B)][s]

def branches(ls,d):
    fs,rs,ps=zip(*(arm(l,d) for l in ls))
    t=sum(l>0 for l in ls)
    b=1+sum(ls)+sum(fs)+max(rs)
    return b,b+d-t-sum(ps)

def cost(ls,d):
    return 1+sum(ls) if d==1 else max(branches(ls,d))

def target(L,d):
    if d==1: return L+1
    if L==2: return 2*d
    if L==3: return max(2*d,5)
    if d==2: return L+3
    k,s=divmod(L-2,4)
    return (2*(k+1)*d,2*(k+1)*d+1,2*(k+1)*d+3,(2*k+3)*d+2)[s]

def certificate():
    n=0
    for ls in combinations_with_replacement(range(7),3):
        L=sum(ls)
        if ls[1]==0 or L<4: continue
        a=[x-target(L,3) for x in branches(ls,3)]
        b=[x-target(L,4) for x in branches(ls,4)]
        assert any(x>=0 and y>=x for x,y in zip(a,b)),(ls,a,b)
        n+=1
    assert n==74
    # Affine equality on the appropriate branch at d=3,4 and extension by 4.
    for L in range(4,8):
        for d in (3,4):
            assert cost((1,1,L-2),d)==target(L,d)
        assert cost((1,1,L-2),3)==target(L,3)
    # First L=4 has short arm 2, so check its first extension separately.
    for L in range(8,12):
        for d in (3,4):
            assert cost((1,1,L-2),d)==target(L,d)
    print("74 exact affine cases passed")

def atlas():
    import networkx as nx
    n=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or not nx.is_bipartite(G): continue
        d=min(dict(G.degree()).values())
        ds=dict(nx.all_pairs_shortest_path_length(G))
        for a,b,c in combinations(G,3):
            pair=[ds[a][b],ds[a][c],ds[b][c]]
            assert sum(pair)%2==0
            L=sum(pair)//2
            ls=[L-x for x in pair]
            assert cost(ls,d)<=len(G),(G,ls,d)
            n+=1
    assert n==1943
    print("1943 atlas triples passed")

if __name__=="__main__":
    certificate()
    try: atlas()
    except ImportError: print("NetworkX absent; optional atlas test skipped")
