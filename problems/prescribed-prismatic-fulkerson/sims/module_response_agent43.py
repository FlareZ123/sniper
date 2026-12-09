"""Exact module response, constructive diagonal completion, and prism example.
Vectors are 0,1,2,3 = F_2^2 with xor addition; nonzero types are 1,2,3.
Graph is a list of adjacency bitmasks. No third-party dependencies.
"""
from itertools import product, combinations
from collections import deque
from random import Random


def indices(z):
    while z:
        b = z & -z
        yield b.bit_length() - 1
        z ^= b


def det(p, t):
    return int(bool(p and t and p != t))


def orbit(p, t):
    if not p:
        return 2 if t else 0
    if not t:
        return 1
    return 3 if p == t else 4


def has(m, p, t):
    return bool(m >> orbit(p, t) & 1)


def xsum(v):
    z = 0
    for x in v:
        z ^= x
    return z


def defect(A, c, t=0):
    return sum(det(c[i], t ^ xsum(c[j] for j in indices(a))) << i
               for i, a in enumerate(A))


def merge(A, masks):
    """Return exact orbit mask and one child-aggregate tuple for every pair."""
    k = len(A)
    W = {}
    for P in product(range(4), repeat=k):
        p = xsum(P)
        N = [xsum(P[j] for j in indices(a)) for a in A]
        for t in range(4):
            if all(has(masks[i], P[i], N[i] ^ t) for i in range(k)):
                W[p, t] = P
    m = 0
    for p,t in W:
        m |= 1 << orbit(p,t)
    assert all(has(m,p,t) == ((p,t) in W) for p,t in product(range(4),repeat=2))
    return m, W


def binary(a,b,J):
    return merge([2,1] if J else [0,0],[a,b])[0]


def direct_table(A,T):
    W={}
    for c in product(range(1,4),repeat=len(A)):
        p=xsum(c)
        for t in range(4):
            if defect(A,c,t)==T:
                W[p,t]=c
    m=0
    for p,t in W:m|=1<<orbit(p,t)
    assert all(has(m,p,t)==((p,t) in W) for p,t in product(range(4),repeat=2))
    return m,W


def components(A,U,complement=False):
    out=[]
    while U:
        C=U&-U;F=C
        while F:
            v=next(indices(F));F^=1<<v
            N=(A[v] if not complement else ~(A[v]|(1<<v)))&U&~C
            C|=N;F|=N
        U^=C;out.append(C)
    return out


def cotree(A,U):
    if U.bit_count()==1:return next(indices(U))
    for J in (False,True):
        Cs=components(A,U,J)
        if len(Cs)<2:continue
        children=[cotree(A,C) for C in Cs]
        if any(c is None for c in children):return None
        t=children[0]
        for c in children[1:]:t=(J,t,c)
        return t
    return None


def cotree_table(tree,T):
    """Return mask and map (P,t) -> vertex-color dict, using exact DP."""
    if type(tree)==int:
        m=16 if T>>tree&1 else 10
        return m,{(p,t):{tree:p} for p,t in product(range(4),repeat=2) if has(m,p,t)}
    J,l,r=tree; a,L=cotree_table(l,T);b,R=cotree_table(r,T)
    m,W=merge([2,1] if J else [0,0],[a,b]);out={}
    for (p,t),(x,y) in W.items():
        out[p,t]=L[x,t^y if J else t] | R[y,t^x if J else t]
    return m,out


def rank(columns):
    piv={}
    for z in columns:
        while z:
            h=z.bit_length()-1
            if h in piv:z^=piv[h]
            else:piv[h]=z;break
    return len(piv)


def transversal(groups):
    """Independent transversal via linear/partition matroid intersection.
    Returns selected vector-option index for each group, or None.
    """
    g=[];vectors=[];options=[]
    for j,L in enumerate(groups):
        for k,z in enumerate(L):g.append(j);vectors.append(z);options.append(k)
    E=set(range(len(g)));I=set()
    while len(I)<len(groups):
        outside=E-I;occupied={g[i]:i for i in I};r=len(I)
        src=[e for e in outside if rank([vectors[i] for i in I]+[vectors[e]])==r+1]
        Q=deque(src);parent={e:None for e in src};sink=None
        while Q:
            u=Q.popleft()
            if u not in I:
                if g[u] not in occupied:sink=u;break
                adj=[occupied[g[u]]]
            else:
                base=[vectors[i] for i in I if i!=u]
                adj=[v for v in outside if rank(base+[vectors[v]])==r]
            for v in adj:
                if v not in parent:parent[v]=u;Q.append(v)
        if sink is None:return None
        path=set()
        while sink is not None:path.add(sink);sink=parent[sink]
        I ^= path
        assert len(I)==r+1 and rank(vectors[i] for i in I)==r+1 and len({g[i] for i in I})==r+1
    ans=[None]*len(groups)
    for e in I:ans[g[e]]=options[e]
    return ans


def complete(A, diag, variables, omit_row=None, omit_col=None):
    """Choose allowed diagonal bits making the indicated square minor full rank.
    All matrices here symmetric adjacency + diagonal. Missing coordinates retained
    as zero bits; row/column masks need not be physically compressed.
    """
    cols=[j for j in range(len(A)) if j!=omit_col]
    groups=[]
    for j in cols:
        z=A[j]^(diag[j]<<j)
        if omit_row is not None:z &= ~(1<<omit_row)
        groups.append([z,z^(1<<j)] if j in variables else [z])
    c=transversal(groups)
    if c is None:return None
    d=diag[:]
    for j,k in zip(cols,c):d[j]^=k
    return d


def matrix(A,d):return [a^(b<<i) for i,(a,b) in enumerate(zip(A,d))]


def solve(A,b):
    n=len(A);R=[a|((b>>i&1)<<n) for i,a in enumerate(A)]
    for i in range(n):
        j=next(j for j in range(i,n) if R[j]>>i&1)
        R[i],R[j]=R[j],R[i]
        for j in range(n):
            if j!=i and R[j]>>i&1:R[j]^=R[i]
    assert all((r&((1<<n)-1))==1<<i for i,r in enumerate(R))
    return sum((r>>n)<<i for i,r in enumerate(R))


def shortest(A,p,q,allowed):
    D={p:None};Q=deque([p])
    while Q:
        v=Q.popleft()
        if v==q:
            P=[]
            while v is not None:P.append(v);v=D[v]
            return P[::-1]
        for w in indices(A[v]&allowed):
            if w not in D:D[w]=v;Q.append(w)
    return None


def restrict(A,V):
    return [sum((A[v]>>w&1)<<i for i,w in enumerate(V)) for v in V]


def distinct_aggregates(A,sizes,masks,p,q):
    """Exact criterion under the manuscript's balanced odd unmarked modules.
    Assumes one mark per p,q module, no marks elsewhere. Returns P or None.
    """
    n=len(A)
    assert p!=q and masks[p]==masks[q]==16
    for i,m in enumerate(masks):
        if i in (p,q):continue
        if sizes[i]%2:assert m&11==11 # A,B,D
        else:assert m&5==5 # A,C
    allowed=sum(1<<i for i in range(n) if i in (p,q) or sizes[i]%2 or masks[i]&10)
    P=shortest(A,p,q,allowed)
    if P is None:return None
    V=sorted(set(P)|{i for i in range(n) if sizes[i]%2 and i not in (p,q)})
    H=restrict(A,V);s=V.index(p);t=V.index(q)
    d=[0]*len(V);var=set()
    for k,i in enumerate(V):
        if i in (p,q):continue
        if i not in P:var.add(k)
        elif not sizes[i]%2:d[k]=0 if masks[i]&2 else 1
    d=complete(H,d,var,s,t);assert d is not None
    M=matrix(H,d)
    if rank(M)!=len(V):d[s]^=1;M=matrix(H,d)
    assert rank(M)==len(V)
    x=solve(M,1<<s);y=solve(M,1<<t)
    Z=[0]*n
    for k,i in enumerate(V):Z[i]=(x>>k&1)|((y>>k&1)<<1)
    assert all(has(masks[i],Z[i],xsum(Z[j] for j in indices(A[i]))) for i in range(n))
    return Z


def homogeneous_mask(k,b,r):
    # b=1 clique, b=0 independent; r=0,1,2 marked vertices.
    m=0
    for p,t in product(range(4),repeat=2):
        f=t^(p if b else 0);R={0}
        for i in range(k):R={x^s for x in R for s in range(1,4) if det(s,f)==(i<r)}
        if p in R:m|=1<<orbit(p,t)
    return m


def homogeneous_colors(k,b,marks,p,t):
    f=t^(p if b else 0);D={0:[]}
    for i in range(k):D={x^s:L+[s] for x,L in D.items() for s in range(1,4) if det(s,f)==(i in marks)}
    return D[p]


def same_aggregates(A,sizes,clique,i):
    if clique[i]:P=[i]
    else:
        assert A[i]
        P=[i,next(indices(A[i]))]
    V=sorted(set(P)|{j for j in range(len(A)) if sizes[j]%2 and j!=i})
    H=restrict(A,V);s=V.index(i)
    d=[0]*len(V);d[s]=clique[i];var={k for k,j in enumerate(V) if j not in P}
    if len(P)==2:
        j=P[1];d[V.index(j)]=clique[j] if not sizes[j]%2 else 0
    d=complete(H,d,var);assert d is not None
    M=matrix(H,d);x=solve(M,1<<s);Z=[0]*len(A)
    for k,j in enumerate(V):Z[j]=x>>k&1
    return Z


def blowup(A,sizes,clique):
    groups=[];n=0
    for k in sizes:groups.append(list(range(n,n+k)));n+=k
    B=[0]*n
    for i,L in enumerate(groups):
        for v in L:
            if clique[i]:B[v]|=sum(1<<w for w in L if w!=v)
            for j in indices(A[i]):B[v]|=sum(1<<w for w in groups[j])
    return B,groups


def twin_witness(A,sizes,clique,p,q):
    B,groups=blowup(A,sizes,clique)
    marks=[{k for k,v in enumerate(L) if v in (p,q)} for L in groups]
    M=[i for i,L in enumerate(marks) if L]
    assert all(sizes[i]>=2 for i in range(len(A)) if i not in M)
    if len(M)==2:
        masks=[homogeneous_mask(k,b,len(r)) for k,b,r in zip(sizes,clique,marks)]
        Z=distinct_aggregates(A,sizes,masks,*M);assert Z is not None
    else:Z=same_aggregates(A,sizes,clique,M[0])
    C=[]
    for i,k in enumerate(sizes):
        t=xsum(Z[j] for j in indices(A[i]))
        C+=homogeneous_colors(k,clique[i],marks[i],Z[i],t)
    assert defect(B,C)==(1<<p)|(1<<q)
    return C


def prism(blue):
    n=len(blue);single={};D=[]
    for layer,order in enumerate((list(range(n)),list(blue))):
        i=order.index(0);q=[layer*n+v for v in order[i+1:]+order[:i]]
        for i in range(0,n-1,2):single[q[i]]=q[i+1];single[q[i+1]]=q[i]
        D += [(q[i],q[i+1]) for i in range(1,n-2,2)]+[(q[0],q[-1])]
    u=start=min(single);C=[]
    while True:
        C += [u,single[u]];u=(single[u]+n)%(2*n)
        if u==start:break
    assert len(C)==2*(n-1)
    pos={v:i for i,v in enumerate(C)};ab=[sorted((pos[u],pos[v])) for u,v in D];A=[0]*(n-1)
    for i,(a,b) in enumerate(ab):
        for j,(c,d) in enumerate(ab[:i]):
            if a<c<b<d or c<a<d<b:A[i]|=1<<j;A[j]|=1<<i
    return A,(1<<(n//2-1))|(1<<(n-2))


def tests():
    # Exact finite closure over mark count, size parity, response mask.
    allowed={(0,0,m) for m in (7,13,15)}|{(0,1,m) for m in (10,11,14,15)}|{(1,p,16) for p in (0,1)}|{(2,p,m) for p in (0,1) for m in (6,7,11,12,13,14,15)}
    merges=0
    for (r,p,a),(s,q,b) in product(allowed,repeat=2):
        if r+s>2:continue
        for J in (False,True):
            m=binary(a,b,J);assert (r+s,p^q,m) in allowed
            if J and r+s==2:assert m&3
            merges+=1
    rng=Random(435004)
    # Independent-transversal algorithm compared with exhaustive option choices.
    for _ in range(1000):
        n=rng.randrange(1,9);G=[[rng.randrange(1<<n) for _ in range(rng.randrange(1,3))] for _ in range(n)]
        z=transversal(G);brute=any(rank(c)==n for c in product(*G))
        assert (z is not None)==brute
    # Random cograph tree with literal exact response tables for all pairs.
    def grow(V,A):
        if len(V)==1:return V[0]
        k=rng.randrange(1,len(V));l,r=V[:k],V[k:];J=bool(rng.randrange(2))
        if J:
            for i in l:
                for j in r:A[i]|=1<<j;A[j]|=1<<i
        return (J,grow(l,A),grow(r,A))
    tables=0
    for _ in range(100):
        n=rng.randrange(2,7);A=[0]*n;tree=grow(list(range(n)),A)
        for T in (0,*[1<<v for v in range(n)],*[(1<<u)|(1<<v) for u,v in combinations(range(n),2)]):
            m,W=cotree_table(tree,T);m0,_=direct_table(A,T);assert m==m0;tables+=1
            for (p,t),C in W.items():
                c=[C[i] for i in range(n)];assert xsum(c)==p and defect(A,c,t)==T
    # Mixed homogeneous blowups of arbitrary connected quotient, all pair placements.
    cases=0
    for _ in range(1000):
        n=rng.randrange(2,13);A=[0]*n
        for i in range(1,n):
            j=rng.randrange(i);A[i]|=1<<j;A[j]|=1<<i
        for i,j in combinations(range(n),2):
            if rng.randrange(3)==0:A[i]|=1<<j;A[j]|=1<<i
        sizes=[rng.randrange(2,8) for i in range(n)];clique=[rng.randrange(2) for i in range(n)]
        p,q=rng.sample(range(sum(sizes)),2);twin_witness(A,sizes,clique,p,q);cases+=1
        # Force two marks in same module.
        i=rng.randrange(n);p,q=rng.sample(range(sum(sizes[:i]),sum(sizes[:i+1])),2)
        twin_witness(A,sizes,clique,p,q);cases+=1
    # Actual odd prism strict example: nonadjacent twists, min degree 7,
    # earlier modulo-8 and separated modulo-4 counts vanish.
    A,T=prism([0,1,7,6,9,8,3,2,5,4,10]);p,q=indices(T)
    assert A==[764,892,947,979,495,919,923,637,638,495]
    tree=cotree(A,(1<<len(A))-1);assert tree is not None and tree[0]
    m,W=cotree_table(tree,T);assert m==13
    c=[W[0,0][v] for v in range(len(A))];assert defect(A,c)==T
    z=[0,0]
    for tail in product(range(1,4),repeat=len(A)-1):
        c=(1,)+tail
        if defect(A,c)==T:z[int(c[p]!=c[q])]+=1
    assert z==[0,208]
    print('PASS',merges,'finite closure transitions;',1000,'transversal comparisons;',tables,'exact cograph tables;',cases,'mixed blowup witnesses; strict prism counts',tuple(x//2 for x in z))

if __name__=='__main__':tests()
