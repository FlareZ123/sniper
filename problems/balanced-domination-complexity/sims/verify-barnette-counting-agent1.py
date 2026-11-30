"""Exact certificate for the 32-vertex Barnette vertex-counting gadget.
Only Python standard library. Run with python3.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product, permutations
from math import prod

EDGES = [(0,1),(0,3),(0,26),(1,12),(1,25),(2,3),(2,6),(2,13),(3,7),
 (4,5),(4,9),(4,27),(5,15),(5,24),(6,7),(6,11),(7,8),(8,9),(8,11),
 (9,10),(10,11),(10,14),(12,16),(12,28),(13,19),(13,29),(14,18),
 (14,21),(15,17),(15,20),(16,17),(16,31),(17,23),(18,19),(18,22),
 (19,30),(20,21),(20,23),(21,22),(22,23),(24,25),(24,27),(25,26),
 (26,27),(28,29),(28,31),(29,30),(30,31)]
FACES = [[0,3,2,13,29,28,12,1],[0,26,27,4,9,8,7,3],[0,1,25,26],
 [1,12,16,17,15,5,24,25],[3,7,6,2],[26,25,24,27],[12,28,31,16],
 [2,6,11,10,14,18,19,13],[6,7,8,11],[13,19,30,29],[4,27,24,5],
 [4,5,15,20,21,14,10,9],[9,10,11,8],[15,17,23,20],[14,21,22,18],
 [16,31,30,19,18,22,23,17],[28,29,30,31],[21,20,23,22]]
GROUPS = [[0,6,9,24],[1,7,10,13,15,22,27,31],[3,4,11,25],
 [2,5,8,12,14,23,26,30],[16,18,20,29],[17,19,21,28]]
ROWS = [(-1,-1,-1,0),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(-1,0,-1,-1)]
N=32; PORTS=[1,3,26]; FREE=16

def rank(A):
    B = [list(map(Fraction,row)) for row in A]
    r=0
    for j in range(len(B[0])):
        p=next((i for i in range(r,len(B)) if B[i][j]),None)
        if p is None:continue
        B[r],B[p]=B[p],B[r]
        for i in range(r+1,len(B)):
            if B[i][j]:
                k=B[i][j]/B[r][j]
                for a in range(j,len(B[0])): B[i][a]-=k*B[r][a]
        r+=1
        if r==len(B):break
    return r

def connected(A,excluded=()):
    avail=set(A)-set(excluded)
    if not avail:return True
    queue=[next(iter(avail))];seen=set(queue)
    for v in queue:
        for u in A[v] & avail - seen:
            queue.append(u);seen.add(u)
    return seen==avail

def adjacency(n,E):
    A={i:set() for i in range(n)}
    for a,b in E:
        assert a!=b and b not in A[a];A[a].add(b);A[b].add(a)
    return A

def verify():
    A=adjacency(N,EDGES)
    assert len(EDGES)==48 and all(len(A[i])==3 for i in A)
    assert A[0]==set(PORTS)
    for k in range(3):
        for exc in combinations(range(N),k):assert connected(A,exc),exc
    darts=Counter();rotation=[{} for _ in A]
    for F in FACES:
        assert len(F)%2==0
        for i,b in enumerate(F):
            a,c=F[i-1],F[(i+1)%len(F)];darts[b,c]+=1
            assert a not in rotation[b];rotation[b][a]=c
    assert darts==Counter(EDGES+[(b,a) for a,b in EDGES])
    for i,R in enumerate(rotation):
        assert set(R)==set(R.values())==A[i]
        start=next(iter(R));j=start;vis=set()
        while j not in vis:vis.add(j);j=R[j]
        assert j==start and vis==A[i]
    assert N-len(EDGES)+len(FACES)==2
    color={0:0};queue=[0]
    for v in queue:
        for u in A[v]:
            if u not in color:color[u]=1-color[v];queue.append(u)
            else:assert color[u]!=color[v]
    assert len(color)==N
    R={v:row for S,row in zip(GROUPS,ROWS) for v in S}
    assert sum(map(len,GROUPS))==N and len(R)==N
    M=[[int(i==j or j in A[i]) for j in A] for i in A]
    assert rank(M)==28
    assert [R[i] for i in PORTS+[FREE]]==[(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)]
    assert all(sum(R[j][k] for j in A[i]|{i})==0 for i in A for k in range(4))
    weights={}
    for a,b,c in product((-1,0,1),repeat=3):
        if abs(a+b+c)>1:continue
        t=-a-b-c
        count=sum(all(sum(x*y for x,y in zip(row,(a,b,c,z))) in (-1,0,1) for row in R.values()) for z in (-1,0,1))
        assert count==3-abs(a+c)
        weights[t,a,b,c]=count
    assert len(weights)==19
    for labels,W in [((1,1,-1,-1),3**16),((1,-1,0,0),2**16*3**8),((0,0,0,0),3**24)]:
        assert prod(weights[p] for p in permutations(labels))==W
    print('PASS: Barnette embedding, 529 connectivity checks, rank 28, all 19 boundary fibers and symmetrized products')

def cube_expand(A,group,identity):
    """One simultaneous cube-minus-root substitution; trace original identities."""
    H={};gp={};ids={};port={}
    for v in A:
        N=[v]+sorted(A[v]);loc={}
        for j in range(4):
            for s in range(2):
                if j==0 and s==0:continue
                x=len(H);H[x]=set();loc[j,s]=x;gp[x]=group[v];ids[x]=identity[N[j]]
            if j:port[v,N[j]]=loc[j,1]
        for j in range(1,4):
            for k in range(4):
                if j!=k:
                    x,y=loc[j,0],loc[k,1];H[x].add(y);H[y].add(x)
    for v in A:
        for u in A[v]:
            x,y=port[v,u],port[u,v];H[x].add(y);H[y].add(x)
    return H,gp,ids

def verify_cube_expansion():
    A=adjacency(8,[(i,4+j) for i in range(4) for j in range(4) if i!=j])
    closed={v:A[v]|{v} for v in A};group={i:i for i in A};identity=group.copy()
    for depth in (1,2,3):
        A,group,identity=cube_expand(A,group,identity)
        assert len(A)==8*7**depth and all(len(A[v])==3 for v in A)
        assert all({identity[u] for u in A[v]|{v}}==closed[group[v]] for v in A)
        C=Counter((group[v],identity[v]) for v in A)
        for g in closed:
            for i in closed[g]:
                count=(7**depth+(3 if i==g else -1)*(-1)**depth)//4
                assert C[g,i]==count
    print('PASS: identity tracking through three simultaneous cube expansions')

if __name__=='__main__':
    verify();verify_cube_expansion()
