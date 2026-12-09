"""Exact integer certificate for the full-parity Q8 obstruction.
Run with ordinary Python 3 (standard library only)."""
from collections import defaultdict, deque
from itertools import combinations
N=256
EV=[v for v in range(N) if v.bit_count()%2==0]
OD=[v for v in range(N) if v.bit_count()%2==1]
NB=[{v^(1<<i) for i in range(8)} for v in range(N)]

# Edge-isoperimetric recurrence bounds the smaller side of a cheap cut.
e=[0,0]
for d in range(1,9):
    m=1<<(d-1)
    e=[max(e[a]+e[s-a]+min(a,s-a) for a in range(max(0,s-m),min(m,s)+1))
       for s in range(2*m+1)]
assert all(8*s-2*e[s]>=112 for s in range(36,129))

# An integer flow lower bounds every cut with source-side cube set C
# containing U, since the cut capacity is |delta(C)|+|C|.
def flow_for(U):
    source,sink=256,257
    g=[[] for _ in range(258)]
    def add(a,b,c):
        g[a].append([b,c,len(g[b])]);g[b].append([a,0,len(g[a])-1])
    for a in range(256):
        for b in sorted(NB[a]):add(a,b,1)
        add(a,sink,1)
    for a in sorted(U):add(source,a,1000)
    flow=0
    while True:
        level=[-1]*258;level[source]=0;q=deque([source])
        while q:
            a=q.popleft()
            for b,c,_ in g[a]:
                if c>0 and level[b]<0:level[b]=level[a]+1;q.append(b)
        if level[sink]<0:return flow
        p=[0]*258
        def dfs(a,f):
            if a==sink:return f
            while p[a]<len(g[a]):
                edge=g[a][p[a]];b,c,j=edge
                if c>0 and level[b]==level[a]+1:
                    w=dfs(b,min(f,c))
                    if w:
                        edge[1]-=w;g[b][j][1]+=w;return w
                p[a]+=1
            return 0
        while True:
            f=dfs(source,1000)
            if not f:break
            flow+=f

reps={}
for a,b in combinations(EV[1:],2):
    key=tuple(sorted((a.bit_count(),b.bit_count(),(a^b).bit_count())))
    reps.setdefault(key,(0,a,b))
assert len(reps)==10
for key,centers in sorted(reps.items()):
    U=set().union(*({v}|NB[v] for v in centers))
    f=flow_for(U)
    print('triple',key,'representative',centers,'flow',f)
    assert f>=147

# Remaining center blocks are singles or distance-two pairs; across
# distinct blocks the odd neighborhoods must be disjoint.
blocks=[(v,) for v in EV]+[(a,b) for a,b in combinations(EV,2) if (a^b).bit_count()==2]
S={b:set().union(*(NB[v] for v in b)) for b in blocks}
first=(0,3)
def pair_key(b):
    return min(tuple(sorted(sum(((x>>i)&1)<<k for k,x in enumerate((3,u,v)))
                            for i in range(8)))
               for z in [0,3]
               for u,v in [(b[0]^z,b[1]^z),(b[1]^z,b[0]^z)])
reps={}
for b in blocks:
    if len(b)==2 and not S[b]&S[first]:reps.setdefault(pair_key(b),b)
assert len(reps)==12

# Exact fractional cover of every remaining admissible block.
# D and Y are denominator and integer weights, grouped by the numbers
# of ones in the coordinate classes determined by the four fixed centers.
CERTS={
    (29,30):(5,[0,1,0,1,1,1,0,1,1,0,1,0,1,1,0,0,1,0,1,1]),
    (29,45):(76,[11,11,30,18,0,0,0,25,0,11,11,0,0,0,0,0,8,0,0,25,0,25,42,0,32,30,30,13,8,4,0,0,0,32,0,18,18,0,4,0,11,11,30,18,0,0,0,25,0,11,11,0]),
    (29,60):(2065,[340,452,287,0,0,446,0,0,263,0,690,0,706,435,443,0,464,257,0,0,694,458,437,0,0,0,300,308,0,675,325,0]),
    (29,125):(20,[4,8,0,0,0,0,0,0,4,0,1,4,0,8,8,8,6,0,8,0,0,0,0,0,4,8,0,0,0,0,0]),
    (60,92):(20,[8,0,0,0,0,0,0,0,6,0,0,0,8,0,8,8,1,8,0,0,0,0,8,0,0,0,4,0,4,4,4]),
    (60,125):(21,[0,0,0,6,0,0,10,0,6,6,0,0,0,0,0,0,6,6,6,6,0,0,0,0]),
    (60,252):(21,[0,0,2,1,0,6,5,3,6,0,0,1]),
    (125,126):(7,[0,0,2,0,0,2,0,0,2,2,0,0]),
    (125,189):(5,[2,0,0,0,0,0,0,0,0,2,2,2,2,0,2,0,0,0,0,2,0,0,0,0]),
    (125,252):(33,[0,0,0,4,8,10,2,0,8,10,0,0]),
    (252,255):(5,[0,2,0,0]),
}
assert set(reps.values())==set(CERTS)|{(60,63)}
for b,(D,Y) in CERTS.items():
    used=S[first]|S[b];remaining=set(OD)-used
    cols=defaultdict(list)
    for i in range(8):cols[tuple(x>>i&1 for x in (3,*b))].append(i)
    masks=[sum(1<<i for i in G) for G in sorted(cols.values())]
    def key(x):return tuple((x&m).bit_count() for m in masks)
    keys=sorted({key(x) for x in remaining})
    assert len(keys)==len(Y) and D>0 and all(y>=0 for y in Y)
    table=dict(zip(keys,Y));weights={x:table[key(x)] for x in remaining}
    for c in blocks:
        if S[c].isdisjoint(used):
            assert sum(weights[x] for x in S[c])>=len(c)*D
    total=sum(weights.values());assert total<13*D
    print('pair',b,'cover',total,'denominator',D)

# Exceptional orbit invariant; after fixing (0,3), every other pair
# must use the same direction 3 and distance 4 in the six free bits.
exc=(60,63)
for b in blocks:
    if len(b)==2 and S[b].isdisjoint(S[first]) and pair_key(b)==pair_key(exc):
        assert b[0]^b[1]==3
        assert (b[0]&252).bit_count()==4
# Four pair blocks exhaust the Plotkin bound in six bits. Their free
# base words are unique up to permutations: 0,60,204,240.
fixed=[(0,3),(60,63),(204,207),(240,243)]
used=set().union(*(S[b] for b in fixed));assert len(used)==56
compatible=[b for b in blocks if len(b)==1 and S[b].isdisjoint(used)]
covered=set().union(*(S[b] for b in compatible));assert len(covered)==64
print('four pairs: compatible singles',len(compatible),'covered odd vertices',len(covered))
witness=[(0,3),(60,63),(78,90),(101,113),(141,153),(166,178),(212,215),(232,235)]
assert sum(map(len,witness))==16
assert all(S[a].isdisjoint(S[b]) for a,b in combinations(witness,2))
print('PASS: full-parity egg-free maximum 144; restricted minimum hitting size 112')
