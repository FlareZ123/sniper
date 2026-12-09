"""Exact universal joint-margin transfer for internally rooted theta blocks."""
from mixed_terminal67 import *

def path_families(T,W):
    L=[]
    for A in T+W: c.addmin(L,mask_planes(A))
    M=[]; n=N*N; bytecount=(n+7)//8
    for P in L:
        rows=[p.to_bytes(bytecount,'little') for p in P]
        M.append([sum(((r[i//8]>>(i%8))&1)<<j for j,r in enumerate(rows)) for i in range(n)])
    F=[]
    for i in range(n):
        u=sorted({A[i] for A in M},key=lambda x:x.bit_count());v=[]
        for m in u:
            if not any((s&m)==s for s in v):v.append(m)
        F.append(tuple(sorted(v)))
    return F


@lru_cache(maxsize=50000)
def reach(n,masks):
    if not masks:return 1
    shifts,_=pair_encoding(n)
    v=reach(n,masks[:-1]);out=0
    for i in c.bits(masks[-1]):out|=v<<shifts[i]
    return out

@lru_cache(maxsize=50000)
def joint_raw(n,fam):
    """All (x,y) realizable for EVERY list of n masks from fam."""
    if n==0:return (1,)
    if not fam or fam==(0,):return (0,)*len(margins(n))
    _,P=pair_encoding(n); v=None
    # Homogeneous masks first, often already zero. Then mixed cases.
    for m in fam:
        a=reach(n,(m,)*n);v=a if v is None else v&a
        if not v:return (0,)*len(P)
    for ms in combinations_with_replacement(fam,n):
        if ms[0]==ms[-1]:continue
        v &= reach(n,ms)
        if not v:return (0,)*len(P)
    return tuple(sum(1<<j for j,b in enumerate(row) if v&b) for row in P)

# Independent permutations of endpoint colors preserve the margin problem.

MASK_MAP=tuple(tuple(sum(1<<(3*a[i//3]+b[i%3]) for i in c.bits(m)) for m in range(512)) for a,b in SYMS)
@lru_cache(None)
def canonical(fam):
    return min((tuple(sorted(M[m] for m in fam)),j) for j,M in enumerate(MASK_MAP))

@lru_cache(maxsize=50000)
def joint(n,fam):
    cf,j=canonical(fam);a,b=SYMS[j];x,y=margin_perm(n,a),margin_perm(n,b)
    R=joint_raw(n,cf)
    return tuple(sum(1<<t for t,k in enumerate(y) if R[i]>>k&1) for i in x)

@lru_cache(None)
def pump_ok(i,j,fam):
    if i<0 or j<0 or i>2 or j>2:return False
    a,b=[x for x in range(3) if x!=i];x,y=[x for x in range(3) if x!=j]
    g=(1<<(3*a+x))|(1<<(3*b+y));h=(1<<(3*a+y))|(1<<(3*b+x))
    return all(m&g==g or m&h==h for m in fam)

@lru_cache(None)
def packer(l):
    # Project each nonempty lane (p,m) to bit p. All operations OR-linear.
    power=1<<(N-1).bit_length();lane=sum(1<<(l*i) for i in range(power))
    even=[sum(((1<<(1<<j))-1)<<(2*l*(1<<j)*i) for i in range(power//(2*(1<<j)))) for j in range(power.bit_length()-1)]
    def pack(v):
        a=v;k=1
        while 2*k<=l:a|=a>>k;k*=2
        if k<l:a|=a>>(l-k)
        v=a&lane
        for j,e in enumerate(even):
            k=1<<j;v=(v&e)|((v&(e<<(l*k)))>>((l-1)*k))
        return v
    assert pack(0)==0
    assert all(pack(1<<i)==1<<(i//l) for i in range(l*N))
    return pack

def build_K(F,n,direct,pump):
    M=margins(n);l=len(M);K=[0]*(N*l)
    for p,q in product(range(N),repeat=2):
        if direct and not (c.ADJ[p]>>q)&1:continue
        fam=F[p*N+q]
        if pump and not pump_ok(c.TGT[p][1],c.TGT[q][1],fam):continue
        for a,b in enumerate(joint(n,fam)):K[p*l+a]|=b<<(q*l)
    return K


def internal_tables(R,F,n,direct,pump):
    rr=[(h,s,A) for (h,s),As in R.items() for A in As];nr=len(rr)
    M=margins(n);l=len(M);K=build_K(F,n,direct,pump)
    @lru_cache(maxsize=200000)
    def image(v):
        o=0
        for i in c.bits(v):o|=K[i]
        return o
    zs=list(range(3)) if direct else [None]
    C=[[[0]*nr for _ in range(3)] for _ in zs]
    for j,(h,s,A) in enumerate(rr):
        for p,(d,i,q,_) in enumerate(c.TGT):
            if not matchdeg(c.adddeg(h,n+1+direct),d):continue
            for a,zid,k in product(range(3),range(len(zs)),range(l)):
                w=c.plus(c.E[a],M[k]);z=zs[zid]
                if z is not None:w=c.plus(w,c.E[z])
                if A[p]&c.bit(i,c.valsub(i,q,c.proj(i,w))):C[zid][a][j]|=1<<(l*p+k)
    D=[sum(((1<<l)-1)<<(l*p) for p in c.bits(row)) for row in c.ADJ]
    S=[[[[image(C[z][a][f]&D[r]) for r in range(N)] for a in range(3)] for z in range(len(zs))] for f in range(nr)]
    ppack=lru_cache(maxsize=100000)(packer(l))
    for f,g in product(range(nr),repeat=2):
        A=[]
        for a in range(3):
            for r in range(N):
                row=0
                for b in range(3):
                    v=0
                    for z in range(len(zs)):v|=S[f][z][a][r]&C[z][b][g]
                    row|=ppack(v)<<(b*N)
                A.append(row)
        yield tuple(A)

def antichain(tables):
    groups=defaultdict(list)
    for A in tables:c.addmin(groups[c.walk_end(A)],A)
    return [A for L in groups.values() for A in L]

def two_sided_walks(T,J):
    groups=defaultdict(list)
    for A in J:c.addmin(groups[c.walk_end(A)],A)
    Q=deque((d,A) for d,L in groups.items() for A in L);seen=set()
    while Q:
        d,A=Q.popleft()
        if A in seen:continue
        seen.add(A)
        if A not in groups[d]:continue
        for B in T:
            for C in (c.comp(A,B),c.comp(B,A)):
                e=c.walk_end(C)
                if c.addmin(groups[e],C):Q.append((e,C))
    return [A for L in groups.values() for A in L]

