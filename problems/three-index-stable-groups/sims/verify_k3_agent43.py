"""Independent exact audit of all-finite-k3-agent28.md.
Central extensions use signed generator edges and a rooted word tree;
isomorphism uses the unique map determined by a generating pair;
packing size spectra use undominated-vertex branching, not subset scans.
No external dependency; no probabilistic conclusion.
"""
from itertools import combinations, product
from collections import Counter
from hashlib import sha256


def table(n, mul):
    return tuple(tuple(mul(a,b) for b in range(n)) for a in range(n))


def check_group(T):
    n=len(T)
    assert T[0]==tuple(range(n)) and all(T[a][0]==a for a in range(n))
    assert all(len(set(row))==n for row in T)
    assert all(len({T[a][b] for a in range(n)})==n for b in range(n))
    assert all(T[T[a][b]][c]==T[a][T[b][c]] for a,b,c in product(range(n),repeat=3))


def words(T,x,y):
    n=len(T); W={0:()}; Q=[0]; edges=set(); g=(x,y)
    for a in Q:
        for i in range(2):
            b=T[a][g[i]]
            if b not in W:
                W[b]=W[a]+(i,); Q.append(b); edges.add((a,i))
    return W,edges


def gen_pair(T):
    for x,y in combinations(range(1,len(T)),2):
        W,E=words(T,x,y)
        if len(W)==len(T): return x,y,W,E
    return None


def evaluate(T,h,W,g):
    for i in W: h=T[h][g[i]]
    return h


def signature(T):
    orders=[]
    for a in range(len(T)):
        b=a;k=1
        while b: b=T[b][a];k+=1
        orders.append(k)
    return tuple(sorted(orders)),sum(all(T[a][b]==T[b][a] for b in range(len(T))) for a in range(len(T)))


def iso(S,T):
    if len(S)!=len(T) or signature(S)!=signature(T):return False
    x,y,W,_=gen_pair(S)
    n=len(S)
    for a,b in product(range(1,n),repeat=2):
        if a==b:continue
        p=[evaluate(T,0,W[h],(a,b)) for h in range(n)]
        if len(set(p))!=n:continue
        if all(p[S[h][g]]==T[p[h]][p[g]] for h,g in product(range(n),repeat=2)):return True
    return False


def solutions(rows,m):
    # Full reduction by increasing columns. Every free coordinate arbitrary.
    rows=list(set(rows)-{0}); rank=0;piv=[]
    for j in range(m):
        k=next((k for k in range(rank,len(rows)) if (rows[k]>>j)&1),None)
        if k is None:continue
        rows[rank],rows[k]=rows[k],rows[rank]
        for i in range(len(rows)):
            if i!=rank and (rows[i]>>j)&1:rows[i]^=rows[rank]
        piv.append(j);rank+=1
    assert all(r==0 for r in rows[rank:])
    free=[j for j in range(m) if j not in piv]
    for mask in range(1<<len(free)):
        u=sum((1<<j) for k,j in enumerate(free) if mask>>k&1)
        for j,r in zip(piv,rows):
            if (r&u).bit_count()%2:u|=1<<j
        assert all((u&r).bit_count()%2==0 for r in rows)
        yield u


def edge_extensions(H):
    n=len(H);x,y,W,tree=gen_pair(H);g=(x,y)
    non=[(a,i) for a in range(n) for i in range(2) if (a,i) not in tree]
    E={e:1<<j for j,e in enumerate(non)}
    E.update({e:0 for e in tree})
    assert len(non)==n+1
    L=[[0]*n for _ in range(n)]
    for a in range(n):
        for h in range(n):
            p=h
            for i in W[a]:L[a][h]^=E[p,i];p=H[p][g[i]]
            assert p==H[h][a]
        assert L[a][0]==0
    rows=[]
    for a,h,i in product(range(n),range(n),range(2)):
        rows.append(L[a][h]^E[H[h][a],i]^E[a,i]^L[H[a][g[i]]][h])
    for u in solutions(rows,len(non)):
        assert all((u&r).bit_count()%2==0 for r in rows)
        T=table(2*n,lambda a,b:2*H[a//2][b//2]+((a+b+(L[b//2][a//2]&u).bit_count())%2))
        check_group(T)
        yield T


def masks(T,A):
    n=len(T);iv=[row.index(0) for row in T]
    D={T[iv[a]][b] for a,b in product(A,repeat=2)}
    N=[sum(1<<T[d][v] for d in D) for v in range(n)]
    assert all((N[v]>>v)&1 for v in range(n))
    return N


def bits(m):
    while m:
        b=m&-m;yield b.bit_length()-1;m^=b


def validate_packing(T,A,B):
    # Independently check translate disjointness and literal maximality.
    U={T[a][b] for a in A for b in B}
    assert len(U)==len(A)*len(B)
    assert all(any(T[a][b] in U for a in A) for b in range(len(T)))


def packing_spectra(N, stop_at_two=True):
    F=(1<<len(N))-1; seen=set(); out={}
    def dfs(B,C):
        if B in seen:return
        seen.add(B)
        if C==F:
            out.setdefault(B.bit_count(),tuple(bits(B)));return
        # Any completion must choose a vertex that dominates this uncovered u.
        free=F^C
        u=min(bits(free),key=lambda u:(N[u]&free).bit_count())
        for v in bits(N[u]&free):
            dfs(B|1<<v,C|N[v])
            if stop_at_two and len(out)>1:return
    dfs(1,N[0]);assert out
    return out


def stable(T):
    iv=[row.index(0) for row in T];cache={}
    for x,y in combinations(range(1,len(T)),2):
        right=(0,x,y);left=(0,iv[x],iv[y]);sizes=[]
        for A in (right,left):
            N=tuple(masks(T,A))
            if N not in cache:cache[N]=packing_spectra(N)
            S=cache[N]
            for B in S.values():validate_packing(T,A,B)
            if len(S)>1:return False,(A,S)
            sizes.append(next(iter(S)))
        assert sizes[0]==sizes[1],('right-left mismatch only',right,sizes)
    return True,None


def metacyclic(n,m,r,t=0):
    return table(n*m,lambda a,b:((a//m+pow(r,a%m,n)*(b//m)+t*((a%m+b%m)//m))%n)*m+(a+b)%m)


def abelian(d,e):return table(d*e,lambda a,b:((a//e+b//e)%d)*e+(a+b)%e)


def verify_extensions():
    L=[abelian(2,2)]
    H8=[abelian(4,2),metacyclic(4,2,3),metacyclic(4,2,3,2)]
    H16=[metacyclic(4,4,3),table(16,lambda a,b:4*((a//4)^((b//4) if a%2==0 else ((b//4)&1)*2+(b//4)//2))+(a+b)%4),metacyclic(8,2,3)]
    for n,expected,known in [(8,(8,3,3),H8),(16,(20,8,3),H16),(32,(28,12,0),[])]:
        C=[];total=0
        for H in L:
            for T in edge_extensions(H):
                total+=1
                if gen_pair(T) and not any(iso(S,T) for S in C):C.append(T)
        L=[]
        for i,T in enumerate(C):
            ok,w=stable(T)
            if ok:L.append(T)
            else:print('excluded',n,i,w)
        counts=(total,len(C),len(L));print('extension counts',n,counts)
        assert counts==expected
        assert len(known)==len(L) and all(sum(iso(S,T) for T in L)==1 for S in known)


def verify_abelian():
    for n in (3,4,5,6,7,8,11):assert stable(table(n,lambda a,b:(a+b)%n))[0]
    assert stable(abelian(3,3))[0]
    for d,e in ((4,4),(5,5),(2,6),(3,6),(2,8)):
        T=abelian(d,e); A=(0,e,1);S=packing_spectra(masks(T,A))
        assert len(S)==2
        for B in S.values():validate_packing(T,A,B)
        print('abelian exclusion',d,e,S)
    for p in (7,11):
        T=abelian(p,p);A=(0,p,1)
        B=[x*p+y for x,y in product(range(p),repeat=2) if (x-y)%p in ((0,3) if p==7 else (0,3,6))]
        C=[x*p+y for x,y in product(range(p),repeat=2) if (x+3*y)%p in ((0,) if p==7 else (0,4))]
        for U in (B,C):validate_packing(T,A,U)
        assert len(B)!=len(C);print('abelian fiber exclusion',p,len(B),len(C))


def verify_small():
    UT=table(27,lambda i,j:9*((i//9+j//9)%3)+3*((i//3+j//3)%3)+(i%3+j%3+(i//9)*(j//3%3))%3)
    M=metacyclic(3,4,2)
    T=table(18,lambda a,b:6*((a//6+b//6)%3)+metacyclic(3,2,2)[a%6][b%6])
    V=list(product(range(3),repeat=2))
    def mul(i,j):
        a,b=V[i//4];c,d=V[j//4]
        for _ in range(i%4):c,d=-d,c
        return 4*V.index(((a+c)%3,(b+d)%3))+(i+j)%4
    W=table(36,mul)
    for H,A,B,C in [(UT,(0,6,18),(2,4,13,18,25,26),(3,17,20,22,24)),(M,(0,3,8),(1,3,8,10),(4,10)),(W,(0,3,8),(3,5,8,15,21,22,28,29,35),(2,4,7,9,12,13,23,27,30,33)),(T,(0,1,16),(1,4,7,10,13,16),(0,5,11,12,14))]:
        check_group(H);validate_packing(H,A,B);validate_packing(H,A,C);assert len(B)!=len(C)
        print('literal manuscript mixed witness',len(H),len(B),len(C))


def frobenius(r,p,f):
    # Tuple arithmetic rather than the author's encoded digit routine.
    d=len(f);V=list(product(range(r),repeat=d));z=(0,)*d;e=(1,)+(0,)*(d-1)
    def X(v):return tuple((a-v[-1]*b)%r for a,b in zip((0,)+v[:-1],f))
    def add(u,v):return tuple((a+b)%r for a,b in zip(u,v))
    def neg(v):return tuple(-a%r for a in v)
    P=[{v:v for v in V}]
    for _ in range(p):P.append({v:X(w) for v,w in P[-1].items()})
    assert P[0]==P[p] and all(P[1][v]!=v for v in V if v!=z)
    G=list(product(V,range(p)));idx={v:i for i,v in enumerate(G)}
    def mul(a,b):
        v,i=a;w,j=b;return (add(v,P[i][w]),(i+j)%p)
    def inv(a):
        v,i=a;return (neg(P[-i%p][v]),-i%p)
    A=((z,0),(e,0),(z,1));D={mul(inv(a),b) for a,b in product(A,repeat=2)}
    N=[tuple(idx[mul(d,b)] for d in D) for b in G]
    sizes={}
    for s in range(32):
        order=sorted(range(len(G)),key=lambda i:sha256(f'{s}:{i}'.encode()).digest())
        C=set();B=set()
        for i in order:
            if i not in C:B.add(i);C.update(N[i])
        U={mul(a,G[i]) for a in A for i in B}
        assert len(U)==3*len(B)
        assert all(any(mul(a,b) in U for a in A) for b in G)
        sizes[len(B)]=s
        if len(sizes)>1:break
    assert len(sizes)==2
    print('Frobenius independent witnesses',r,p,len(G),sizes)


def verify_frobenius():
    for r,p,f in [(2,3,[1,1]),(7,3,[3]),(11,5,[2]),(2,5,[1]*4),(2,7,[1,1,0]),(2,11,[1]*10),(3,5,[1]*4),(3,7,[1]*6),(3,11,[2,2,1,2,0])]:frobenius(r,p,f)


if __name__=='__main__':
    verify_extensions();verify_abelian();verify_small();verify_frobenius()
    print('ALL INDEPENDENT AUDITS PASS')
