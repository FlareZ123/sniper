#!/usr/bin/env python3
"""One fixed missing matching across all marked subsets.

Exact pair-mask populations, extra-nonedge moments, and conditional
maximum-clique switch incidence. The previous matching system is retained.
"""
import inspect,sys,os
from itertools import combinations,permutations
from collections import defaultdict
import golden_order22_matching_agent12 as M
from active_solver_agent17 import Active
from golden_matching_bounds_agent12 import C,rect,tail
from golden_mark_matching_agent12 import states,allowed,class_count
B=M.B
lin=B.lin

ns=dict(M.__dict__)
source=inspect.getsource(M.build)
assert source.count("return S,cc,cl,moments")==1
exec(compile(source.replace("return S,cc,cl,moments","return S,cc,cl,moments,profiles"),
             "matching_exposed_joint.py","exec"),ns)

def pair_types(t,e):
    edges={p for i,p in enumerate(combinations(range(t),2)) if e>>i&1}
    maps=[]
    for p in permutations(range(t)):
        if {tuple(sorted((p[i],p[j]))) for i,j in edges}==edges:
            maps.append([sum(1<<p[i] for i in range(t) if a>>i&1) for a in range(1<<t)])
    assert maps
    return sorted({min((m[P],m[Q])for m in maps) for P in range(1<<t) for Q in range(1<<t)})

def build(r,q,e):
    S,cc,cl,moments,profiles=ns["build"](r,q,e)
    t=22-r-q
    _,orb,omega=M.H.M.graph(t,e)
    groups=defaultdict(list)
    for a,b in orb.items():groups[b].append(a)
    for a in groups:groups[a].sort()
    reps=sorted(groups)
    prev=len(S.rows)
    pair={}
    for P,Q in pair_types(t,e):
        x=S.var(('fixed-matching-type',P,Q));S.add(x,q);pair[P,Q]=x
    unmatched={}
    extra={}
    for a in reps:
        u=S.var(('fixed-unmatched-type',a));S.add(u,r-q);unmatched[a]=u
        z=S.var(('fixed-extra-nonedge-type',a));S.add(z,r*q-q);extra[a]=z
    S.eq(lin(*[(1,x)for x in pair.values()]),q)
    S.eq(lin(*[(1,x)for x in unmatched.values()]),r-q)
    X0,F0,*_=profiles[0]
    for a in reps:
        O=groups[a];L=len(O)
        coef={P:sum(P&b==b for b in O) for P in range(1<<t)}
        X,F,Y,T,U=profiles[a]
        K=lin(*[(coef[P],x)for P,x in unmatched.items()],
              *[(coef[P],x)for (P,Q),x in pair.items()])
        Qm=lin(*[(coef[Q],x)for (P,Q),x in pair.items()])
        pm=lin(*[(coef[P&Q],x)for (P,Q),x in pair.items()])
        zm=lin(*[(coef[P],x)for P,x in extra.items()])
        S.eq(lin((1,F(0,1)),(-1,K)))
        S.eq(lin((1,F(1,0)),(-1,Qm)))
        if not a:
            S.eq(lin((1,F(1,1)),(1,zm)),r*q-q)
            continue
        w=omega[a];cap=r-w
        data=[]
        for u in range(r-w+1):
            for v in range(q-w+1):
                old=S.var(('joint-size',a,u,v))
                choices=[]
                for p in states(r,q,u,v):
                    x=S.var(('fixed-overlap',a,u,v,p));S.add(x,L)
                    d=max(p,u+v-cap,0)
                    assert d<=min(u,v)
                    choices.append(x);data.append((u,v,p,d,x))
                S.eq(lin((1,old),*[(-1,x)for x in choices]))
        S.eq(lin((1,pm),*[(-p,x)for u,v,p,d,x in data]))
        S.eq(lin((1,F(1,1)),(1,zm),*[(p-u*v,x)for u,v,p,d,x in data]))
        for s in range(1,q-w+1):
            for j in range(1,r-w+1):
                if s+j>cap:continue
                S.add(lin((1,F(s,j)),*[(-rect(u,v,d,j,s),x)for u,v,p,d,x in data]))
        for Z,rev in ((T,False),(U,True)):
            entries=[(v,u,d,x)if rev else(u,v,d,x)for u,v,p,d,x in data]
            P,Q=(q-w,r-w)if rev else(r-w,q-w)
            for s in range(1,Q+1):
                for k in range(1,P+1):
                    if s+k>cap:continue
                    S.add(lin((1,Z(s,k)),*[(-tail(u,v,d,s,k),x)for u,v,d,x in entries]))
        for s in range(1,q+1):
            g=X0(s,r-s);N=C(q,s)
            al=[(allowed(r,q,u,v,p,w,s),x)for u,v,p,d,x in data]
            S.add(lin((L,g),*[(-b,x)for b,x in al]))
            # When g exceeds a state's capacity that state cannot occur.
            for b in sorted({b for b,x in al if b<N}):
                bad=lin(*[(1,x)for c,x in al if c<=b])
                S.rule(g,bad,lambda z,b=b,L=L:L if z<=b else 0,0,N)
            if s>q-w:continue
            Kmax=cap-s
            # Intervals of potential switch intersections, restricted to
            # actual rank-s subsets in Q_B; also account for their complement.
            intervals={(k,k)for k in range(Kmax+1)}
            intervals.update((0,k)for k in range(Kmax+1))
            intervals.update((k,Kmax)for k in range(Kmax+1))
            for lo,hi in sorted(intervals):
                H=lin(*[(1,X(s,k))for k in range(lo,hi+1)])
                S.add(lin((L,g),(-1,H),*[(class_count(u,v,p,s,lo,hi),x)for u,v,p,d,x in data]),L*N)
                # Full feasible sets in Q_B whose predicted common K_B degree
                # is outside the interval are disjoint from marked interval.
                S.add(lin((L,g),(1,H),*[(-class_count(u,v,p,s,lo,hi),x)for u,v,p,d,x in data]),L*N)
    print("GLOBAL MATCHING",r,q,e,"pair types",len(pair),"vars",len(S.indices),"extra rows",len(S.rows)-prev,"rules",len(S.rules),flush=True)
    return S,cc,cl,moments

if __name__=='__main__':
    M.H.CB.T=sys.modules[__name__]
    M.H.CB.linprog=Active()
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=M.H.CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
