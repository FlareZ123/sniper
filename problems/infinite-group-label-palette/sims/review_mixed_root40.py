"""Independent exact finite-state certificate for primitive cactus partitions.
All rows are integer masks; no external data, no random choices.
"""
from collections import defaultdict, deque, Counter
from functools import lru_cache
from itertools import product, combinations
from math import gcd

# A state is a target marker, projection, representative, and degree tag.
E=tuple(v for v in product(range(4),repeat=3) if sum(v)<=3)
H=tuple(product(range(3),range(-4,5),range(2)))
V={-1:E,0:H,1:H,2:H}
INDEX={i:{v:k for k,v in enumerate(vs)} for i,vs in V.items()}
def rem(i): return tuple(j for j in range(3) if j!=i)
def tag(n): return n if n<4 else 4+n%4
def representative(i,p):
    if i<0:return p
    j,k=rem(i); a,z,b=p; r=[0]*3
    r[i],r[j],r[k]=a,b,b-z
    return tuple(r)
TARGET=tuple((i,p,representative(i,p),sum(p) if i<0 else 4+sum(representative(i,p))%4) for i in V for p in V[i])
N=len(TARGET); assert N==182

def indices(mask):
    while mask:
        bit=mask&-mask;yield bit.bit_length()-1;mask^=bit

def bit(i,p):
    j=INDEX[i].get(p)
    return 0 if j is None else 1<<j

def proj(i,p):
    if i<0:return p
    j,k=rem(i);return p[i],p[j]-p[k],p[j]%2

def add(i,p,q,sgn=1):
    r=tuple(a+sgn*b for a,b in zip(p,q));return r if i<0 else (r[0],r[1],r[2]%2)

def compatible(A,B):
    i,p,r,h=A;j,q,s,k=B;v=tuple(a-b for a,b in zip(r,s))
    if i==j==-1:return gcd(*v)==1
    if i==-1:i=j
    if j==-1:j=i
    if i==j:
        a,b=rem(i);d=gcd(v[i],v[a]-v[b])
    else:d=abs(v[i]+v[j]-v[3-i-j])
    return d==1 or (d in (2,4,8) and any(x%2 for x in v))
ADJ=tuple(sum(1<<j for j,B in enumerate(TARGET) if compatible(A,B)) for A in TARGET)
assert all(((ADJ[i]>>j)&1)==((ADJ[j]>>i)&1) for i in range(N) for j in range(N))
CAP=tuple(sum(1<<k for k,q in enumerate(V[i]) if (all(x<=y for x,y in zip(q,p)) if i<0 else q[0]<=p[0])) for i,p,_,_ in TARGET)
LEAF=tuple(bit(i,(0,0,0)) for i,*_ in TARGET)
ports=tuple(p for length in range(3) for p in product(range(3),repeat=length))
PORT={}; PRE={}
for p in ports:
    z=tuple(p.count(j) for j in range(3))
    PORT[p]=tuple(bit(i,proj(i,z)) for i,*_ in TARGET)
    for h in range(8):
        PRE[h,p]=tuple(bit(i,add(i,q,proj(i,z),-1)) if t==tag(h+len(p)) else 0 for i,q,_,t in TARGET)
@lru_cache(None)
def mask_add(i,a,b):
    r=0
    for x in indices(a):
        for y in indices(b):r|=bit(i,add(i,V[i][x],V[i][y]))
    return r
@lru_cache(None)
def merge(F,G):return tuple(mask_add(i,a,b)&c for (i,*_),a,b,c in zip(TARGET,F,G,CAP))
@lru_cache(None)
def feasible(h,F,p):return sum(1<<j for j,(a,b) in enumerate(zip(F,PRE[h,p])) if a&b)
@lru_cache(None)
def bridge(h,F):
    masks=[feasible(h,F,(c,)) for c in range(3)]
    return tuple(CAP[j]&sum({PORT[c,][j] for c in range(3) if adj&masks[c]}) for j,adj in enumerate(ADJ))
# Distinct bits sum equals OR (deduplicated); zero harmless.
@lru_cache(None)
def transition(h,F,mixed=False):
    return tuple(sum((adj&feasible(h,F,(x,y)))<<(y*N) for y in range(3) if not mixed or x!=y) for x in range(3) for adj in ADJ)
@lru_cache(None)
def close(A,mixed=False):
    out=[]
    for j,adj in enumerate(ADJ):
        mask=0
        for x,y in product(range(3),repeat=2):
            if (not mixed or x!=y) and A[x*N+j]&(adj<<(y*N)):mask|=PORT[x,y][j]
        out.append(mask&CAP[j])
    return tuple(out)

# One cached image map per right relation, avoids caching all pair products.
IMAGES={}
def compose(A,B):
    memo=IMAGES.setdefault(B,{0:0});r=[]
    for a in A:
        if a not in memo:
            y=0
            for j in indices(a):y|=B[j]
            memo[a]=y
        r.append(memo[a])
    return tuple(r)

def sub(A,B):return all(a&b==a for a,b in zip(A,B))
def insert(L,F):
    if any(sub(G,F) for G in L):return False
    L[:]=[G for G in L if not sub(F,G)];L.append(F);return True

def root_closure(B):
    R=defaultdict(list,{(0,0):[LEAF]});q=deque([(0,0,LEAF)])
    while q:
        h,s,F=q.popleft()
        if F not in R[h,s]:continue
        for (e,t),gs in B.items():
            hp,sp=tag(h+e),min(2,s+t)
            for G in gs:
                M=merge(F,G)
                if sp==2:assert feasible(hp,M,()), ('failed accept',hp,sp)
                if insert(R[hp,sp],M):q.append((hp,sp,M))
    return R

def key(A):
    for a in A:
        if a:return TARGET[next(indices(a))%N][3]
    return -1

def walk_closure(T,old=()):
    W=defaultdict(list)
    for A in old:insert(W[key(A)],A)
    for A,B in product(T,repeat=2):
        H=compose(A,B);insert(W[key(H)],H)
    q=deque(A for L in W.values() for A in L);seen=set()
    while q:
        A=q.popleft()
        if A in seen:continue
        seen.add(A)
        if A not in W[key(A)]:continue
        for B in T:
            H=compose(A,B)
            if insert(W[key(H)],H):q.append(H)
    return [A for L in W.values() for A in L]

def verify(R,B,T,W):
    C=Counter()
    def contains(L,F):return any(sub(G,F) for G in L)
    assert contains(R[0,0],LEAF);C['leaf']+=1
    for (h,s),fs in R.items():
        for F in fs:
            if s==2:assert feasible(h,F,());C['accept']+=1
            assert contains(B[1,min(2,s+1)],bridge(h,F));C['bridge']+=1
            assert contains(T,transition(h,F));C['transition']+=1
            for (e,t),gs in B.items():
                for G in gs:
                    assert contains(R[tag(h+e),min(2,s+t)],merge(F,G));C['sum']+=1
    for A,B1 in product(T,repeat=2):assert contains(W,compose(A,B1));C['pair']+=1
    for A in W:
        assert contains(B[2,2],close(A));C['close']+=1
        for B1 in T:assert contains(W,compose(A,B1));C['extend']+=1
    print('PASS',dict(C),sum(C.values()),flush=True)

def discover():
    B={(1,1):[bridge(0,LEAF)]};W=[]
    for k in range(30):
        R=root_closure(B);B2=defaultdict(list);T=[]
        for (h,s),fs in R.items():
            for F in fs:
                insert(B2[1,min(2,s+1)],bridge(h,F));insert(T,transition(h,F))
        W=walk_closure(T,W)
        for A in W:insert(B2[2,2],close(A))
        for k,gs in B.items():
            for G in gs:insert(B2[k],G)
        print('discover',sum(map(len,R.values())),[(k,len(v)) for k,v in B2.items()],len(T),len(W),flush=True)
        if {k:set(v) for k,v in B.items()}=={k:set(v) for k,v in B2.items()}:return R,B2,T,W
        B=B2
    raise RuntimeError('no closure')

def mixed_certificate(B):
    from functools import reduce
    I=tuple(reduce(int.__and__,rs) for rs in zip(*B[2,2]))
    assert sum(m.bit_count() for m in I)==351
    for j,m in enumerate(I):
        M=E=0
        for x,y in product(range(3),repeat=2):
            if x!=y:M|=PORT[x,y][j]
            else:E|=PORT[x,y][j]
        assert m&~M==0 and m&E==0
    B2={(1,1):B[1,1],(1,2):B[1,2],(2,2):[I]}
    R=root_closure(B2);T=[]
    for (h,s),fs in R.items():
        for F in fs:insert(T,transition(h,F))
    W=walk_closure(T)
    assert (sum(map(len,R.values())),sum(map(len,B2.values())),len(T),len(W))==(24,3,17,198)
    verify(R,B2,T,W)
    return R,B2,T,W,I

def main():
    R,B,T,W=discover();assert (sum(map(len,R.values())),sum(map(len,B.values())),len(T),len(W))==(31,4,17,221)
    verify(R,B,T,W)
    R,B,T,W,I=mixed_certificate(B)
    return R,B,T,W,I

def marked_family(R):
    M=[]
    for (h,s),fs in R.items():
        for F in fs:insert(M,transition(h,F,True))
    return M

def marked_walk(T,W,M):
    U=defaultdict(list)
    def add(A,B):
        H=compose(A,B);insert(U[key(H)],H)
    for A,B in product(T,M):add(A,B);add(B,A)
    for A,B in product(W,M):add(A,B)
    q=deque(A for L in U.values() for A in L);seen=set()
    while q:
        A=q.popleft()
        if A in seen:continue
        seen.add(A)
        if A not in U[key(A)]:continue
        for B in T:
            H=compose(A,B)
            if insert(U[key(H)],H):q.append(H)
    return [A for L in U.values() for A in L]

# B0 and R0 use the verified one-attachment certificate.  B1/R1
# denote exactly one additional interior mark anywhere in the decoration.
def exceptional_roots(R0,B0,B1):
    R1=defaultdict(list);q=deque()
    def add(h,s,F,e,t,G):
        hp,sp=tag(h+e),min(2,s+t);M=merge(F,G)
        if sp==2 and not feasible(hp,M,()):
            raise RuntimeError(('root accept failure',hp,sp))
        if insert(R1[hp,sp],M):q.append((hp,sp,M))
    for (h,s),fs in R0.items():
        for F in fs:
            for (e,t),gs in B1.items():
                for G in gs:add(h,s,F,e,t,G)
    while q:
        h,s,F=q.popleft()
        if F not in R1[h,s]:continue
        for (e,t),gs in B0.items():
            for G in gs:add(h,s,F,e,t,G)
    return R1

def one_extra():
    R0,B0,T0,W0,I=main()
    M0=marked_family(R0);U0=marked_walk(T0,W0,M0)
    B1=defaultdict(list)
    for A in U0:insert(B1[2,2],close(A,True))
    print('initial B1',[(k,len(v)) for k,v in B1.items()],flush=True)
    for j in range(30):
        R1=exceptional_roots(R0,B0,B1);T1=[];B2=defaultdict(list,{k:list(v) for k,v in B1.items()})
        for (h,s),fs in R1.items():
            for F in fs:
                insert(B2[1,min(2,s+1)],bridge(h,F));insert(T1,transition(h,F))
        W1=marked_walk(T0,W0,T1)
        for A in W1:insert(B2[2,2],close(A,True))
        print(j,'R1',sum(map(len,R1.values())),'B1',[(k,len(v)) for k,v in B2.items()],'T1',len(T1),'W1',len(W1),flush=True)
        if {k:set(v) for k,v in B1.items()}=={k:set(v) for k,v in B2.items()}:
            # verify all exceptional rules independently
            C=Counter()
            def contains(L,F):return any(sub(G,F) for G in L)
            for (h,s),fs in R0.items():
                for F in fs:
                    assert contains(M0,transition(h,F,True));C['markedT']+=1
                    for (e,t),gs in B2.items():
                        for G in gs:assert contains(R1[tag(h+e),min(2,s+t)],merge(F,G));C['sum01']+=1
            for (h,s),fs in R1.items():
                for F in fs:
                    if s==2:assert feasible(h,F,());C['accept']+=1
                    assert contains(B2[1,min(2,s+1)],bridge(h,F));C['bridge']+=1
                    assert contains(T1,transition(h,F));C['transition']+=1
                    for (e,t),gs in B0.items():
                        for G in gs:assert contains(R1[tag(h+e),min(2,s+t)],merge(F,G));C['sum10']+=1
            for M,U in [(M0,U0),(T1,W1)]:
                for A,B in product(T0,M):
                    assert contains(U,compose(A,B));C['pair01']+=1
                    assert contains(U,compose(B,A));C['pair10']+=1
                for A,B in product(W0,M):assert contains(U,compose(A,B));C['append']+=1
                for A,B in product(U,T0):assert contains(U,compose(A,B));C['extend']+=1
                for A in U:assert contains(B2[2,2],close(A,True));C['close']+=1
            print('ONE EXTRA PASS',dict(C),sum(C.values()),flush=True);return R1,B2,T1,W1
        B1=B2
    raise RuntimeError('not stabilized')
# Edge sets of all non-tree connected simple cacti on <=5 vertices, up to
# isomorphism; see manuscript for classification. Cycle tuples oriented.
CASES=[('C3',3,[(0,1,2)],[]),('C3+leaf',4,[(0,1,2)],[(0,3)]),
       ('C4',4,[(0,1,2,3)],[]),('C3+2leaves_same',5,[(0,1,2)],[(0,3),(0,4)]),
       ('C3+2leaves_diff',5,[(0,1,2)],[(0,3),(1,4)]),
       ('C3+path2',5,[(0,1,2)],[(0,3),(3,4)]),
       ('C4+leaf',5,[(0,1,2,3)],[(0,4)]),('C5',5,[(0,1,2,3,4)],[]),
       ('C3+C3',5,[(0,1,2),(0,3,4)],[])]

def edge_list(cycles,bridges):
    return [tuple(sorted((C[j],C[(j+1)%len(C)]))) for C in cycles for j in range(len(C))]+[tuple(sorted(e)) for e in bridges]

def profiles(n,E,colors,k):
    p=[[0]*k for _ in range(n)]
    for (u,v),c in zip(E,colors):p[u][c]+=1;p[v][c]+=1
    return p

def robust(n,E,colors,k):
    p=profiles(n,E,colors,k)
    return all(gcd(*(a-b for a,b in zip(p[u],p[v])))==1 for u,v in E)

def mark_pairs(cycles,E,marks):
    pairs=[]
    for C,V in zip(cycles,marks):
        for v in V:
            j=C.index(v)
            pairs.append(tuple(E.index(tuple(sorted((v,w)))) for w in (C[j-1],C[(j+1)%len(C)])))
    return pairs

def good_marks(pairs,col):return all(col[a]!=col[b] for a,b in pairs)

def case(name,n,cycles,bridges):
    E=edge_list(cycles,bridges)
    assignments=[]
    for C in cycles:assignments.append(list(combinations(C,2)))
    good=[c for c in product(range(3),repeat=len(E)) if robust(n,E,c,3)]
    tested=0
    for marks in product(*assignments):
        # For two triangles this checks *all* pairs in both cycles,
        # even pairs that cannot occur for a common rooted attachment.
        ps=mark_pairs(cycles,E,marks)
        witness=next((c for c in good if good_marks(ps,c)),None)
        if witness is None:
            print('FAIL',name,marks);return False
        tested+=1
    print('PASS',name,'mark choices',tested,'robust colorings',len(good));return True

def check_small():
    assert all(case(*c) for c in CASES)
    C=[(0,1,2),(1,3,4,5)]; E=edge_list(C,[]); M=mark_pairs(C,E,[(0,2),(1,4)])
    assert not any(robust(6,E,c,3) and good_marks(M,c) for c in product(range(3),repeat=7))
    print('PASS 6-vertex obstruction')

if __name__=='__main__':
    one_extra()
    check_small()
