"""Exact weak vertex-separating path systems on spiders; Agent 38.
Python 3, no dependencies. Legs are positive lengths, vertices (arm,depth),
hub (-1,0). Paths are endpoint pairs. Run --test for exact small checks.
"""
from collections import Counter, defaultdict
from heapq import heapify, heappop, heappush


def choices(t, q):
    """(central incidences, local paths, uncovered, singleton demand, exposed)."""
    for e in (0, 1):
        u = t-e
        if u == 0:
            yield 0, 0, e, 0, False
            continue
        for a in range(q+1):
            if a == 0:
                yield 0, (u+2)//2, e, 0, False
            else:
                if u <= a and a < q:
                    yield a, 0, e, int(u == a), True
                if u > a and (u-a) % 2 == 0 and a < q:
                    yield a, (u-a)//2, e, int(a == 1), True
                yield a, max(1, (u-a+2)//2), e, 0, False


def optimum(legs, cover=False):
    """Return minimum count and one optimal numerical configuration."""
    assert all(t >= 1 for t in legs)
    local = [(0, (t+2)//2, 0, 0, False) for t in legs]
    best = sum(z[1] for z in local)+int(cover)
    win = (int(cover), local)
    for q in range(1, best+1):
        dp = {(0, 0, 0): (0, None)}
        for t in legs:
            nxt = {}
            opts = list(choices(t,q))
            for (A,D,E), (cost, trail) in dp.items():
                for a,p,e,d,x in opts:
                    key = (A+a,D+d,E+e)
                    val = cost+p
                    if key[0]>2*q or key[1]>q or key[2]>(not cover):
                        continue
                    if val+q>=best:
                        continue
                    if key not in nxt or val<nxt[key][0]:
                        nxt[key] = (val, (trail,(a,p,e,d,x)))
            dp = nxt
            if not dp:
                break
        if dp:
            c,w = min(dp.values(), key=lambda z:z[0])
            if c+q < best:
                trail=[]
                while w is not None:
                    w,choice=w
                    trail.append(choice)
                best,win = c+q,(q,trail[::-1])
    return best,win


def central_pairing(q, cfg):
    """Pair half-edges; each demanded real vertex marks one stub."""
    m=len(cfg)
    degrees=[z[0] for z in cfg]
    degrees += [1]*(2*q-sum(degrees))
    demand=[z[3] for z in cfg]+[0]*(len(degrees)-m)
    exposed=[z[4] for z in cfg]+[False]*(len(degrees)-m)
    D=sum(demand)
    marks=[(i,0) for i in range(len(degrees)) if demand[i]]
    U={i:[(i,j) for j in range(demand[i],degrees[i])] for i in range(len(degrees))}
    R=q-D
    lo=[max(0,len(U[i])-R) for i in U]
    hi=[min(len(U[i]),D-demand[i]) for i in U]
    assert all(l<=h for l,h in zip(lo,hi)) and sum(lo)<=D<=sum(hi)
    x=lo[:]; extra=D-sum(x)
    for i in U:
        k=min(extra,hi[i]-x[i]); x[i]+=k;extra-=k
    assert extra==0
    selected=[s for i in U for s in U[i][:x[i]]]
    edges=[]
    for mark in marks:
        pos=next((j for j,s in enumerate(selected) if s[0]!=mark[0]),None)
        if pos is None:
            s=selected.pop()
            j=next(j for j,(p,t) in enumerate(edges) if t[0]!=mark[0])
            p,t=edges[j]
            assert p[0]!=s[0]
            edges[j]=(p,s);edges.append((mark,t))
        else:
            edges.append((mark,selected.pop(pos)))
    assert not selected
    rem={i:U[i][x[i]:] for i in U}
    heap=[(-len(s),i) for i,s in rem.items() if s];heapify(heap)
    while heap:
        _,i=heappop(heap);_,j=heappop(heap)
        edges.append((rem[i].pop(),rem[j].pop()))
        for k in (i,j):
            if rem[k]:heappush(heap,(-len(rem[k]),k))
    def marked(s):return bool(demand[s[0]] and s[1]==0)
    while True:
        adj=defaultdict(set)
        for s,t in edges:adj[s[0]].add(t[0]);adj[t[0]].add(s[0])
        bad=next(((i,j) for i in adj for j in adj[i] if i<j and exposed[i] and exposed[j] and adj[i]=={j} and adj[j]=={i}),None)
        if bad is None:break
        i,j=bad
        assert degrees[i]>=2 and degrees[i]<q
        k=next(k for k,(s,t) in enumerate(edges) if {s[0],t[0]}=={i,j})
        z=next(z for z,(s,t) in enumerate(edges) if s[0] not in bad and t[0] not in bad)
        a,b=edges[k];c,d=edges[z]
        if (marked(a) and marked(c)) or (marked(b) and marked(d)):
            c,d=d,c
        edges[k]=(a,c);edges[z]=(b,d)
    assert len(edges)==q
    cnt=Counter(s[0] for pair in edges for s in pair)
    assert all(cnt[i]==d for i,d in enumerate(degrees))
    assert all(s[0]!=t[0] and not(marked(s) and marked(t)) for s,t in edges)
    return edges


def build(legs, cover=False):
    value,(q,cfg)=optimum(legs,cover)
    edges=central_pairing(q,cfg) if q else []
    inc=defaultdict(dict); mark={}
    for k,(s,t) in enumerate(edges):
        for a,b in ((s,t),(t,s)):
            i=a[0]
            if i>=len(legs):continue
            inc[i][k]=b[0]
            if cfg[i][3] and a[1]==0:mark[i]=k
    sig={(-1,0):frozenset(range(q))}
    nxt=q
    for i,(t,(a,p,e,d,ex)) in enumerate(zip(legs,cfg)):
        C=list(inc[i]); assert len(C)==a
        u=t-e
        if u==0:seq=[]
        elif p==0:
            first=mark[i] if d else C[0]
            second=next((s for s in C if inc[i][s]!=inc[i][first]),None)
            keep=[first]+([second] if second is not None else [])
            remove=[s for s in C if s not in keep]+keep[::-1]
            S=set(C);seq=[frozenset(S)]
            for k in remove[:u-1]:S.remove(k);seq.append(frozenset(S))
        else:
            L=list(range(nxt,nxt+p));nxt+=p
            S=set(C);seq=[]
            if ex:seq.append(frozenset(S))
            for k in L:S.add(k);seq.append(frozenset(S))
            for k in C:S.remove(k);seq.append(frozenset(S))
            for k in L[:-1]:S.remove(k);seq.append(frozenset(S))
            seq=seq[:u]
        if e:seq.append(frozenset())
        assert len(seq)==t and len(set(seq))==t
        sig.update({(i,j+1):s for j,s in enumerate(seq)})
    assert len(set(sig.values()))==len(sig)
    assert not cover or all(sig.values())
    support=defaultdict(set)
    for v,S in sig.items():
        for k in S:support[k].add(v)
    H=(-1,0);paths=set()
    for k,V in support.items():
        if H in V:
            ends=[max((v for v in V if v[0]==i),key=lambda v:v[1]) for i in sorted({v[0] for v in V}-{-1})]
            assert len(ends)<=2
            ends+= [H]*(2-len(ends))
            p=tuple(sorted(ends))
        else:
            assert len({v[0] for v in V})==1
            p=(min(V),max(V))
        assert vertex_set(p)==V
        paths.add(p)
    check(legs,paths,cover)
    assert len(paths)==value
    return value,sorted(paths)


def vertex_set(path):
    u,v=path;H=(-1,0)
    if u[0]==v[0]:return {(u[0],d) for d in range(u[1],v[1]+1)}
    return {H}|{(i,d) for i,k in (u,v) for d in range(1,k+1)}


def vertices(legs):
    return [(-1,0)]+[(i,d) for i,t in enumerate(legs) for d in range(1,t+1)]


def check(legs,paths,cover=False):
    vs=vertices(legs)
    sets=[vertex_set(p) for p in paths]
    sig=[tuple(i for i,s in enumerate(sets) if v in s) for v in vs]
    assert len(set(sig))==len(vs) and (not cover or all(sig))


def brute(legs,cover=False):
    """Independent exact small-instance set-cover by exhaustive combinations."""
    from itertools import combinations, combinations_with_replacement
    vs=vertices(legs)
    demands=list(combinations(vs,2))
    if cover: demands += [(v,None) for v in vs]
    goal=(1<<len(demands))-1
    masks=[]
    for p in combinations_with_replacement(vs,2):
        S=vertex_set(p)
        masks.append(sum(1<<j for j,(u,v) in enumerate(demands) if (u in S)!=(v in S)))
    for k in range(len(vs)+1):
        for mm in combinations(masks,k):
            s=0
            for z in mm:s|=z
            if s==goal:return k
    raise AssertionError("no cover")


def milp(legs,cover=False):
    """Optional independent exact-formulation MILP; optimal status only."""
    from itertools import combinations, combinations_with_replacement
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    vs=vertices(legs)
    paths=[vertex_set(p) for p in combinations_with_replacement(vs,2)]
    demands=list(combinations(vs,2))
    if cover:demands += [(v,None) for v in vs]
    A=np.array([[int((u in S)!=(v in S)) for S in paths] for u,v in demands])
    r=milp(np.ones(len(paths)),integrality=np.ones(len(paths)),bounds=Bounds(0,1),
           constraints=LinearConstraint(A,1,np.inf),options={"time_limit":2})
    return round(r.fun) if r.status==0 else None


def selftest(with_milp=False):
    from itertools import combinations_with_replacement
    from random import Random
    witnesses=exhaustive=milp_count=0
    for m in range(1,7):
        for legs in combinations_with_replacement(range(1,6),m):
            if sum(legs)>15:continue
            for cover in (False,True):
                f,_=build(legs,cover);witnesses+=1
                if sum(legs)<=7:
                    assert f==brute(legs,cover),(legs,cover,f)
                    exhaustive+=1
                if with_milp and sum(legs)<=13:
                    v=milp(legs,cover)
                    if v is not None:
                        assert f==v,(legs,cover,f,v)
                        milp_count+=1
    rng=Random(38)
    for _ in range(50):
        legs=[rng.randint(1,10) for i in range(rng.randint(1,8))]
        for cover in (False,True):
            build(legs,cover);witnesses+=1
    print("witnesses",witnesses,"exact exhaustive",exhaustive,"MILP optima",milp_count)


if __name__=="__main__":
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("legs",type=int,nargs="*")
    parser.add_argument("--cover",action="store_true")
    parser.add_argument("--test",action="store_true")
    parser.add_argument("--milp",action="store_true")
    args=parser.parse_args()
    if args.test:selftest(args.milp)
    else:print(build(args.legs,args.cover))
