"""Literal constructive regression for the 2-degenerate direct-graph theorem.
H contains direct edges, not the subdivided pairs.  Vertex and color sets agree.
The small-base solver emits rows; this code independently checks those rows.
"""
from itertools import combinations
import random, subprocess, sys

def edge(u,v):
    assert u!=v
    return tuple(sorted((u,v)))

def check(V,H,R):
    V=set(V); M={}; used=set()
    assert set(R)=={(u,v) for u in V for v in V if u!=v}
    for u in V:
        C=[R[u,v] for v in V-{u}]
        assert len(set(C))==len(V)-1 and set(C)<=V
        M[u]=next(iter(V-set(C)))
    assert len(set(M.values()))==len(V)
    for u,v in combinations(sorted(V),2):
        a,b=R[u,v],R[v,u]
        if (u,v) in H: assert a==b
        else:
            assert a!=b
            p=edge(a,b); assert p not in used;used.add(p)
    Q=set(combinations(sorted(V),2))-used
    assert len(Q)==len(H)
    for c in V:
        assert sum(c in e for e in Q)==2*sum(R[u,v]==c for u,v in H)
    return M,Q

def extend(V,R,W):
    return {(u,v):R[u,v] if u in V and v in V else v for u in V|W for v in V|W if u!=v}

def add_leaf(V,H,R,r,z):
    M,Q=check(V,H,R)
    active={v for e in Q for v in e}
    a=next(a for a in sorted(V-{r}) if M[a] in active)
    q=M[a];c=next(v for e in sorted(Q) if q in e for v in e if v!=q)
    fixed={q:r,c:a};fixed.update(zip(sorted(V-set(fixed)),sorted(V-set(fixed.values()))))
    S=extend(V,{k:fixed[v] for k,v in R.items()},{z})
    S[z,r]=z;S[a,z]=r
    E=H|{edge(r,z)};check(V|{z},E,S);return E,S

def add_ear3(V,H,R,r,s,x,y):
    S=extend(V,R,{x,y});E=H|{edge(r,x),edge(x,y),edge(s,y)}
    S[x,r]=x;S[y,s]=y;S[x,y]=S[y,x]=r
    if r!=s:S[y,r]=s
    check(V|{x,y},E,S);return E,S

def palette_choices(Q,c,q):
    if c==q:return None
    N=lambda u:{v for e in Q if u in e for v in e if v!=u}
    return next(((e,f) for e in sorted(N(c)-{q}) for f in sorted(N(q)-{c,e})),None)

def direct_move(V,H,R,r,s,t,a,z):
    # r,s new direct neighbors; st old direct edge; a old red donor.
    M,Q=check(V,H,R);c=R[s,t];q=M[a]
    ef=palette_choices(Q,c,q);assert ef is not None
    e,f=ef
    assert len({c,q,e,f})==4 and edge(c,e) in Q and edge(q,f) in Q
    S=extend(V,R,{z});E=H|{edge(r,z),edge(s,z)}
    S[s,t]=S[t,s]=z
    S[s,z]=S[z,s]=c
    S[z,r]=z
    S[t,z]=c;S[z,t]=e
    S[a,z]=q;S[z,a]=f
    slots=sorted(V-{r,s,t,a});labels=sorted(V-{q,c,e,f})
    assert len(slots)==len(labels)
    for v,l in zip(slots,labels):S[z,v]=l
    M2,Q2=check(V|{z},E,S)
    assert M2[z]==q and M2[a]==z
    assert all(M2[v]==M[v] for v in V-{a})
    return E,S

def add_ear2(V,H,R,r,s,z):
    M,Q=check(V,H,R)
    candidates=[]
    for u,v in [(r,s),(s,r)]:
        for t in sorted(V-{u,v}):
            if edge(v,t) in H:candidates.append((u,v,t))
    for u,v,t in candidates:
        c=R[v,t]
        for a in sorted(V-{u,v,t}):
            if palette_choices(Q,c,M[a]) is not None:
                return direct_move(V,H,R,u,v,t,a,z)
    raise AssertionError(('no donor',V,H,r,s,M,Q,candidates))

def base(V,H,solver):
    L=sorted(V);n=len(L);assert 5<=n<=7
    pairs=list(combinations(L,2));h=sum(1<<j for j,p in enumerate(pairs) if p in H)
    out=subprocess.check_output([solver,'--one',str(n),str(h)],text=True)
    rows=[list(map(int,l.split())) for l in out.splitlines()]
    R={(u,v):L[rows[i][j]] for i,u in enumerate(L) for j,v in enumerate(L) if i!=j}
    check(V,H,R);return R

def construct(V,H,solver,stats):
    V=set(V);H=set(H);n=len(V);h=len(H)
    assert n>=5 and h not in (1,2)
    if h==0:return {(u,v):v for u in V for v in V if u!=v}
    if n<=7:
        stats['base']+=1;return base(V,H,solver)
    A={u:{v for e in H if u in e for v in e if v!=u} for u in V}
    z=min(V,key=lambda u:(len(A[u]),u));N=A[z]
    assert len(N)<=2
    H0={e for e in H if z not in e};V0=V-{z}
    if len(N)==0:
        stats['isolate']+=1;S=extend(V0,construct(V0,H0,solver,stats),{z})
    elif len(N)==1:
        assert len(H0)>=3
        stats['leaf']+=1;_,S=add_leaf(V0,H0,construct(V0,H0,solver,stats),next(iter(N)),z)
    else:
        r,s=sorted(N)
        # The minimum degree is two, so each endpoint has at least one old neighbor.
        for u,v in [(r,s),(s,r)]:
            if len(A[v]-{z})==1:
                t=next(iter(A[v]-{z}));B={e for e in H if z not in e and v not in e};W=V-{z,v}
                stats['ear3']+=1;_,S=add_ear3(W,B,construct(W,B,solver,stats),u,t,z,v)
                break
        else:
            T=(A[r]|A[s])-{r,s,z}
            if len(T)>=2:
                stats['ear2']+=1;_,S=add_ear2(V0,H0,construct(V0,H0,solver,stats),r,s,z)
            else:
                assert len(T)==1 and edge(r,s) in H
                t=next(iter(T));B={e for e in H if not set(e)&{r,s,z}};W=V-{r,s,z}
                assert len(B)>=3 and len(W)>=5
                stats['diamond']+=1;E,R=add_ear3(W,B,construct(W,B,solver,stats),t,t,r,s)
                # Triangle colors r,s,t; choose direct edge to t with color != t.
                u,v=next((u,v) for u,v in [(r,s),(s,r)] if R[v,t]!=t)
                M,Q=check(V0,E,R);active={v for e in Q for v in e}
                a=next(a for a in sorted(W-{t}) if M[a] in active-{r,s,t})
                _,S=direct_move(V0,E,R,u,v,t,a,z)
    check(V,H,S);return S

def main():
    solver=sys.argv[1];rng=random.Random(434329)
    stats={k:0 for k in ('base','isolate','leaf','ear3','ear2','diamond')}
    # Exercise all connected shapes, disjoint components, and arbitrary labels.
    for n in (8,9,12,20,40):
        for _ in range(80):
            H={edge(u,v) for u in range(n) for v in rng.sample(range(u),rng.randrange(min(2,u)+1))}
            p=list(range(n));rng.shuffle(p);H={edge(p[u],p[v]) for u,v in H}
            if len(H) not in (1,2):construct(set(range(n)),H,solver,stats)
    # Pendant diamonds glued to earlier nontrivial graphs.  The labels make
    # the tip z the first degree-two vertex whenever no lower degree exists.
    for n in (8,9,12,20):
        for _ in range(15):
            W=set(range(3,n)); L=sorted(W);B={edge(L[i],L[(i+1)%len(L)]) for i in range(len(L))}
            for i in range(2,len(L)):
                if rng.randrange(2):B.add(edge(L[i],L[i-2]))
            # Keep the cycle plus at most one chord: the latter cannot create a 3-core.
            if len(B)>len(L)+1:B={edge(L[i],L[(i+1)%len(L)]) for i in range(len(L))}|{edge(L[0],L[2])}
            t=L[0];H=B|{edge(1,2),edge(1,t),edge(2,t),edge(0,1),edge(0,2)}
            construct(set(range(n)),H,solver,stats)
    assert all(stats.values()),stats
    print('induction operations checked:',stats)
    print('PASS')
if __name__=='__main__':main()
