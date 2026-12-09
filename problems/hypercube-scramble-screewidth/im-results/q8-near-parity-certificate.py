"""Integer proof certificate for Q8 with at most two missing vertices in one parity.
Run next to q8-parity-certificate.py, which proves the full-parity packing bound.
"""
from collections import deque
from itertools import combinations
N=256
EV={v for v in range(N) if v.bit_count()%2==0}
OD=sorted(set(range(N))-EV)
NB=[{v^(1<<i) for i in range(8)} for v in range(N)]

# Any smaller side of a cut of size <112 has <=35 vertices.
e=[0,0]
for d in range(1,9):
    m=1<<(d-1)
    e=[max(e[a]+e[s-a]+min(a,s-a) for a in range(max(0,s-m),min(m,s)+1))
       for s in range(2*m+1)]
assert all(8*s-2*e[s]>=112 for s in range(36,129))

# For a required set U, flow with capacities de on cube arcs and mu
# from vertices to sink gives de*delta(C)+mu*|C| >= flow for C containing U.
# Since delta(C) is even, flow>110*de+35*mu excludes a cheap side.
def excludes(U,mu,de):
    source,sink=N,N+1;need=110*de+35*mu+1
    g=[[] for _ in range(N+2)]
    def add(a,b,c):
        g[a].append([b,c,len(g[b])]);g[b].append([a,0,len(g[a])-1])
    for a in range(N):
        for b in sorted(NB[a]):add(a,b,de)
        add(a,sink,mu)
    for a in sorted(U):add(source,a,1000000)
    flow=0
    while flow<need:
        level=[-1]*(N+2);level[source]=0;q=deque([source])
        while q:
            a=q.popleft()
            for b,c,_ in g[a]:
                if c>0 and level[b]<0:level[b]=level[a]+1;q.append(b)
        if level[sink]<0:return False
        p=[0]*(N+2)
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
        while flow<need:
            f=dfs(source,need-flow)
            if not f:break
            flow+=f
    return True

def sig(T):
    return tuple(sorted(sum(((v>>i)&1)<<j for j,v in enumerate(T)) for i in range(8)))

def footprint(T,D):
    return set().union(*(NB[v] for v in T))-D

def admissible(T,D):
    U=set(T)|footprint(T,D)
    return not any(excludes(U,mu,de) for mu,de in ((1,1),(3,4),(1,2)))

# Triples not touching D are already excluded by the full-star argument;
# reproduce that small check here for independence of the flow step.
reps={}
for a,b in combinations(sorted(EV-{0}),2):
    reps.setdefault(tuple(sorted((a.bit_count(),b.bit_count(),(a^b).bit_count()))),(0,a,b))
assert len(reps)==10
assert all(not admissible(T,set()) for T in reps.values())

# Single missing vertex: translate it to 0; a touching odd center to 1.
reps={}
for a,b in combinations(OD[1:],2):reps.setdefault(sig((1,a,b)),(1,a,b))
assert len(reps)==77
assert all(not admissible(T,{0}) for T in reps.values())
print('one missing: all 77 anchored triple orbits excluded',flush=True)

# Two missing vertices: normalize to D={0,2^d-1}, and choose a first
# center touching 0 (translation by the second missing vertex swaps them).
# Coordinate permutations preserving the second missing vertex put that
# center at 1 or 2^d. Column signatures give exact orbit coverage.
counts={2:575,4:834,6:479,8:77}
exceptions={2:{(1,13,21),(4,7,13)},4:{(1,7,19)},6:set(),8:set()}
for d in (2,4,6,8):
    w=(1<<d)-1;D={0,w};reps={}
    for a in [1]+([1<<d] if d<8 else []):
        for b,c in combinations([v for v in OD if v!=a],2):
            T=(a,b,c);reps.setdefault(sig((w,*T)),T)
    assert len(reps)==counts[d]
    allowed={T for T in reps.values() if admissible(T,D)}
    assert allowed==exceptions[d]
    # Every remaining triple is a distance-two clique and touches both
    # missing vertices, with category multiplicities A=(0,0,3) or
    # B=(0,1,2), where category is the bitmask of missing neighbors.
    for T in allowed:
        assert all((a^b).bit_count()==2 for a,b in combinations(T,2))
        cat=sorted(sum((int(z in NB[v]))<<j for j,z in enumerate(sorted(D))) for v in T)
        assert cat in ([0,0,3],[0,1,2])
        if d==4:assert cat==[0,1,2]
        assert len(footprint(T,set()))==19
    print('two missing distance',d,'orbits',len(reps),'exceptions',sorted(allowed),flush=True)

# Only remaining >=145 case is 19 centers, two triple blocks of type A
# containing centers 1 and 2, and 6 pair blocks + 1 singleton, whose
# footprints partition the unused 92 opposite vertices. Exhaust the
# possible two triple blocks and every exact cover of the remainder.
D={0,3};remaining=EV-D;A=(1,13,21);FA=footprint(A,D);assert len(FA)==17
pairs=[(a,b) for a,b in combinations(OD,2) if (a^b).bit_count()==2]
blocks=[(v,) for v in OD]+pairs
F={b:footprint(b,D) for b in blocks}
count=0
for j in range(2,8):
    for k,l in combinations([i for i in range(2,8) if i!=j],2):
        B=(2,2|(1<<j)|(1<<k),2|(1<<j)|(1<<l));FB=footprint(B,D)
        if FA&FB:continue
        count+=1
        R=remaining-FA-FB;assert len(R)==92
        bs=[b for b in blocks if F[b]<=R and len(F[b])==(8 if len(b)==1 else 14)]
        cover={v:[b for b in bs if v in F[b]] for v in R}
        def dfs(R,s,p):
            if not R:return s==p==0
            v=min(R,key=lambda v:sum((len(b)==1 and s>0 or len(b)==2 and p>0) and F[b]<=R for b in cover[v]))
            for b in cover[v]:
                if not F[b]<=R or len(b)==1 and not s or len(b)==2 and not p:continue
                if dfs(R-F[b],s-(len(b)==1),p-(len(b)==2)):return True
            return False
        assert not dfs(R,1,6)
assert count==45
print('PASS: all 45 compatible exceptional triple-block pairs fail exact cover')
