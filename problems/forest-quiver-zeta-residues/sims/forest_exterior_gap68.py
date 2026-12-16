"""Exact independent support-recursion checks for A68 exterior residues."""
import functools, random, math

def prime(p):
    return p>=2 and all(p%d for d in range(2,math.isqrt(p)+1))

def prime_factors(k):
    return [p for p in range(2,k+1) if k%p==0 and prime(p)]

def field(K):
    ell=K+1
    while not prime(ell): ell+=K
    ps=prime_factors(ell-1)
    g=next(g for g in range(2,ell) if all(pow(g,(ell-1)//p,ell)!=1 for p in ps))
    return ell,pow(g,(ell-1)//K,ell)

def comps(mask,adj):
    out=[]
    while mask:
        x=mask&-mask; seen=0; todo=x
        while todo:
            b=todo&-todo;todo-=b
            if seen&b:continue
            seen|=b;todo|=adj[b.bit_length()-1]&mask&~seen
        out.append(seen);mask^=seen
    return out

def submasks(mask):
    s=mask
    while s:
        yield s;s=(s-1)&mask

def make(n,edges,w,r):
    M=sum(w); adj=[0]*n;pred=[0]*n;out=[0]*n
    for a,b in edges:
        adj[a]|=1<<b;adj[b]|=1<<a;pred[b]|=1<<a;out[a]+=1
    E=[w[i]+M*r*(1-out[i]) for i in range(n)]
    return adj,pred,E

def connected_ideals(A,adj,pred):
    return [s for s in submasks(A) if all(not(s>>i&1 and pred[i]&A&~s) for i in range(len(adj))) and len(comps(s,adj))==1]

def G_eval(A,adj,pred,z,ell):
    @functools.lru_cache(None)
    def zp(s):return math.prod(z[i] for i in range(len(z)) if s>>i&1)%ell
    @functools.lru_cache(None)
    def G(s):
        if not s:return 1
        cs=comps(s,adj)
        if len(cs)>1:return math.prod(G(c) for c in cs)%ell
        numer=1
        for b in submasks(s):
            if b==s or any(b>>i&1 and pred[i]&s&~b for i in range(len(z))):continue
            numer+=zp(b)*G(b)
        return numer*pow((1-zp(s))%ell,-1,ell)%ell
    return G(A)

def pole_eval(A, specials, adj,pred,z,ell):
    # Positive support decomposition, not nested/disjoint-family enumeration.
    # Return regular value if no special ideal occurs, else the coefficient
    # after multiplying by the common isolated denominator.
    @functools.lru_cache(None)
    def zp(s):return math.prod(z[i] for i in range(len(z)) if s>>i&1)%ell
    @functools.lru_cache(None)
    def has(s):return any(s&J==J for J in specials)
    @functools.lru_cache(None)
    def G(s):
        if not s:return 1
        cs=comps(s,adj)
        if len(cs)>1:
            assert sum(has(c) for c in cs)<=1
            return math.prod(G(c) for c in cs)%ell
        numer=int(not has(s) or s in specials)
        for b in submasks(s):
            if b==s or any(b>>i&1 and pred[i]&s&~b for i in range(len(z))):continue
            if has(s) and s not in specials and not has(b):continue
            numer+=zp(b)*G(b)
        if s in specials:
            assert zp(s)==1
            return numer%ell
        return numer*pow((1-zp(s))%ell,-1,ell)%ell
    return (1-zp(A))*G(A)%ell

def general_residue(T,J,edges,adj,pred,z,ell):
    ans=(1-math.prod(z))%ell
    for a,b in edges:
        if J>>a&1 and J>>b&1:
            cutadj=adj.copy();cutadj[a]^=1<<b;cutadj[b]^=1<<a
            side=next(c for c in comps(J,cutadj) if c>>a&1)
            ans=ans*pow((1-math.prod(z[i] for i in range(len(z)) if side>>i&1))%ell,-1,ell)%ell
    for P in comps(T^J,adj):
        ans=ans*G_eval(P,adj,pred,z,ell)%ell
    return ans

def path_order(P,J,edges,adj):
    i=next(i for i in range(len(adj)) if P>>i&1 and adj[i]&J)
    path=[i]
    while True:
        nb=adj[path[-1]]&P&~sum(1<<j for j in path)
        if not nb:break
        assert nb&(nb-1)==0
        path.append(nb.bit_length()-1)
    assert sum(1<<i for i in path)==P
    orient=tuple((a,b) in edges for a,b in zip(path,path[1:]))
    return path,orient

def simple(orient):
    return all(orient) or (len(orient)>=2 and orient[-2:]==(False,True) and all(orient[:-2]))

def counterexample():
    edges=[(0,1),(0,2),(0,3),(0,4),(5,4),(6,5),(6,7)]
    w=[1,1,1,1,1,1,1,3];adj,pred,E=make(8,edges,w,1)
    assert E==[-29,11,11,11,11,1,-9,13]
    K=29;ell=59;X=17;M=10
    assert pow(X,K,ell)==1 and X!=1 and pow(X,M,ell)==71%ell
    assert pow(71,K,ell)==1 and 71%ell!=1 and prime(K) and prime(ell) and prime(71)
    z=[pow(X,-e,ell) for e in E]
    P=sum(1<<i for i in [4,5,6,7]);T=(1<<8)-1;J=1
    CI=connected_ideals(T,adj,pred)
    assert [A for A in CI if sum(E[i] for i in range(8) if A>>i&1)%K==0]==[J]
    assert G_eval(P,adj,pred,z,ell)==0
    assert general_residue(T,J,edges,adj,pred,z,ell)==0
    assert pole_eval(T,[J],adj,pred,z,ell)==0

def check():
    rng=random.Random(6804081)
    counts=dict(residues=0,with_internal_sink=0,qualifying_simple=0,simple_fork=0,ties=0,zero_general=0,gap_L3=0,gap_L4=0)
    for rep in range(500):
        n=rng.randrange(5,11)
        undir=[(i,rng.randrange(i)) for i in range(1,n)]
        deg=[sum(i in e for e in undir) for i in range(n)]
        L=deg.count(1)
        if L<3:continue
        edges=[]
        for a,b in undir:
            if deg[a]==1:edges.append((b,a))
            elif deg[b]==1:edges.append((a,b))
            else:edges.append((a,b) if rng.randrange(2) else (b,a))
        w=[rng.randrange(1,8) for _ in range(n)]
        r=rng.randrange(1,6);M=sum(w);B=r*(L-1)-1
        adj,pred,E=make(n,edges,w,r);T=(1<<n)-1
        CI=connected_ideals(T,adj,pred)
        es={J:sum(E[i] for i in range(n) if J>>i&1) for J in CI}
        levels={}
        for J in CI:
            if J!=T and len(comps(T^J,adj))==L:levels.setdefault(-es[J],[]).append(J)
        for K,Js in levels.items():
            assert all(es[A]%K or A in Js for A in CI)
            ell,X=field(K);z=[pow(X,-e,ell) for e in E]
            direct=pole_eval(T,Js,adj,pred,z,ell)
            predicted=sum(general_residue(T,J,edges,adj,pred,z,ell) for J in Js)%ell
            assert direct==predicted,(n,edges,w,r,K,Js,direct,predicted)
            counts["residues"]+=1
            counts["with_internal_sink"]+=any(deg[i]>1 and all(a!=i for a,b in edges) for i in range(n))
            counts["ties"]+=len(Js)>1
            counts["zero_general"]+=direct==0
            if len(Js)==1:
                J=Js[0];orients=[path_order(P,J,edges,adj)[1] for P in comps(T^J,adj)]
                if all(simple(o) for o in orients):
                    assert direct!=0
                    counts["qualifying_simple"]+=1
                    counts["simple_fork"]+=any(False in o for o in orients)
        leaves=sorted([i for i in range(n) if deg[i]==1],key=lambda i:w[i])
        S=sum(w[i] for i in leaves)
        if L==3 and r>=3:
            K=(r-1)*M+S-w[leaves[-1]]
            Js=[T^(sum(1<<j for j in leaves if j!=i)) for i in leaves if w[i]==w[leaves[-1]]]
            assert set(A for A in CI if es[A]%K==0)==set(Js)
            assert 2*K<(2*r-1)*M+S<3*K
            counts["gap_L3"]+=1
        if L==4 and r==1:
            K=M+S-w[leaves[-1]]
            Js=[T^(sum(1<<j for j in leaves if j!=i)) for i in leaves if w[i]==w[leaves[-1]]]
            if 2*K not in levels:
                assert set(A for A in CI if es[A]%K==0)==set(Js)
                assert K<(2*M+S)<3*K and 2*M+S!=2*K
                counts["gap_L4"]+=1
    counterexample()
    assert counts==dict(residues=1060,with_internal_sink=235,qualifying_simple=1014,simple_fork=83,ties=20,zero_general=0,gap_L3=95,gap_L4=24)
    print("PASS",counts,"explicit long-fork zero")

if __name__=="__main__":
    check()
