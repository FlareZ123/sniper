#!/usr/bin/env python3
"""Independent exact diagnostics for split-clause recognition reductions."""
from itertools import product, combinations
from collections import Counter, deque
from bounded_recognition_agent6 import (
    triangle_pad, make_color, check_clutter, incidence, weighted_graph,
    connected_after_deletion, check_seed, subdivide)


def split(rows, N, X, Q, P, T, degree, complete=True):
    out=[set(r) for r in rows]; aux=[]; blocks={}
    for j,r in enumerate(Q):
        a,b,c,d=sorted(rows[r]-{X[j]})
        assert len(rows[r])==5
        p=N; N+=1; block={r,len(out)}
        out.append({a,b,p})
        if degree==4:
            out[r]={X[j],p,c,d}; q=None
        elif degree==3:
            q=N; N+=1;block.add(len(out));out.append({c,d,q});out[r]={X[j],p,q}
        else: raise ValueError(degree)
        aux.append((a,c,p,q));blocks[r]=block
    PP=[]
    for F in P:
        if X[0] not in F:
            PP.append(set(F));continue
        options=[]
        for a,c,p,q in aux:
            if degree==4:
                assert a in F or c in F
                options.append((None,) if c in F else (p,))
            else:
                choices=tuple(t for s,t in ((a,p),(c,q)) if s in F)
                assert choices;options.append(choices)
        if complete:
            for choice in product(*options):PP.append(F|{t for t in choice if t is not None})
        else:
            PP.append(F|{v[0] for v in options if v[0] is not None})
    TT=[set().union(*(blocks.get(r,{r}) for r in F)) for F in T]
    cols=[{j for j,r in enumerate(out) if i in r} for i in range(N)]
    assert all(2<=len(r)<=degree for r in out)
    assert all(2<=len(c)<=3 for c in cols)
    return out,cols,PP,TT,aux


def skew_forces(adj, seed):
    blue=set(seed);w=[len(r-blue) for r in adj];q=deque(i for i,d in enumerate(w) if d==1)
    while q:
        i=q.popleft()
        if w[i]!=1:continue
        j,=adj[i]-blue;blue.add(j)
        for k in adj[j]:
            w[k]-=1
            if w[k]==1:q.append(k)
    return len(blue)==len(adj)


def skew_check(adj,seed):
    assert skew_forces(adj,seed)
    for v in seed:assert not skew_forces(adj,seed-{v})
    return 1+len(seed)


def check(n,E,degree,complete=True,subdivision=False,weighted=True):
    n,E=triangle_pad(n,E)
    rows,cols,roots,X,Q,P,T,good=make_color(n,E)
    rr,cc,PP,TT,aux=split(rows,len(cols),X,Q,P,T,degree,complete=complete)
    nodes=0
    if complete:
        nodes=check_clutter(len(cc),rr,PP)+check_clutter(len(rr),cc,TT)
    else:
        for F in PP:assert all(len(F&r)!=1 for r in rr)
        for F in TT:assert all(len(F&c)!=1 for c in cc)
    checks=deletions=expansions=ordinary=0
    for expand in ([False,True] if subdivision else [False]):
        A,N=subdivide(rr,len(cc),1) if expand else (rr,len(cc))
        H=incidence(A,N)
        assert min(map(len,H))==2 and max(map(len,H))<=degree
        for v in range(len(H)):
            assert connected_after_deletion(H,v);deletions+=1
        rowseed={N+j for j in Q[:-1]}
        seeds=[rowseed|{roots[i,0] for i in range(n)}]
        if good:
            f=good[0];railseed={roots[i,c] for i,c in enumerate(f)}
            seeds.append(rowseed|railseed|{X[0]})
            if degree==3:
                for j,(u,v,c) in enumerate((a,b,c) for a,b in E for c in range(3)):
                    if c!=f[u] and c!=f[v]:
                        p,q=aux[j][2:];seeds.append(rowseed|railseed|{p,q});break
                assert len(seeds)==3
        assert [len(S)-n-len(Q)+1 for S in seeds]==list(range(len(seeds)))
        for S in seeds:checks+=skew_check(H,S)
        if weighted:
            for k in (3,4,5):
                G,cls=weighted_graph(A,N,k)
                assert min(map(len,G))==k and max(map(len,G))<=degree*((k+1)//2)
                base=set().union(*(c-{min(c)} for c in cls));expansions+=1
                for S in seeds:
                    U=base|set().union(*(cls[i] for i in S))
                    ordinary+=check_seed(G,U)
    return Counter(graphs=1,colorable=bool(good),full_clutter_cases=complete,csp_nodes=nodes,
                   base_vertex_deletions=deletions,skew_closure_checks=checks,weighted_expansions=expansions,
                   ordinary_closure_checks=ordinary,enumerated_primal_stops=len(PP))


def main():
    for degree in (4,3):
        out=Counter()
        cases=[(1,[],True,True),(2,[],degree==4,False),(2,[(0,1)],degree==4,False),
               (3,[(0,1),(1,2)],False,False),(4,list(combinations(range(4),2)),degree==4,False)]
        for n,E,full,sub in cases:
            r=check(n,E,degree,complete=full,subdivision=sub)
            print('degree',degree,'source vertices',n,'edges',len(E),dict(r),flush=True);out.update(r)
        print('degree',degree,'TOTAL',dict(out),'PASS',flush=True)

if __name__=='__main__':main()
