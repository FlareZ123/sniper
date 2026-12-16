"""Signed degree-modular parity-factor proximity and bounded exact search.
Edge (u,v,sign): first end bit x, second x XOR (sign<0).
Loops have distinct indexed halves. NetworkX supplies the matching oracle.
"""
from collections import defaultdict, Counter
from itertools import product
import random
import networkx as nx


def counts(n,E,x):
    d=[0]*n;r=[0]*n
    for (u,v,s),b in zip(E,x):
        d[u]+=1;d[v]+=1;r[u]+=b;r[v]+=b^(s<0)
    return d,r


def factor(n,E,p,exact=None):
    """Signed parity-factor via exact incidence-slot perfect matching."""
    exact=exact or {};A=[];back=[];pp=list(p);N=n
    for u,v,s in E:
        back.append(len(A))
        if s==1:A.append((u,v))
        else:A.extend([(u,N),(N,v)]);pp.append(1);N+=1
    inc=[[] for _ in range(N)];G=nx.Graph()
    for i,(u,v) in enumerate(A):
        a,b=2*i,2*i+1;G.add_edge(a,b);inc[u].append(a);inc[v].append(b)
    off=2*len(A)
    for v in range(N):
        d=len(inc[v]);g=pp[v];f=d-(d-pp[v])%2
        if v in exact:g=f=exact[v]
        if not (0<=g<=f<=d and g%2==pp[v] and f%2==pp[v]):return None
        sl=list(range(off,off+f));off+=f;G.add_nodes_from(sl)
        G.add_edges_from((a,b) for a in inc[v] for b in sl)
        G.add_edges_from((sl[i],sl[j]) for i in range(g,f) for j in range(i+1,f))
    M=nx.max_weight_matching(G,maxcardinality=True)
    if len(M)*2!=len(G):return None
    mate={a:b for e in M for a,b in (e,e[::-1])}
    X=[int(mate[2*i]!=2*i+1) for i in range(len(A))]
    x=[X[i] for i in back];d,r=counts(n,E,x)
    assert [v%2 for v in r]==list(p) and all(r[v]==a for v,a in exact.items())
    return x


def surplus_trails(n,E,F,G,marks,exact=()):
    """Pair opposite halves at exact/marked vertices, arbitrary even pairing elsewhere."""
    inc=[[] for _ in range(n)];owner={};sgn={};pair={};ends=[]
    for i,((u,v,s),b,c) in enumerate(zip(E,F,G)):
        if b==c:continue
        for h,w,bb in ((2*i,u,b),(2*i+1,v,b^(s<0))):
            inc[w].append(h);owner[h]=w;sgn[h]=2*bb-1
    M=set(marks);Z=set(exact);assert not M&Z
    for v,hh in enumerate(inc):
        assert len(hh)%2==0
        if v in M or v in Z:
            plus=[h for h in hh if sgn[h]==1];minus=[h for h in hh if sgn[h]==-1]
            for a,b in zip(plus,minus):pair[a]=b;pair[b]=a
            rest=plus[len(minus):]+minus[len(plus):]
            if v in Z:assert not rest
            ends+=rest
        else:
            for a,b in zip(hh[::2],hh[1::2]):pair[a]=b;pair[b]=a
    trails=[];seen=set()
    for h in ends:
        if h in seen:continue
        cur=h;es=[]
        while True:
            assert cur not in seen and (cur^1) not in seen
            seen.update((cur,cur^1));es.append(cur//2);cur^=1
            if cur not in pair:break
            cur=pair[cur]
        assert owner[h] in M and owner[cur] in M
        trails.append((owner[h],owner[cur],es))
    return trails


def zero_subset(trails,marks,m=4,limit=None,groups=None):
    """Nonempty subset with degree vector in the permitted subgroup."""
    loc={v:i for i,v in enumerate(marks)};k=len(marks);zero=(0,)*k
    L=len(trails) if limit is None else min(len(trails),limit)
    def permitted(a):
        if groups is None:return not any(a)
        return all({a[loc[v]] for v in g} in ({0},{2}) for g in groups)
    dp={zero:0}
    for i,(u,v,_) in enumerate(trails[:L]):
        a=[0]*k;a[loc[u]]+=1;a[loc[v]]+=1;nxt={}
        for b,S in dp.items():
            c=tuple((x+y)%m for x,y in zip(a,b));ss=S|(1<<i)
            if permitted(c):return [j for j in range(i+1) if ss>>j&1]
            if c not in dp:nxt[c]=ss
        dp.update(nxt)
    return None


def radius(k,m=4):
    return 2*((m-1)*(k-1)+m//2-1) if k else 0


def quotient_radius(groups):
    k=sum(map(len,groups));c=len(groups);eps=int(any(len(g)%2 for g in groups))
    return 2*(3*k-2-2*c+eps) if k else 0


def normalize_relative(n,E,F,G,marks,exact=(),m=4,groups=None):
    """Reference-close witness preserving modular or common-high comparisons."""
    assert m>=2 and not m&(m-1)
    F=list(F);_,r0=counts(n,E,G);_,r1=counts(n,E,F)
    assert all((a-b)%2==0 for a,b in zip(r0,r1))
    assert all(r0[v]==r1[v] for v in exact)
    if groups is not None:assert m==4 and sorted(v for g in groups for v in g)==sorted(marks)
    k=len(marks);B=radius(k,m) if groups is None else quotient_radius(groups)
    while True:
        d,r=counts(n,E,F);dist=sum(abs(r[v]-r0[v]) for v in marks)
        if dist<=B:break
        ts=surplus_trails(n,E,F,G,marks,exact);assert 2*len(ts)==dist
        sel=zero_subset(ts,marks,m,limit=B//2+1,groups=groups);assert sel is not None
        for j in sel:
            for i in ts[j][2]:F[i]^=1
        _,r=counts(n,E,F);assert sum(abs(r[v]-r0[v]) for v in marks)<dist
    _,r=counts(n,E,F);assert all((a-b)%2==0 for a,b in zip(r,r1))
    assert all(r[v]==r1[v] for v in exact)
    if groups is None:assert all((r[v]-r1[v])%m==0 for v in marks)
    else:
        for g in groups:assert len({(r[v]-r1[v])%4 for v in g})==1
    return F


def normalize_even(n,E,F,marks,zero=(),m=4):
    """Absolute spin bound in even signed graphs via complement."""
    F=list(F);d,r0=counts(n,E,F);assert all(a%2==0 for a in d)
    assert all(2*r0[v]==d[v] for v in zero)
    k=len(marks);B=radius(k,m)+2 if k else 0;point=max(m,(m-1)*k-1) if k else 0
    while True:
        _,r=counts(n,E,F);s=[2*a-b for a,b in zip(r,d)];dist=sum(abs(s[v]) for v in marks)
        if dist<=B and all(abs(s[v])<=point for v in marks):break
        ts=surplus_trails(n,E,F,[1-b for b in F],marks,zero);assert 2*len(ts)==dist
        sel=None;by=defaultdict(list)
        for j,(u,v,_) in enumerate(ts):by[tuple(sorted((u,v)))].append(j)
        for (u,v),js in by.items():
            q=m//2 if u==v else m
            if len(js)>=q and max(abs(s[u]),abs(s[v]))>point:sel=js[:q];break
        if sel is None:
            assert dist>B
            A=nx.Graph();A.add_edges_from((u,v) for u,v,_ in ts)
            for C in nx.connected_components(A):
                js=[j for j,(u,v,_) in enumerate(ts) if u in C];D=radius(len(C),m)//2+1
                if len(js)>D:
                    S=zero_subset([ts[j] for j in js],sorted(C),m,limit=D)
                    assert S is not None;sel=[js[j] for j in S];break
            assert sel is not None
        for j in sel:
            for i in ts[j][2]:F[i]^=1
        _,r=counts(n,E,F);assert sum(abs(2*r[v]-d[v]) for v in marks)<dist
    _,r=counts(n,E,F);assert all((a-b)%2==0 for a,b in zip(r,r0))
    assert all((r[v]-r0[v])%m==0 for v in marks) and all(r[v]==r0[v] for v in zero)
    return F


def budget_vectors(opts,B):
    x=[]
    def rec(i,left):
        if i==len(opts):yield tuple(x);return
        for a,b in opts[i]:
            if b<=left:x.append(a);yield from rec(i+1,left-b);x.pop()
    yield from rec(0,B)


def modular_factor(n,E,p,residue,exact=None,m=4):
    """Exact FPT signed degree-modular factor, any degrees, loops and signs."""
    exact=dict(exact or {});assert not set(residue)&set(exact)
    assert m>=2 and not m&(m-1)
    if any(a%2!=p[v] for v,a in residue.items()):return None
    G=factor(n,E,p,exact)
    if G is None:return None
    d,r0=counts(n,E,G);marks=list(residue);B=radius(len(marks),m)
    opts=[[(a,abs(a-r0[v])) for a in range(max(0,r0[v]-B),min(d[v],r0[v]+B)+1) if a%m==residue[v]%m] for v in marks]
    for a in budget_vectors(opts,B):
        F=factor(n,E,p,{**exact,**dict(zip(marks,a))})
        if F is not None:return F
    return None


def sector(n,E,p,J,offset):
    """Exact fixed-middle C8 palette for comparison values r_v+offset[v] mod4."""
    D=nx.Graph();D.add_edges_from((u,v) for u,v in J if (p[u]+offset[u]-p[v]-offset[v])%2==0)
    if not nx.is_bipartite(D):return None
    G=factor(n,E,p)
    if G is None:return None
    groups=[sorted(C) for C in nx.connected_components(D)];marks=[v for g in groups for v in g];B=quotient_radius(groups)
    if not marks:return G
    d,r=counts(n,E,G);opts=[]
    for v in marks:opts.append([(a,abs(a-r[v])) for a in range(max(0,r[v]-B),min(d[v],r[v]+B)+1) if a%2==p[v]])
    idx={v:i for i,v in enumerate(marks)}
    for a in budget_vectors(opts,B):
        if any((a[idx[u]]+offset[u]-a[idx[v]]-offset[v])%4==0 for u,v in D.edges):continue
        F=factor(n,E,p,dict(zip(marks,a)))
        if F is not None:return F
    return None


def brute(n,E,p,residue,exact,m):
    for x in product((0,1),repeat=len(E)):
        d,r=counts(n,E,x)
        if all(a%2==b for a,b in zip(r,p)) and all(r[v]==a for v,a in exact.items()) and all(r[v]%m==a%m for v,a in residue.items()):return x
    return None


def tests(seed=12157):
    R=random.Random(seed);st=Counter()
    for _ in range(1200):
        n=R.randrange(1,7);E=[(R.randrange(n),R.randrange(n),R.choice((-1,1))) for _ in range(R.randrange(0,12))]
        G=[R.randrange(2) for _ in E];d,r=counts(n,E,G);p=[a%2 for a in r]
        vs=list(range(n));R.shuffle(vs);k=R.randrange(n+1);marks=vs[:k]
        exact={v:r[v] for v in vs[k:] if R.randrange(3)==0};m=R.choice((2,4,8));res={v:R.randrange(m//2)*2+p[v] for v in marks}
        X=modular_factor(n,E,p,res,exact,m);Y=brute(n,E,p,res,exact,m)
        assert (X is None)==(Y is None),(n,E,p,res,exact,m)
        if Y is not None:
            Z=normalize_relative(n,E,Y,G,marks,exact,m);_,zz=counts(n,E,Z);assert sum(abs(zz[v]-r[v]) for v in marks)<=radius(k,m)
        st['arbitrary']+=1;st['feasible']+=Y is not None
    for _ in range(1000):
        n=R.randrange(1,9);E=[]
        for j in range(R.randrange(1,15)):
            cyc=[R.randrange(n) for _ in range(R.randrange(1,7))]
            E.extend((u,v,R.choice((-1,1))) for u,v in zip(cyc,cyc[1:]+cyc[:1]))
        F=[R.randrange(2) for _ in E];d,r=counts(n,E,F);s=[2*a-b for a,b in zip(r,d)]
        vs=list(range(n));R.shuffle(vs);k=R.randrange(1,n+1);marks=vs[:k];zero=[v for v in vs[k:] if s[v]==0];m=R.choice((2,4,8))
        X=normalize_even(n,E,F,marks,zero,m);_,r2=counts(n,E,X);s2=[2*a-b for a,b in zip(r2,d)]
        assert sum(abs(s2[v]) for v in marks)<=radius(k,m)+2 and all(abs(s2[v])<=max(m,(m-1)*k-1) for v in marks)
        st['even']+=1;st['improved']+=sum(abs(s2[v]) for v in marks)<sum(abs(s[v]) for v in marks)
    for _ in range(600):
        n=R.randrange(2,7);E=[(R.randrange(n),R.randrange(n),R.choice((-1,1))) for _ in range(R.randrange(1,11))]
        G=[R.randrange(2) for _ in E];d,r=counts(n,E,G);p=[a%2 for a in r];off=[R.randrange(4) for _ in range(n)]
        J=[(u,v) for u in range(n) for v in range(u+1,n) if R.randrange(4)==0]
        F=sector(n,E,p,J,off);yes=False
        for x in product((0,1),repeat=len(E)):
            _,rr=counts(n,E,x)
            if all(a%2==b for a,b in zip(rr,p)) and all((rr[u]+off[u]-rr[v]-off[v])%4 for u,v in J):yes=True;break
        assert (F is not None)==yes
        if F is not None:
            D=nx.Graph();D.add_edges_from((u,v) for u,v in J if (p[u]+off[u]-p[v]-off[v])%2==0)
            groups=[sorted(C) for C in nx.connected_components(D)];marks=[v for g in groups for v in g]
            X=normalize_relative(n,E,F,G,marks,groups=groups);_,rr=counts(n,E,X)
            assert all((rr[u]+off[u]-rr[v]-off[v])%4 for u,v in J)
        st['sectors']+=1;st['sector_yes']+=yes
    E=[(0,0,1)]+[(0,1,1)]*3+[(0,2,1)]*3+[(1,2,1)]
    feasible=[]
    for x in product((0,1),repeat=len(E)):
        d,r=counts(3,E,x);s=[2*a-b for a,b in zip(r,d)]
        if [a%8 for a in s]==[0,4,4]:feasible.append(s)
    assert feasible==[[-8,-4,-4],[8,4,4]],feasible
    print(dict(st),'sharp3',feasible)

if __name__=='__main__':tests()
