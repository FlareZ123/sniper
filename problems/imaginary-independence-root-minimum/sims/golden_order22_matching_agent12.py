#!/usr/bin/env python3
"""Matching-saturated two-clique profiles, with exact joint part-size coupling."""
import sys
from collections import Counter
import golden_order22_hull_agent17 as H
from active_solver_agent17 import Active
from golden_matching_bounds_agent12 import C,rect,tail,loss_rect,loss_tail
B=H.B
lin=B.lin

def build(r,q,e):
    t=22-r-q
    captured=[]
    old=H.M.build
    def capture(*args):
        ans=old(*args)
        captured.append(ans[-1])
        return ans
    H.M.build=capture
    try:
        S,cc,cl,moments=H.build(r,q,e)
    finally:
        H.M.build=old
    assert len(captured)==1
    profiles=captured[0]
    _,orb,omega=H.M.graph(t,e)
    sizes=Counter(orb.values())
    prev=len(S.rows)
    for a in sorted(profiles):
        X,F,Y,T,U=profiles[a]
        L=sizes[a]
        cap=r-omega[a]
        pmax,qmax=r-omega[a],q-omega[a]
        data=[]
        if a==0:
            pairs=[(r,q)]
        else:
            pairs=[(u,v) for u in range(pmax+1) for v in range(qmax+1)]
        for u,v in pairs:
            d=max(0,u+v-cap)
            assert d<=min(u,v)
            w=B.constant(1) if a==0 else S.var(('joint-size',a,u,v))
            if a:S.add(w,L)
            if u*v>d:
                z=S.var(('extra-nonedge',a,u,v))
                S.add(z,L*(u*v-d))
                S.add(lin((1,z),(-(u*v-d),w)))
            else:z={}
            data.append((u,v,d,w,z))
        for u in range(pmax+1):
            S.eq(lin((1,X(0,u)),* [(-1,w) for uu,v,d,w,z in data if uu==u]))
        for v in range(qmax+1):
            S.eq(lin((1,Y(0,v)),* [(-1,w) for u,vv,d,w,z in data if vv==v]))
        # z is the number of missing edges beyond a matching of size d,
        # summed over members of this orbit of marks with the given part sizes.
        S.eq(lin((1,F(1,1)),* [(-(u*v-d),w) for u,v,d,w,z in data],* [(1,z) for u,v,d,w,z in data]))
        for j in range(1,pmax+1):
            for s in range(1,qmax+1):
                if j+s>cap:continue
                m=F(s,j)
                upper=[(rect(u,v,d,j,s),w) for u,v,d,w,z in data]
                losses=[(loss_rect(u,v,d,j,s),z) for u,v,d,w,z in data]
                S.add(lin((1,m),* [(-a,w) for a,w in upper]))
                S.add(lin((-1,m),*upper,* [(-a,z) for a,z in losses]))
        for Z,rev in ((T,False),(U,True)):
            entries=[(v,u,d,w,z) if rev else (u,v,d,w,z) for u,v,d,w,z in data]
            P,Q=(qmax,pmax) if rev else (pmax,qmax)
            for s in range(1,Q+1):
                for k in range(1,P+1):
                    if s+k>cap:continue
                    upper=[(tail(u,v,d,s,k),w) for u,v,d,w,z in entries]
                    losses=[(loss_tail(u,v,d,s,k),z) for u,v,d,w,z in entries]
                    S.add(lin((1,Z(s,k)),* [(-a,w) for a,w in upper]))
                    S.add(lin((-1,Z(s,k)),*upper,* [(-a,z) for a,z in losses]))
    print('MATCHING PROFILE',r,q,e,'vars',len(S.indices),'extra rows',len(S.rows)-prev,flush=True)
    return S,cc,cl,moments

if __name__=='__main__':
    H.CB.T=sys.modules[__name__]
    H.CB.linprog=Active()
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=H.CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
