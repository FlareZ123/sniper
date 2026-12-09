"""Exact GF(16) direction census for the two nonconstant half-size projections.
Python 3 only. Optional --cover FILE produces both exact-cover instances.
All arithmetic exact; no MILP solver or floating point.
"""
from collections import Counter
from itertools import combinations
import sys
q=16; m=8

def mul(a,b):
    r=0
    while b:
        if b&1:r^=a
        b>>=1; a<<=1
        if a&q:a^=19
    return r
M=[[mul(a,b) for b in range(q)] for a in range(q)]
sq=[M[x][x] for x in range(q)]
inv=[0]+[next(y for y in range(1,q) if M[x][y]==1) for x in range(1,q)]
def trace(x):
    r=0
    for _ in range(4):r^=x;x=sq[x]
    assert r in (0,1)
    return r
T=list(map(trace,range(q)))
P=[[1]*q]
for j in range(1,q):P.append([M[P[-1][x]][x] for x in range(q)])

def profile(mask,lam):
    X=[x for x in range(q) if mask>>x&1]; B=[]
    for x in X:
        u=lam
        for t in range(q):
            if t not in X:u=M[u][x^t]
        B.append((x,sq[x]^sq[u]))
    R={}; W={}
    for a in range(q+1):
        n=Counter(x if a==q else y^M[a][x] for x,y in B)
        bit=lambda b:0 if a in (0,q) else T[M[b][sq[inv[a]]]]
        rs={v-bit(b) for b,v in n.items()};assert len(rs)==1
        R[a]=r=rs.pop();W[a]=[0 if n[b] else r+bit(b) for b in range(q)]
    assert sum(R.values())==q
    return B,R,W

def parity(R,W):
    var=[(a,c) for a in range(q) if R[a] for c in range(q)
         if R[a]==2 or T[M[a][c]]==0]
    n=len(var);basis={}
    def eq(row,rhs):
        row|=rhs<<n
        while row&((1<<n)-1):
            i=(row&-row).bit_length()-1
            if i not in basis:basis[i]=row;return
            row^=basis[i]
        assert row==0
    for j in range(q-1):
        for t in range(q-1-j):
            vals=[M[P[j][a]][P[t][c]] for a,c in var]
            for b in range(4):eq(sum(((v>>b)&1)<<i for i,v in enumerate(vals)),int(j==t==m-1 and b==0))
    free=[i for i in range(n) if i not in basis]
    def sol(v):
        for i,row in sorted(basis.items(),reverse=True):
            v|=(((row>>n)^((row&v).bit_count()))&1)<<i
        return v
    print('parity variables, rank, free:',n,len(basis),len(free));assert (n,len(basis),len(free))==(128,123,5)
    d=next(a for a,r in R.items() if r==2); C=[]; rejected=0; rowfeasible=0
    for b in range(1<<len(free)):
        v=sol(sum(((b>>j)&1)<<i for j,i in enumerate(free)))
        F=[set() for _ in range(q)]
        for i,(a,c) in enumerate(var):
            if v>>i&1:F[a].add(c)
        if any(len(F[a])>sum(w%2 for w in W[a]) for a in range(q)):continue
        rowfeasible+=1
        assert all(len(F[a])==sum(w%2 for w in W[a]) for a in range(q))
        t=[sum((3 if a==d else 1) for a in range(q) if A^M[sq[A]][a] in F[a]) for A in range(q)]
        if any(t[A]>m for A in F[0]):rejected+=1;continue
        assert all(T[M[d][c]] for c in F[d])
        assert all(t[A]==(7 if A in F[0] else 6) for A in range(q))
        C.append(F)
    assert rowfeasible==16 and rejected==8 and len(C)==8
    key=lambda F:tuple(tuple(sorted(s)) for s in F)
    orb={key([{c^A^M[sq[A]][a] for c in C[0][a]} for a in range(q)]) for A in range(q)}
    assert orb=={key(F) for F in C}
    print('row-feasible, capacity-rejected, surviving shear orbit:',rowfeasible,rejected,len(C))
    return C[0]

def direction_counts(R,W,F):
    d=next(a for a,r in R.items() if r==2); C0=F[0]; Cinf={sq[A] for A in C0}
    base={(a,c):(3 if a==d else 1)*int(c in F[a]) for a in range(q) for c in range(q)}
    var=[(a,c) for a in range(1,q) if 2 in W[a] for c in range(q)
         if all(c!=A^M[sq[A]][a] for A in C0)]
    normals=[(A,B) for A in range(q) for B in range(q) if A not in C0 and B not in Cinf]
    n=len(var); N=n+len(normals); rows=[]
    for a in range(1,q):rows.append([int(aa==a) for aa,c in var]+[0]*len(normals)+[W[a].count(2)])
    for A in range(q):
        for B in range(q):
            t=sum(base[a,A^M[B][a]] for a in range(q))+int(B in Cinf);full=B==sq[A]
            variable=(A,B) in normals
            target=m if full else (0 if variable else q)
            rows.append([2*int(c==A^M[B][a]) for a,c in var]+[-q*int((A,B)==v) for v in normals]+[target-t])
    mat=[[v%3 for v in row] for row in rows];rank=0
    for j in range(N):
        pivot=next((i for i in range(rank,len(mat)) if mat[i][j]),None)
        if pivot is None:continue
        mat[rank],mat[pivot]=mat[pivot],mat[rank]
        u=mat[rank][j];mat[rank]=[u*v%3 for v in mat[rank]]
        for i in range(len(mat)):
            if i!=rank and mat[i][j]:
                k=mat[i][j];mat[i]=[(a-k*b)%3 for a,b in zip(mat[i],mat[rank])]
        rank+=1
    assert rank==N==196
    x=[mat[j][-1] for j in range(N)]
    assert set(x)<={0,1}
    assert all(sum(a*b for a,b in zip(row[:-1],x))==row[-1] for row in rows)
    print('integer system rows, variables, exact mod-3 rank:',len(rows),N,rank)
    dirs={k:w for k,w in base.items() if w}
    for (a,c),e in zip(var,x):
        if e:assert (a,c) not in dirs;dirs[a,c]=2
    dirs.update({(q,c):1 for c in Cinf})
    assert Counter(dirs.values())=={1:64,2:76,3:8}
    plane={}
    for A in range(q):
        for B in range(q):
            t=sum(w for (a,c),w in dirs.items() if (c==B if a==q else c==A^M[B][a]))
            assert t in (0,m if B==sq[A] else q)
            if t:plane[A,B]=[v for v in range(q) if B!=sq[A] or T[v]]
    assert len(plane)==248
    print('direction multiplicities:',sorted(Counter(dirs.values()).items()),'active normals:',len(plane))
    return dirs,plane

def cover(W,dirs,plane,filename):
    cols={}
    def add(k):cols[k]=len(cols)
    bundles=[(a,b,w) for a in W for b,w in enumerate(W[a]) if w]
    for a,b,w in bundles:add(('b',a,b))
    for a,c in dirs:add(('d',a,c))
    for (A,B),offsets in plane.items():
        for z in offsets:add(('p',A,B,z))
    rows=[];meta=[]
    for a,b,w in bundles:
        for (aa,c),ww in dirs.items():
            if aa!=a or ww!=w:continue
            norms=[(A,B) for A,B in plane if c==(B if a==q else A^M[B][a])]
            assert len(norms)==q
            offsets=[]
            for e in range(q):
                off=[('p',A,B,e^M[A if a==q else B][b]) for A,B in norms]
                if all(k in cols for k in off):offsets.append((e,[cols[k] for k in off]))
            for C in combinations(offsets,w):
                row=[cols['b',a,b],cols['d',a,c]]+[p for e,l in C for p in l]
                rows.append(row);meta.append((a,b,c,tuple(e for e,l in C)))
    print('exact cover rows, columns:',len(rows),len(cols))
    with open(filename,'w') as f:
        print(len(cols),len(rows),file=f)
        for row in rows:print(len(row),*row,file=f)
    with open(filename+'.meta','w') as f:
        for row in meta:print(*row[:3],*row[3],file=f)

if __name__=='__main__':
    for mask,lam in [(0x5569,7),(0x5a99,6)]:
        B,R,W=profile(mask,lam);print(hex(mask),lam,B)
        assert Counter(w for row in W.values() for w in row)=={0:124,1:64,2:76,3:8}
        F=parity(R,W);dirs,plane=direction_counts(R,W,F)
        if len(sys.argv)>2 and sys.argv[1]=='--cover':cover(W,dirs,plane,sys.argv[2]+hex(mask))
