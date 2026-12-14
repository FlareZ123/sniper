"""Independent exact graph, local edge-cover and global maximal-matching checks."""
from itertools import combinations

Q = [(2,3),(3,4),(5,6),(6,7),(7,8),(8,5),(2,10),(5,10),(7,10),(4,11),(6,11),(8,11)]
Q0 = Q + [(3,9)]
shift = lambda E: [(u+12,v+12) for u,v in E]
Q1 = shift(Q0)
C = [(0,1),(0,9),(1,9),(12,13),(12,21),(13,21),(0,12),(1,13)]
O = [(0,1),(12,13),(0,12),(1,13)]
E = Q0+Q1+C
n = 24
A = [0]*n
for u,v in E:
    assert 0<=u<n and 0<=v<n and u!=v
    assert not A[u]>>v&1
    A[u]|=1<<v; A[v]|=1<<u
assert len(E)==34 and min(map(int.bit_count,A))==2 and max(map(int.bit_count,A))==3
seen=1
while True:
    old=seen
    for v in range(n):
        if seen>>v&1: seen|=A[v]
    if old==seen: break
assert seen==(1<<n)-1
S=[9,10,11,21,22,23]
seen=0
for v in S:
    N=A[v]|(1<<v)
    assert N.bit_count()==4 and not N&seen
    seen|=N
assert seen==(1<<n)-1
W=[(3,9),(5,10),(6,11),(7,8)]
M=W+shift(W)+[(0,12),(1,13)]
covered=0
for u,v in M:
    mask=(1<<u)|(1<<v)
    assert A[u]>>v&1 and not mask&covered
    covered|=mask
assert len(M)==10 and all(covered>>u&1 or covered>>v&1 for u,v in E)

def touch(a,b): return bool(set(a)&set(b))
counts=[]
for obligations,block,k in [(Q,Q0,3),(shift(Q),Q1,3),(O,C,1)]:
    assert all(a in E for a in obligations)
    assert all(not touch(a,b) or b in block for a in obligations for b in E)
    count=0
    for j in range(k+1):
        for seq in combinations(block,j):
            count+=1
            assert not all(any(touch(a,b) for b in seq) for a in obligations)
    counts.append(count)
assert counts==[378,378,9]

# U = undecided vertices; F = undecided vertices adjacent to previously
# exposed vertices, hence required to be matched. At each step expose one
# permitted vertex or match it to an undecided neighbor. Every matching
# with independent exposed set follows one of these branches.
nodes=0
def find(U,F,k):
    global nodes
    nodes+=1
    if not U: return []
    if k<0 or F.bit_count()>2*k: return None
    z=F or U; bit=z&-z; v=bit.bit_length()-1; R=U^bit
    if not F&bit:
        m=find(R,(F|A[v])&R,k)
        if m is not None: return m
    if k:
        W=A[v]&R
        while W:
            w=W&-W; W^=w; r=R^w
            m=find(r,F&r,k-1)
            if m is not None: return [(v,w.bit_length()-1)]+m
    return None
assert find((1<<n)-1,0,9) is None
print(f'PASS: n={n}, edges={len(E)}, Delta=3, delta=2, i=gamma=6, s=10; local subsets={counts}, full search nodes={nodes}')
