"""Full VD row certificates for all subcubic direct graphs and edge activation.
Proof uses the bounded-multiplicity version of the 2-degenerate theorem.
"""
from itertools import combinations, product
from collections import Counter
from pathlib import Path
import random, subprocess, sys
from two_degenerate_vd_agent43 import (edge,check,extend,add_leaf,add_ear3,add_ear2,direct_move,base,palette_choices)

def freq(H,R):
    return Counter(R[u,v] for u,v in H)

def bounded_ear3(V,H,R,r,s,x,y):
    # The long-ear move uses one old colour on xy. Relabel a colour used <=1 times to r.
    counts=freq(H,R);c=next(c for c in sorted(V) if counts[c]<=1)
    S={(u,v):r if l==c else c if l==r else l for (u,v),l in R.items()}
    return add_ear3(V,H,S,r,s,x,y)

def bounded_two(V,H,solver):
    V=set(V);H=set(H);n=len(V);h=len(H)
    assert n>=5 and h not in (1,2)
    if h==0:return {(u,v):v for u in V for v in V if u!=v}
    if n<=7:
        S=base(V,H,solver)
    else:
        A=adj(V,H);z=min(V,key=lambda u:(len(A[u]),u));N=A[z]
        assert len(N)<=2
        H0={e for e in H if z not in e};V0=V-{z}
        if not N:S=extend(V0,bounded_two(V0,H0,solver),{z})
        elif len(N)==1:
            _,S=add_leaf(V0,H0,bounded_two(V0,H0,solver),next(iter(N)),z)
        else:
            r,s=sorted(N)
            for u,v in [(r,s),(s,r)]:
                if len(A[v]-{z})==1:
                    t=next(iter(A[v]-{z}));B={e for e in H if not set(e)&{z,v}};W=V-{z,v}
                    _,S=bounded_ear3(W,B,bounded_two(W,B,solver),u,t,z,v)
                    break
            else:
                T=(A[r]|A[s])-{r,s,z}
                if len(T)>=2:
                    _,S=add_ear2(V0,H0,bounded_two(V0,H0,solver),r,s,z)
                else:
                    assert len(T)==1 and edge(r,s) in H
                    t=next(iter(T));B={e for e in H if not set(e)&{r,s,z}};W=V-{r,s,z}
                    E,R=bounded_ear3(W,B,bounded_two(W,B,solver),t,t,r,s)
                    u,v=next((u,v) for u,v in [(r,s),(s,r)] if R[v,t]!=t)
                    M,Q=check(V0,E,R);active={v for e in Q for v in e}
                    a=next(a for a in sorted(W-{t}) if M[a] in active-{r,s,t})
                    _,S=direct_move(V0,E,R,u,v,t,a,z)
    check(V,H,S);assert max(freq(H,S).values(),default=0)<=2
    return S

def adj(V,H):
    A={v:set() for v in V}
    for u,v in H:A[u].add(v);A[v].add(u)
    return A

def add_edge_isolate(V,H,R,u,v,z):
    """Activate uv, formerly a red pair, and append an isolated vertex z."""
    M,Q=check(V,H,R);assert len(H)>=3 and edge(u,v) not in H and z not in V
    a,b=R[u,v],R[v,u];N=adj(V,Q)
    if not N[a] and N[b]:u,v,a,b=v,u,b,a
    S=extend(V,R,{z});E=H|{edge(u,v)}
    S[u,v]=S[v,u]=z;S[u,z]=a;S[v,z]=b
    if N[a]:
        c=min(N[a]);assert c!=b
        S[z,u]=c;S[z,v]=a
        for w,l in zip(sorted(V-{u,v}),sorted(V-{a,c})):S[z,w]=l
    else:
        assert not N[b]
        d=next(d for d in sorted(V-{u,v}) if N[M[d]])
        q=M[d];f=min(N[q]);assert len({a,b,q,f})==4
        S[d,z]=q;S[z,u]=z;S[z,v]=a;S[z,d]=f
        for w,l in zip(sorted(V-{u,v,d}),sorted(V-{q,a,f})):S[z,w]=l
    check(V|{z},E,S);return E,S

def add_K2(V,H,R,x,y):
    M,Q=check(V,H,R);assert len(H)>=3 and not {x,y}&V
    N=adj(V,Q);a=next(a for a in sorted(V) if N[M[a]])
    q=M[a];f=min(N[q]);r=min(V-{a})
    S=extend(V,R,{x,y});E=H|{edge(x,y)}
    S[x,y]=S[y,x]=x;S[a,x]=q;S[r,x]=y;S[r,y]=x
    S[x,a]=f;S[x,r]=q;S[y,r]=y
    for w,l in zip(sorted(V-{a,r}),sorted(V-{f,q})):S[x,w]=l
    for w,l in zip(sorted(V-{r}),sorted(V-{q})):S[y,w]=l
    check(V|{x,y},E,S);return E,S

def glue(V,H,R,W,J,T):
    I=V&W;assert len(I)<=1
    if I:
        q=next(iter(I));M,_=check(W,J,T);a=M[q]
        T={p:q if c==a else a if c==q else c for p,c in T.items()}
    U=V|W;S={(u,v):v for u in U for v in U if u!=v};S.update(R);S.update(T)
    check(U,H|J,S);return H|J,S

def degree3_move(V,H,R,N,z):
    """Try every two-edge repair + donor, and three-edge repair without donor."""
    M,Q=check(V,H,R);A=adj(V,H);B=adj(V,Q)
    N=set(N);assert len(N)==3
    for k in (3,2):
        for U in combinations(sorted(N),k):
            for T in product(*(sorted(A[u]-N) for u in U)):
                if len(set(T))!=k:continue
                C=[R[u,t] for u,t in zip(U,T)]
                if len(set(C))!=k:continue
                for E in product(*(sorted(B[c]-set(C)) for c in C)):
                    if len(set(E))!=k:continue
                    used=set(C)|set(E);assert len(used)==2*k
                    if k==3:
                        a=q=f=None
                    else:
                        free=V-N-set(T)
                        donor=next(((a,M[a],f) for a in sorted(free) if M[a] not in used for f in sorted(B[M[a]]-used)),None)
                        if donor is None:continue
                        a,q,f=donor
                    S=extend(V,R,{z});J=H|{edge(z,u) for u in N}
                    for u,t,c,e in zip(U,T,C,E):
                        S[u,t]=S[t,u]=z;S[u,z]=S[z,u]=c;S[t,z]=c;S[z,t]=e
                    if k==2:
                        r=next(iter(N-set(U)));S[z,r]=z;S[a,z]=q;S[z,a]=f
                        slots=V-N-set(T)-{a};labels=V-used-{q,f}
                    else:
                        slots=V-N-set(T);labels=V-used
                    assert len(slots)==len(labels)
                    for w,l in zip(sorted(slots),sorted(labels)):S[z,w]=l
                    check(V|{z},J,S);return S,k
    return None

def cubic(V,H,solver):
    """Connected cubic graphs of order at least 6. Returns witness and mode."""
    V=set(V);H=set(H);n=len(V);A=adj(V,H)
    assert all(len(A[v])==3 for v in V)
    for z in sorted(V,key=lambda z:(sum(edge(u,v) in H for u,v in combinations(A[z],2)),z)):
        N=A[z];W=V-{z};J={e for e in H if z not in e}
        if n==6:return base(V,H,solver),'direct6'
        R=bounded_two(W,J,solver)
        res=degree3_move(W,J,R,N,z)
        if res is not None:return res[0],str(res[1])+'-repair'
        # Exceptional pendant 5-vertex block K2,3 plus one edge.
        for t in N:
            r,s=sorted(N-{t})
            if edge(r,s) not in H:continue
            X=(A[r]&A[s])-{z,r,s}
            if len(X)!=1:continue
            x=next(iter(X))
            if x not in A[t]:continue
            P={r,s,z,x,t};D={e for e in H if set(e)<=P};B=V-(P-{t});J={e for e in H if set(e)<=B}
            if len(D)!=7 or D|J!=H or len(B)<5:continue
            T=base(P,D,solver);R=bounded_two(B,J,solver)
            _,S=glue(B,J,R,P,D,T);return S,'pendant5'
    if n==8:
        return wide_base(V,H,solver),'direct8'
    raise AssertionError(('cubic extension failed',n,sorted(H)))

def wide_base(V,H,solver):
    L=sorted(V);n=len(L);pairs=list(combinations(L,2));h=sum(1<<j for j,p in enumerate(pairs) if p in H)
    out=subprocess.check_output([solver,'--wide',str(n),str(h)],text=True)
    rows=[list(map(int,l.split())) for l in out.splitlines()]
    R={(u,v):L[rows[i][j]] for i,u in enumerate(L) for j,v in enumerate(L) if i!=j};check(V,H,R);return R

def components(V,H):
    A=adj(V,H);unseen=set(V);out=[]
    while unseen:
        C={min(unseen)};stack=list(C);unseen-=C
        while stack:
            u=stack.pop();new=A[u]&unseen;C|=new;unseen-=new;stack.extend(new)
        out.append((C,{e for e in H if set(e)<=C}))
    return out

def certified_piece(W,J,solver):
    if len(W)<=4:return wide_base(W,J,solver)
    if all(len(N)==3 for N in adj(W,J).values()):return cubic(W,J,solver)[0]
    return bounded_two(W,J,solver)

def subcubic(V,H,solver):
    V=set(V);H=set(H);assert len(V)>=5 and len(H) not in (1,2)
    assert max(map(len,adj(V,H).values()),default=0)<=3
    if not H:return {(u,v):v for u in V for v in V if u!=v}
    C=components(V,H)
    exceptional=lambda W,J: (len(W)==4 and len(J)>=5) or len(J)<=2
    idx=next((i for i,(W,J) in enumerate(C) if not exceptional(W,J)),None)
    if idx is not None:
        W,J=C.pop(idx);R=certified_piece(W,J,solver)
    else:
        idx=next((i for i,(W,J) in enumerate(C) if len(W)==4 and len(J)>=5),None)
        if idx is None:return bounded_two(V,H,solver)
        W,J=C.pop(idx);U,K=C.pop(0);W|=U;J|=K;R=wide_base(W,J,solver)
    for U,K in C:
        if not K:R=extend(W,R,U);W|=U;continue
        if len(K)<=2:
            x,y=min(K);J,R=add_K2(W,J,R,x,y);W|={x,y}
            if len(K)==2:
                z=next(iter(U-W));r=next(v for e in K if z in e for v in e if v!=z)
                J,R=add_leaf(W,J,R,r,z);W.add(z)
        elif len(U)==4 and len(K)>=5:
            a=min(W);T=wide_base(U|{a},K,solver);J,R=glue(W,J,R,U|{a},K,T);W|=U
        else:
            T=certified_piece(U,K,solver);J,R=glue(W,J,R,U,K,T);W|=U
    assert W==V and J==H;check(V,H,R);return R

def read_cubic(n,path):
    for line in Path(path).read_text().splitlines():
        assert len(line)==n*(n+1)//2
        H=set();j=0
        for u in range(n):
            for v in range(u,n):
                assert line[j] in '01' and (u!=v or line[j]=='0')
                if line[j]=='1':H.add((u,v))
                j+=1
        yield H

def test(solver,graphdir):
    for n in range(6,15,2):
        ct=Counter()
        for H in read_cubic(n,Path(graphdir)/f'cubic-{n}.txt'):
            V=set(range(n));R,mode=cubic(V,H,solver);check(V,H,R);ct[mode]+=1
        print('cubic base',n,dict(ct),flush=True)
    # K4 with one isolated vertex and 2K4 seeds for disjoint components.
    H=set(combinations(range(4),2));base(set(range(5)),H,solver)
    H|=set(combinations(range(4,8),2));wide_base(set(range(8)),H,solver)
    print('K4 padding and 2K4 seed PASS',flush=True)
    # All exceptional 4-vertex components with each possible small second piece.
    diamond=set(combinations(range(4),2))-{(0,1)};complete=set(combinations(range(4),2))
    seeds=0
    for D in (diamond,complete):
        for U,K in [(set(range(4,5)),set()),(set(range(4,6)),{(4,5)}),(set(range(4,7)),{(4,5),(5,6)}),(set(range(4,8)),{(u+4,v+4) for u,v in diamond}),(set(range(4,8)),{(u+4,v+4) for u,v in complete})]:
            wide_base(set(range(4))|U,D|K,solver);seeds+=1
    print('exceptional-component seeds',seeds,flush=True)
    # Mixtures of all small components plus connected cubic graphs.
    rng=random.Random(434331);mixed=0
    types=[(1,set()),(2,{(0,1)}),(3,{(0,1),(1,2)}),(3,set(combinations(range(3),2))),(4,{(0,1),(1,2),(2,3)}),(4,diamond),(4,complete),(6,next(read_cubic(6,Path(graphdir)/'cubic-6.txt')))]
    for _ in range(120):
        V=set();H=set()
        for k in range(rng.randrange(2,7)):
            n0,J=rng.choice(types);m=len(V);V|=set(range(m,m+n0));H|={(u+m,v+m) for u,v in J}
        if len(V)<5 or len(H) in (1,2):continue
        P=list(V);rng.shuffle(P);H={edge(P[u],P[v]) for u,v in H};R=subcubic(V,H,solver);check(V,H,R);mixed+=1
    print('mixed components',mixed,flush=True)
    # Chained arbitrary edge activation and disjoint K2, starting from a 3-edge path.
    rng=random.Random(434330)
    for trial in range(50):
        V=set(range(5));H={(0,1),(1,2),(2,3)};R=base(V,H,solver)
        for j in range(18):
            if j%3==0:
                x,y=max(V)+1,max(V)+2;H,R=add_K2(V,H,R,x,y);V|={x,y}
            else:
                u,v=rng.choice(sorted(set(combinations(sorted(V),2))-H));z=max(V)+1
                H,R=add_edge_isolate(V,H,R,u,v,z);V.add(z)
            check(V,H,R)
    print('edge activation / disjoint K2 chained tests: 900 PASS',flush=True)
    # Random connected cubic graphs of order 16..80, without external libraries.
    for n in (16,20,30,50,80):
        ct=Counter()
        for _ in range(20):
            V=set(range(n));H={edge(i,(i+1)%n) for i in V}
            while True:
                L=list(V);rng.shuffle(L);M={edge(L[i],L[i+1]) for i in range(0,n,2)}
                if not H&M:break
            H|=M;R,mode=cubic(V,H,solver);check(V,H,R);ct[mode]+=1
        print('random cubic',n,dict(ct),flush=True)
    print('PASS')
if __name__=='__main__':test(*sys.argv[1:])
