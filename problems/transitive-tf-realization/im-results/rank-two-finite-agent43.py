"""Exact finite certificates for the rank-two abelian TF classification.
Python standard library only; no graph-isomorphism package required.
"""
from itertools import product

def setup(ms):
    G = list(product(*[range(m) for m in ms]))
    idx = {g:i for i,g in enumerate(G)}
    N = len(G)
    add = [[idx[tuple((a+b)%m for a,b,m in zip(x,y,ms))]
            for y in G] for x in G]
    allowed = [i for i,x in enumerate(G)
               if any(m%2==0 and a%2 for m,a in zip(ms,x))]
    return G,idx,add,allowed

def affine_maps(ms):
    G,idx,add,_ = setup(ms)
    N = len(G)
    candidates = [[y for y in G if all((m*a)%k==0
                   for a,k in zip(y,ms))] for m in ms]
    maps = []
    for imgs in product(*candidates):
        perm = [idx[tuple(sum(x[i]*imgs[i][j]
                            for i in range(len(ms)))%ms[j]
                          for j in range(len(ms)))] for x in G]
        if len(set(perm)) == N and perm != list(range(N)):
            maps.extend(tuple(add[t][j] for j in perm)
                        for t in range(N))
    return maps

def negative(ms):
    G,_,_,allowed = setup(ms)
    maps = affine_maps(ms)
    count = 0
    for mask in range(1<<len(allowed)):
        S = {allowed[i] for i in range(len(allowed)) if mask>>i&1}
        assert any(all(f[j] in S for j in S) for f in maps), (ms,S)
        count += 1
    print(ms, "negative: all", count, "subsets have nonidentity affine symmetry;",
          len(maps), "candidate affine maps")

def positive(ms,coords,expected):
    G,idx,add,allowed = setup(ms)
    N = len(G)
    S = {idx[x] for x in coords}
    assert S <= set(allowed)
    A = [[] for _ in range(2*N)]
    for i in range(N):
        for j in range(N):
            if add[i][j] in S:
                A[i].append(N+j)
                A[N+j].append(i)
    # Sheet-preserving automorphisms fixing the distinguished first-sheet
    # root preserve every successive color partition.
    C = [0]*N+[1]*N
    C[0] = 2
    rounds = []
    while True:
        keys = [(C[i],tuple(sorted(C[j] for j in A[i])))
                for i in range(2*N)]
        colors = {}
        D = [colors.setdefault(k,len(colors)) for k in keys]
        rounds.append(len(colors))
        if len(colors)==2*N:
            break
        assert len(colors)>len(set(C)), (ms,"non-discrete stable partition")
        C = D
    assert rounds==expected, (ms,rounds)
    print(ms,"positive: rooted refinement",rounds)

if __name__=="__main__":
    for ms in [(2,2),(2,4),(4,4)]:
        negative(ms)
    positive((2,6),[(0,1),(0,5),(1,0),(1,1)],
             [4,6,12,19,23,24])
    positive((4,6),[(0,3),(1,0),(1,1),(1,3),(1,4),
                     (2,1),(2,3),(2,5),(3,0),(3,5)],
             [4,7,22,41,48])
    positive((6,6),[(0,3),(1,0),(1,1),(1,3),(1,4),
                     (2,1),(2,3),(2,5),(3,0),(3,5),
                     (5,0),(5,2),(5,3),(5,5)],
             [4,9,42,71,72])
