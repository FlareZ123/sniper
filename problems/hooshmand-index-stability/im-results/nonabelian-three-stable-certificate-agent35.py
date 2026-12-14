#!/usr/bin/env python3
"""Exact finite checks for the all-finite-group k=3 theorem.

Only the Python standard library is needed. There is no random sampling,
external group database, SAT solver, or unproved cutoff on group order.
The proof of reduction to these finite checks is in the companion manuscript.
"""
from itertools import product
from collections import Counter
from functools import reduce

def cyc(n):
    return tuple(tuple((i+j)%n for j in range(n)) for i in range(n))

def direct(A,B):
    m,n=len(A),len(B)
    return tuple(tuple(A[i//n][j//n]*n+B[i%n][j%n]
                       for j in range(m*n)) for i in range(m*n))

def semidirect(m,n,k):
    return tuple(tuple(((i//n+pow(k,i%n,m)*(j//n))%m)*n+
                       (i%n+j%n)%n for j in range(m*n)) for i in range(m*n))

def quaternion(n):
    return tuple(tuple(((i//2+(-1)**(i%2)*(j//2)+n*(i%2)*(j%2))%(2*n))*2+
                       (i%2+j%2)%2 for j in range(4*n)) for i in range(4*n))

def heisenberg(p):
    V=list(product(range(p),repeat=3))
    I={v:i for i,v in enumerate(V)}
    return tuple(tuple(I[((x+a)%p,(y+b)%p,(z+c+x*b)%p)]
                       for a,b,c in V) for x,y,z in V)

def elementary_action(s,d,r,T):
    V=list(product(range(s),repeat=d))
    I={v:i for i,v in enumerate(V)}
    powers=[[v for v in V]]
    for _ in range(1,r):
        powers.append([T(v) for v in powers[-1]])
    assert all(T(v)==w for v,w in zip(powers[-1],V))
    return tuple(tuple(I[tuple((a+b)%s for a,b in
                                zip(V[i//r],powers[i%r][j//r]))]*r+
                       (i%r+j%r)%r for j in range(len(V)*r))
                 for i in range(len(V)*r))

def inv(T):
    return [row.index(0) for row in T]

def order(T,x):
    n=1
    y=x
    while y:
        y=T[y][x]
        n+=1
    return n

def generated(T,x,y):
    seen={0}
    todo=[0]
    for v in todo:
        for g in (x,y):
            w=T[v][g]
            if w not in seen:
                seen.add(w)
                todo.append(w)
    return todo

def graph(T,x,y):
    i=inv(T)
    D={0,x,y,i[x],i[y],T[i[x]][y],T[i[y]][x]}
    return tuple(sum(1<<T[d][v] for d in D) for v in range(len(T)))

def spectra(N):
    """Stop only after two different sizes; otherwise exhaust all branches."""
    n=len(N)
    full=(1<<n)-1
    ans=set()
    def go(dom,av,k):
        if len(ans)>=2:
            return
        if dom==full:
            ans.add(k)
            return
        missing=full^dom
        ch=None
        while missing:
            u=(missing&-missing).bit_length()-1
            missing&=missing-1
            S=N[u]&av
            if not S:
                return
            if ch is None or S.bit_count()<ch.bit_count():
                ch=S
        while ch:
            bit=ch&-ch
            ch^=bit
            v=bit.bit_length()-1
            go(dom|N[v],av&~N[v],k+1)
            av^=bit
            if len(ans)>=2:
                return
    go(0,full,0)
    assert ans
    return ans

def rightstable(T):
    return all(len(spectra(graph(T,x,y)))==1
               for x in range(1,len(T)) for y in range(x+1,len(T)))

def fullstable(T):
    i=inv(T)
    for x in range(1,len(T)):
        for y in range(x+1,len(T)):
            S=spectra(graph(T,x,y))
            if len(S)!=1 or S!=spectra(graph(T,i[x],i[y])):
                return False
    return True

def gen_pairs(T):
    n=len(T)
    if any(order(T,x)==n for x in range(n)):
        return []
    return [(x,y) for x in range(1,n) for y in range(x+1,n)
            if len(generated(T,x,y))==n]

def canonical(T,x,y):
    lab=generated(T,x,y)
    assert len(lab)==len(T)
    I={a:i for i,a in enumerate(lab)}
    return tuple(tuple(I[T[a][b]] for b in lab) for a in lab)

def canon(T,pairs=None):
    if pairs is None:
        pairs=gen_pairs(T)
    return min(canonical(T,x,y) for a,b in pairs for x,y in ((a,b),(b,a)))

# Linear algebra over GF(2), row represented by an integer bit mask.
def insert(basis,v):
    while v:
        k=v.bit_length()-1
        if k not in basis:
            basis[k]=v
            return True
        v^=basis[k]
    return False

def cocycle_representatives(T):
    n=len(T)
    k=(n-1)**2
    def e(i,j):
        return 0 if not i or not j else 1<<((i-1)*(n-1)+j-1)
    rows={}
    for i in range(1,n):
        for j in range(1,n):
            for l in range(1,n):
                insert(rows,e(i,j)^e(T[i][j],l)^e(j,l)^e(i,T[j][l]))
    pivots=sorted(rows)
    Z=[]
    for b in range(k):
        if b in rows:
            continue
        v=1<<b
        for p in pivots:
            if (v&rows[p]).bit_count()%2:
                v^=1<<p
        assert all((v&r).bit_count()%2==0 for r in rows.values())
        Z.append(v)
    B={}
    for a in range(1,n):
        v=0
        for i in range(1,n):
            for j in range(1,n):
                if ((i==a)+(j==a)+(T[i][j]==a))%2:
                    v|=e(i,j)
        assert all((v&r).bit_count()%2==0 for r in rows.values())
        insert(B,v)
    bdim=len(B)
    H=[]
    for v in Z:
        if insert(B,v):
            H.append(v)
    assert len(H)+bdim==len(Z)
    assert len(Z)==k-len(rows)
    return H,(k,len(rows),len(Z),bdim)

def extension(T,v):
    n=len(T)
    def f(i,j):
        return 0 if not i or not j else (v>>((i-1)*(n-1)+j-1))&1
    return tuple(tuple(2*T[i//2][j//2]+((i+j+f(i//2,j//2))%2)
                       for j in range(2*n)) for i in range(2*n))

def census(parents):
    new={}
    stats=[]
    for T in parents:
        H,dims=cocycle_representatives(T)
        counts=Counter()
        for mask in range(1<<len(H)):
            v=0
            for i,h in enumerate(H):
                if mask>>i&1:
                    v^=h
            E=extension(T,v)
            pairs=gen_pairs(E)
            if not pairs:
                counts["notrank2"]+=1
                continue
            counts["rank2"]+=1
            if not rightstable(E):
                counts["unstable"]+=1
                continue
            counts["stable"]+=1
            new[canon(E,pairs)]=E
        stats.append((dims,len(H),counts["rank2"],counts["stable"]))
    return sorted(new),sorted(stats)

def check_2groups():
    P=[direct(cyc(2),cyc(2))]
    wanted8=[direct(cyc(4),cyc(2)),semidirect(4,2,3),quaternion(2)]
    wanted16=[elementary_action(2,2,4,lambda v:(v[1],v[0])),
              semidirect(4,4,3),semidirect(8,2,3)]
    targets=[wanted8,wanted16,[]]
    expect=[
        [((9,5,4,1),3,7,7)],
        sorted([((49,41,8,5),3,7,2),((49,41,8,5),3,7,5),
                ((49,42,7,5),2,3,3)]),
        sorted([((225,208,17,13),4,15,0),((225,209,16,13),3,7,0),
                ((225,210,15,13),2,3,0)])
    ]
    for n,target,ex in zip((8,16,32),targets,expect):
        P,stats=census(P)
        assert stats==ex,(n,stats)
        assert P==sorted(canon(T) for T in target)
        assert all(fullstable(T) for T in P)
        print("central extensions",n,"stable types",len(P),"stats",stats,flush=True)
    assert fullstable(semidirect(3,2,2))
    print("S3: all four indices equal for every triple",flush=True)

def verify_witness(T,x,y,B,C):
    assert len(B)!=len(C)
    N=graph(T,x,y)
    full=(1<<len(T))-1
    for A in (B,C):
        Bmask=sum(1<<v for v in A)
        dom=0
        for v in A:
            assert (N[v]&Bmask).bit_count()==1
            dom|=N[v]
        assert dom==full

def check_small_obstructions():
    S3=semidirect(3,2,2)
    cases=[
        (heisenberg(3),3,9,[0,5,7,10,14,20],[0,5,7,10,17,20,21]),
        (direct(S3,cyc(2)),2,5,[0,3,7],[0,1,6,7]),
        (direct(S3,cyc(3)),3,7,[0,1,5,6],[0,1,5,10,11]),
        (semidirect(3,4,2),1,4,[0,2,5,7],[0,6]),
        (elementary_action(3,2,4,lambda v:(-v[1]%3,v[0])),1,4,
         [0,2,5,16,18,19,30,32],[0,2,16,17,18,24,34])
    ]
    for T,x,y,B,C in cases:
        verify_witness(T,x,y,B,C)
        print("small obstruction",len(T),x,y,len(B),len(C))

# (kernel characteristic s, complement prime r, nonleading coefficients
# of the monic companion polynomial, first seed, size, second seed, size).
# None means ascending order. Seeds describe literal permutations.
CASES=[
    (2,3,[1,1],0,3,1,2),
    (2,5,[1]*4,None,19,0,21),
    (2,7,[1,1,0],2,14,3,15),
    (2,11,[1]*10,None,3109,0,2955),
    (3,5,[1]*4,None,96,0,98),
    (3,7,[1]*6,None,1225,0,1238),
    (3,11,[2,2,1,2,0],None,692,0,650),
    (5,2,[1],4,3,5,2),
    (7,2,[1],20,4,21,3),
    (7,3,[5],None,5,0,6),
    (11,2,[1],0,6,1,7),
    (11,5,[8],None,15,0,14)
]

def module_graph(s,r,c):
    d=len(c)
    n=s**d
    def digits(x):
        a=[]
        for _ in range(d):
            a.append(x%s)
            x//=s
        return a
    def enc(a):
        return sum((x%s)*s**i for i,x in enumerate(a))
    def T(x):
        a=digits(x)
        return enc([(0 if i==0 else a[i-1])-a[-1]*c[i] for i in range(d)])
    M=[T(x) for x in range(n)]
    assert len(set(M))==n
    invM=[0]*n
    for x,y in enumerate(M):
        invM[y]=x
    assert d==next(k for k in range(1,r) if pow(s,k,r)==1)
    assert all(reduce(lambda z,_:M[z],range(r),x)==x for x in range(n))
    assert M[1]!=1
    def plus(x):
        return x+1 if x%s!=s-1 else x-(s-1)
    def minus(x):
        return x-1 if x%s else x+(s-1)
    Q=[]
    for x in range(n):
        for i in range(r):
            j,k=(i+1)%r,(i-1)%r
            Q.append({x*r+i,plus(x)*r+i,minus(x)*r+i,
                      M[x]*r+j,minus(M[x])*r+j,
                      invM[x]*r+k,invM[plus(x)]*r+k})
    assert all(v in Q[w] for v,nb in enumerate(Q) for w in nb)
    return Q

def permutation(n,seed):
    a=list(range(n))
    if seed is None:
        return a
    x=seed
    for i in range(n-1,0,-1):
        x=(1664525*x+1013904223)%2**32
        j=x%(i+1)
        a[i],a[j]=a[j],a[i]
    return a

def greedy(Q,seed):
    dom=set()
    B=set()
    for v in permutation(len(Q),seed):
        if v not in dom:
            B.add(v)
            dom.update(Q[v])
    assert len(dom)==len(Q)
    assert all(len(Q[v]&B)==1 for v in B)
    return len(B)

def check_modules():
    for s,r,c,seed1,size1,seed2,size2 in CASES:
        Q=module_graph(s,r,c)
        got=(greedy(Q,seed1),greedy(Q,seed2))
        assert got==(size1,size2) and size1!=size2
        print("irreducible action",s,r,len(c),len(Q),got)

if __name__=="__main__":
    check_small_obstructions()
    check_modules()
    check_2groups()
    print("All nonabelian k=3 finite certificates passed.")
