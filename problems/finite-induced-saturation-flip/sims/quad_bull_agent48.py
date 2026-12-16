"""Independent exhaustive certificate for Q=K4 with two distinct pendant leaves."""
from itertools import combinations
N = 14
E = {(0,1),(0,2),(0,3),(0,6),(0,9),(0,10),(1,7),(1,9),(1,10),(1,12),(1,13),(2,3),(2,4),(2,5),(2,6),(2,7),(2,9),(3,5),(3,6),(3,8),(3,9),(3,10),(3,11),(3,12),(4,6),(4,7),(4,9),(4,10),(4,11),(4,12),(5,7),(5,12),(5,13),(6,8),(6,11),(7,9),(7,11),(7,12),(7,13),(8,9),(8,11),(8,12),(8,13),(9,10),(9,12),(10,11),(10,13),(11,13),(12,13)}
def edge(a,b,flip=None):
    p=tuple(sorted((a,b)))
    return (p in E) != (p == flip)
def neutral_vertices(S,flip=None):
    """Return neutral clique vertices if S induces K_(|S|-2) plus two leaves, else empty."""
    Nbr={u:{v for v in S if v!=u and edge(u,v,flip)} for u in S}
    leaves=[u for u in S if len(Nbr[u])==1]
    if len(leaves)!=2:return set()
    C=set(S)-set(leaves)
    if any(not C-{u} <= Nbr[u] for u in C):return set()
    L,R=(Nbr[u] for u in leaves)
    if not L<=C or not R<=C or L==R:return set()
    return C-L-R

def main():
    V=tuple(range(N))
    assert len(E)==49 and all(a<b and 0<=a<b<N for a,b in E)
    assert all(not neutral_vertices(S) for S in combinations(V,6))
    witnesses={}
    for a,b in combinations(V,2):
        p=(a,b)
        witness=next((tuple(sorted(p+T)) for T in combinations([v for v in V if v not in p],4) if neutral_vertices(p+T,p)),None)
        assert witness is not None,p
        witnesses[p]=witness
    centers={u for S in combinations(V,5) for u in neutral_vertices(S)}
    assert centers==set(V)
    print('PASS: 3003 six-sets Q-free, 91 pair toggles have Q witnesses, and all 14 vertices are neutral bull vertices.')
if __name__=='__main__':main()
