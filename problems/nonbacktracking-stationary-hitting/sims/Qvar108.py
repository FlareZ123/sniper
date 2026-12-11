#!/usr/bin/env python3
"""Exact variational cuts and one-vertex mask support for partial cubic graphs."""
from fractions import Fraction as F
from itertools import combinations, product
from Qpair108 import Geometry, edge, prepare


def specs(G,m,domains,exact):
    """R(a,b) = constant - sum(weight * label) for known pairs."""
    out=[(a,b,t,()) for (a,b),t in sorted(exact.items())]
    for (a,b),dom in sorted(domains.items()):
        if b>=0:out.append((a,b,F(2,3),(((a,b),F(1,m)),)))
    for u in range(len(G)):
        for a,b in combinations(sorted(G[u]),2):
            c=edge(u,next(v for v in G[u] if v not in (a,b))) if len(G[u])==3 else (u,-1)
            out.append((a,b,F(1),((edge(u,a),F(2,m)),(edge(u,b),F(2,m)),(c,F(-1,m)))))
    return out


def upper_targets(G,m,domains,exact):
    out={}
    for a,b,t,terms in specs(G,m,domains,exact):
        U=t-sum(w*(min(domains[e]) if w>0 else max(domains[e])) for e,w in terms)
        p=edge(a,b);out[p]=min(out.get(p,U),U)
    return out


def single_support(geo,m,domains,exact,ns,targets):
    """Necessary label tuples for one mask; every actual tuple survives.
    Add a single new vertex and ground every still missing incidence. The
    rank-one inverse formula gives exact lower bounds, regardless of other
    candidates, hidden edges or label correlations.
    """
    G=geo.G;N,d=geo.N,geo.d
    vs=tuple(geo.front[i] for i in ns)
    n=len(G);q=[sum(N[v][a] for v in vs) for a in range(n)]
    alpha=3*d-sum(q[v] for v in vs)
    if alpha<=0:
        # In a valid case alpha=0 can only mean G plus w is already closed.
        # Do not use a singular grounded inverse to exclude that candidate.
        return tuple(product((1,2),repeat=len(ns)))
    den=d*alpha
    def oldlower(a,b):
        return F((N[a][a]+N[b][b]-2*N[a][b])*alpha+(q[a]-q[b])**2,den)
    def newlower(a):return F(N[a][a]*alpha+(q[a]-d)**2,den)
    # All already known pairs, not only those adjacent to the added vertex.
    for (a,b),T in targets.items():
        if ((N[a][a]+N[b][b]-2*N[a][b])*alpha+(q[a]-q[b])**2)*T.denominator>T.numerator*den:
            return ()
    def oldint(a,b):
        p=edge(a,b)
        lo,hi,*_=geo.pair(a,b)
        if lo is None:return (F(1),F(0))
        if p in exact:lo=hi=exact[p]
        return max(lo,oldlower(a,b)),hi
    nd=[]
    for v in vs:
        stub=set().union(*(domains[v,-1-k] for k in range(3-len(G[v]))))
        dom={l for l in stub if newlower(v)<=F(2,3)-F(l,m)}
        if not dom:return ()
        # At attachment vertex v, enforce all neighbor-pair identities whose
        # endpoints are now known, using a common choice for its other labels.
        old=tuple(sorted(G[v]));good=set()
        for l in dom:
            for ls in product(*(domains[edge(v,a)] for a in old),*([stub] if len(old)==1 else [])):
                assert len(ls)==2
                a=old[0];b=old[1] if len(old)==2 else None
                x,y=ls
                if newlower(a)>1-F(2*x+2*l-y,m):continue
                if b is not None:
                    if newlower(b)>1-F(2*y+2*l-x,m):continue
                    lo,hi=oldint(a,b)
                    if not lo<=1-F(2*x+2*y-l,m)<=hi:continue
                good.add(l);break
        if not good:return ()
        nd.append(good)
    # At w itself, k<=3 known incident labels must extend to one triple.
    out=set()
    for ls in product(*nd,*([{1,2}]*(3-len(vs)))):
        ok=True
        for i,j in combinations(range(len(vs)),2):
            lo,hi=oldint(vs[i],vs[j]);h=3-i-j
            if not lo<=1-F(2*ls[i]+2*ls[j]-ls[h],m)<=hi:
                ok=False;break
        if ok:out.add(ls[:len(vs)])
    return tuple(sorted(out))


def prune(G,m,front,s,masks,fixed,exact):
    """Reiterate exact pair intervals and candidate support to a fixed point."""
    masks=tuple(masks);counts=[]
    while True:
        why,info=prepare(G,m,front,s,masks,fixed,exact)
        if why:return why,None,counts
        geo=Geometry(G,front,s,masks)
        targets=upper_targets(G,m,info['domains'],exact)
        support={ns:single_support(geo,m,info['domains'],exact,ns,targets) for ns in masks}
        kept=tuple(ns for ns in masks if support[ns]);counts.append((len(masks),len(kept)))
        if len(kept)==len(masks):
            info.update({'masks':kept,'support':support,'geo':geo,'targets':targets})
            return None,info,counts
        masks=kept


def row(G,front,nslist,spec,y):
    """For any rational exposed potential y, exact affine mask/label row.
    R >= 2(y_a-y_b) - y^T A y + sum_N (sum_N y)^2/(6-|N|).
    """
    a,b,t,terms=spec
    energy=sum((y[i]-y[j])**2 for i in range(len(G)) for j in G[i] if i<j)
    energy+=sum((3-len(G[i]))*y[i]**2 for i in range(len(G)))
    coeff=tuple(sum(y[front[i]] for i in ns)**2/F(6-len(ns)) for ns in nslist)
    return coeff,terms,t+energy-2*(y[a]-y[b])


def shifted_budget(geo,a,b,T,shift):
    """Constant shift of wired test, normalized to the drop r0.
    The returned nonnegative costs and capacity are exact; a shift does not
    change the pair drop or full Schur energy, but can improve the bound.
    """
    lo,hi,r0,_,_=geo.pair(a,b)
    x=[F(geo.N[v][a]-geo.N[v][b],geo.d) for v in geo.front]
    cs=tuple((sum(x[i] for i in ns)+len(ns)*shift)**2/F(6-len(ns)) for ns in geo.masks)
    cap=r0-r0*r0/T+sum(geo.s)*shift*shift
    return cs,cap
