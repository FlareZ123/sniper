"""One-pivot local DP for laminar path stitching, with arbitrary local costs.
Profiles are (d,m,full,marked_cluster,unmarked_cluster,empty).
Local optimization is independent of the actual laminar families.
"""
from itertools import product
from math import inf

ZERO = (0,0,0,0,0,0)


def profile(d, F, e=0):
    D = sum(1 << j for j in range(d) if (1 << j) in F)
    U = ((1 << d)-1)^D
    return d,D.bit_count(),int(((1<<d)-1) in F),int(D in F),int(U in F),e


def canonical(P):
    d,m,f,fd,fu,e = P
    D=(1<<m)-1; U=((1<<d)-1)^D
    F={1<<j for j in range(m)}
    for flag,S in ((f,(1<<d)-1),(fd,D),(fu,U)):
        if flag:
            if not S:return None
            F.add(S)
    F=frozenset(F)
    return F if profile(d,F,e)==P else None


def contexts(K, cover):
    for d in range(K+1):
        for m in range(d+1):
            for f,fd,fu in product((0,1), repeat=3):
                for e in range(1+int(not cover)):
                    P=(d,m,f,fd,fu,e)
                    F=canonical(P)
                    if F is not None:yield P,F


def ordered_bad(A,B,H):
    d,m,f,fd,fu,_=A; D,M,F,FD,FU,_=B
    u=d-m; U=D-M
    return m>=2 and m==U and fd and FU and (m+M==H or u+U==H)


def near_bad(A,B,H):
    d,m,f,fd,fu,_=A; D,M,F,FD,FU,_=B
    return (d==D==H-1 and m>=2 and M>=2 and m==D-M and M==d-m
            and fd and fu and FD and FU)


def regimes(H):
    if H:yield 'loose',None
    yield 'plain',None
    if H:
        for m in range(H+1):
            for flags in product((0,1),repeat=3):
                P=(H,m,*flags,0)
                if canonical(P) is not None:yield 'full',P
    if H>=5:
        for m in range(H):
            for flags in product((0,1),repeat=3):
                P=(H-1,m,*flags,0)
                if canonical(P) is not None:yield 'near',P


def advance(st,P,H,mode,pivot,Emax):
    """All valid successors; the pivot tag is an internal existential choice."""
    S,M,e,fcount,used,near=st
    d,m,f,fd,fu,ee=P
    S+=d; M+=m; e+=ee; fcount+=int(H>0 and d==H and f)
    if d>H or S>2*H or M>H or e>Emax or fcount>1:return
    if mode=='loose' and M>=H:return
    if mode in ('plain','near') and H>0 and d==H:return
    if mode=='plain' and H>=5 and d==H-1:
        near+=1
        if near>1:return
    if pivot is None:
        yield S,M,e,fcount,used,near
        return
    if not used and P[:5]==pivot[:5]:
        yield S,M,e,fcount,1,near
    bad=(ordered_bad(P,pivot,H) or ordered_bad(pivot,P,H)) if mode=='full' else near_bad(P,pivot,H)
    if not bad:yield S,M,e,fcount,used,near


def local_optima(children, exterior, K, cover, target, vertex_cap=None,
                 endpoint_cap=None, local_cost=None):
    """Return E -> (cost, z, b, tuple(child payloads)).

    children: sequence of lists of (profile, cost, payload); edge costs included.
    exterior: iterable of exterior profiles.
    local_cost(H,z,b): local cost or inf for prohibited triple; arbitrary table.
    H is nontrivial visit count, z endpoint count, b singleton indicator.
    Caps count visits H+b and endpoint occurrences z+2*b.
    """
    Emax=int(not cover); vc=K if vertex_cap is None else min(K,vertex_cap)
    ec=2*K if endpoint_cap is None else endpoint_cap
    local_cost=local_cost or (lambda H,z,b:z+2*b)
    exterior=tuple(exterior)
    opts=[]
    for ls in children:
        by={}
        for P,cost,payload in ls:
            if cost<by.get(P,(inf,None))[0]:by[P]=(cost,payload)
        opts.append(tuple((P,c,x) for P,(c,x) in by.items()))
    best={}
    for H in range(vc+1):
        options=[tuple(x for x in ls if x[0][0]<=H) for ls in opts]
        if any(not ls for ls in options):continue
        for mode,pivot in regimes(H):
            cur={(0,0,0,0,0,0):(0,None)}
            for ls in options:
                nxt={}
                for st,(cost,trace) in cur.items():
                    for P,c,x in ls:
                        val=cost+c
                        for ns in advance(st,P,H,mode,pivot,Emax):
                            if val<nxt.get(ns,(inf,None))[0]:nxt[ns]=(val,(trace,x))
                cur=nxt
                if not cur:break
            if not cur:continue
            for E in exterior:
                if E[0]>H:continue
                for st,(cost,trace) in cur.items():
                    for q in advance(st,E,H,mode,pivot,Emax):
                        z=2*H-q[0]
                        if not 0<=z<=H:continue
                        dummy=(z,0,0,0,0,0)
                        for w in advance(q,dummy,H,mode,pivot,Emax):
                            S,M,e,fcount,used,_=w
                            if S!=2*H or (M==H)!=(mode!='loose') or used!=int(pivot is not None):continue
                            for b in (0,1):
                                if H+b>vc or z+2*b>ec:continue
                                if target and ((H+b==0 and e==Emax) or (fcount and b==0)):continue
                                val=cost+local_cost(H,z,b)
                                if val<best.get(E,(inf,))[0]:best[E]=(val,z,b,trace)
    ans={}
    for E,(val,z,b,trace) in best.items():
        choices=[]
        while trace is not None:
            trace,x=trace;choices.append(x)
        ans[E]=(val,z,b,tuple(reversed(choices)))
    return ans


def inside_pure(k, F, empty, Epair, target, b):
    """Compute pure family from local pair labels, without rescanning a subtree.
    F and empty describe children only, Epair includes group 0 exterior.
    """
    maps=[{} for _ in F]
    for a,c in Epair:
        if c[0]==0:a,c=c,a
        if a[0]==0 and 1<=c[0]<=len(F):maps[c[0]-1][c[1]]=a[1]
    pure=set(); e=sum(empty)
    for Fi,mp in zip(F,maps):
        available=sum(1<<j for j in mp)
        for A in Fi:
            if A & ~available:continue
            image=sum(1<<out for j,out in mp.items() if A>>j&1)
            assert image and image not in pure
            pure.add(image)
    if target and not b and len(Epair)==k:
        if k:
            A=(1<<k)-1
            assert A not in pure
            pure.add(A)
        else:e+=1
    return frozenset(pure),e


from dataclasses import dataclass

@dataclass(frozen=True)
class Partial:
    cost: object
    k: int
    F: frozenset
    e: int
    pair: tuple
    children: tuple
    b: int
    @property
    def P(self):return profile(self.k,self.F,self.e)


def bounded_optimum(T,K,targets=None,cover=False,edge_cost=None,vertex_cost=None,
                    edge_cap=None,vertex_cap=None,endpoint_cap=None):
    """Exact bounded-load multiset optimum (at most one singleton per vertex).

    T: nonempty tree as a networkx Graph or undirected adjacency mapping.
    edge_cost[frozenset({u,v})](d): arbitrary cost, infinity forbids load.
    vertex_cost[v](H,z,b): arbitrary cost, infinity forbids local load triple.
    Default edge cost zero; default vertex cost z+2*b (twice cardinality).
    Return (cost, endpoint pairs) or (inf,()). No global cardinality cap.
    For monotone costs/constraints choose K=t-1 (weak) or t (cover) and
    discard redundant paths to obtain an unrestricted optimal distinct family.
    """
    from laminar_pairing import witness,obstruction
    if not T:return 0,()
    R=set(T if targets is None else targets)
    ec=edge_cost or {};vc=vertex_cost or {};ce=edge_cap or {};cv=vertex_cap or {};cp=endpoint_cap or {}
    def key(v,w):return frozenset((v,w))
    def toll(v,w,d):return ec.get(key(v,w),lambda d:0)(d)
    root=next(iter(T));parent={root:None};order=[root];kids={}
    for v in order:
        kids[v]=[]
        for w in T[v]:
            if w==parent[v]:continue
            assert w not in parent,'not a tree'
            parent[w]=v;order.append(w);kids[v].append(w)
    assert len(order)==len(T),'disconnected'
    CX=dict(contexts(K,cover));tables={}
    for v in reversed(order):
        p=parent[v];ch=kids[v]
        opts=[]
        for w in ch:
            opts.append([(x.P,x.cost+toll(v,w,x.k),x) for x in tables[w].values()])
        E=[ZERO] if p is None else [x for x in CX if x[0]<=ce.get(key(v,p),K)]
        local=local_optima(opts,E,K,cover,v in R,cv.get(v,K),cp.get(v,2*K),vc.get(v))
        tab={}
        for X,(cost,z,b,choices) in local.items():
            k=X[0];d=[k]+[c.k for c in choices]+[z];F=[CX[X]]+[c.F for c in choices]+[frozenset()]
            live=[i for i,di in enumerate(d) if di]
            raw=witness([d[i] for i in live],[F[i] for i in live]);assert raw is not None
            pair=[((live[a[0]],a[1]),(live[c[0]],c[1])) for a,c in raw]
            A,e=inside_pure(k,[c.F for c in choices],[c.e for c in choices],pair,v in R,b)
            x=Partial(cost,k,A,e,tuple(pair),choices,b)
            assert e+X[5]<=int(not cover) and obstruction([X[:5],x.P[:5]]) is None
            tab[X]=x
        tables[v]=tab
    top=tables[root].get(ZERO)
    if top is None:return inf,()
    # Propagate unique final path labels through the stored local pairing recipes.
    ends=[];stack=[(root,top,())]
    while stack:
        v,x,L=stack.pop();ch=kids[v]
        assert len(L)==x.k and len(ch)==len(x.children)
        out=[[None]*c.k for c in x.children]
        if x.b:ends.append([v,v])
        for a,c in x.pair:
            if c[0]==0:a,c=c,a
            if a[0]==0:label=L[a[1]]
            else:label=len(ends);ends.append([])
            for i,j in (a,c):
                if i==0:continue
                if i==len(ch)+1:ends[label].append(v)
                else:out[i-1][j]=label
        for w,c,Lw in zip(ch,x.children,out):
            assert None not in Lw
            stack.append((w,c,Lw))
    assert all(len(e)==2 for e in ends)
    return top.cost,tuple(map(tuple,ends))


def optimum(T,targets=None,cover=False,**kw):
    """Unrestricted distinct-family optimum for monotone deletion-safe costs.
    Caller must supply coordinatewise nondecreasing local cost tables (including
    infinity) and upper caps. For the default cost, divide by two.
    """
    R=set(T if targets is None else targets);K=max(0,len(R)-int(not cover))
    val,paths=bounded_optimum(T,K,R,cover,**kw)
    if val==inf:return val,paths
    if not R:return val,()
    root=next(iter(T));par={root:None};dep={root:0};order=[root]
    for v in order:
        for w in T[v]:
            if w not in par:par[w]=v;dep[w]=dep[v]+1;order.append(w)
    def route(u,v):
        A={u,v}
        while u!=v:
            if dep[u]>=dep[v]:u=par[u];A.add(u)
            else:v=par[v];A.add(v)
        return A
    dummy=object();blocks=[R|({dummy} if cover else set())];ans=[]
    for path in paths:
        V=route(*path);new=[];split=False
        for B in blocks:
            A=B&V;C=B-V
            if A and C:split=True
            if A:new.append(A)
            if C:new.append(C)
        if split:ans.append(path);blocks=new
        if len(blocks)==len(R)+int(cover):break
    assert len(blocks)==len(R)+int(cover) and len(ans)<=K
    return val,tuple(ans)
