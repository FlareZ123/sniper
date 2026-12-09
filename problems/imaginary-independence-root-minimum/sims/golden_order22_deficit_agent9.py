#!/usr/bin/env python3
"""All-rank fixed-matching deficit transport and transposed atom moments.

Extends Agent12's global fixed matching without removing any constraints.
Each new variable is an actual nonnegative integer count; all new rows use
integer coefficients. See golden-deficit-agent9.md for proofs.
"""
import sys
from collections import Counter
from functools import lru_cache
import golden_order22_global_matching_agent12 as G
from golden_mark_matching_agent12 import states,class_count
from golden_deficit_laws_agent9 import C
from active_solver_agent17 import Active
B=G.B
lin=B.lin

def build(r,q,e):
    assert (r,q) in [(10,7),(11,7)]
    old=G.ns['build'];captured=[]
    def expose(*args):
        ans=old(*args);captured.append(ans[-1]);return ans
    G.ns['build']=expose
    try:S,cc,cl,moments=G.build(r,q,e)
    finally:G.ns['build']=old
    assert len(captured)==1
    profiles=captured[0]
    _,orb,omega=G.M.H.M.graph(22-r-q,e)
    sizes=Counter(orb.values())
    start_rows=len(S.rows);start_vars=len(S.indices)
    for a in sorted(profiles):
        L=sizes[a];w=omega[a];X,F,Y,T,U=profiles[a];X0,F0,Y0,T0,U0=profiles[0]
        if a==0:
            data=[(r,q,q,B.constant(1))]
        else:
            data=[(u,v,p,S.var(('fixed-overlap',a,u,v,p)))
                  for u in range(r-w+1) for v in range(q-w+1)
                  for p in states(r,q,u,v)]
        # Direction 0 selects Q and counts common K neighbors.
        # Direction 1 selects K and counts common Q neighbors.
        oriented=[data,[(v,u,p,z) for u,v,p,z in data]]
        limits=[q-w,r-w]; opp=[r,q];Z=[{},{}];atom=[[],[]]
        for f,(Xf,Xbase) in enumerate(((X,X0),(Y,Y0))):
            D=oriented[f];qmax=limits[f]
            for s in range(1,qmax+1):
                M=min(opp[f],r-s);hmax=M-w
                assert hmax>=0
                rows=[]
                for k in range(M+1):
                    by_pred=[]
                    for h in range(min(k,hmax)+1):
                        z=S.var(('deficit-transport',a,f,s,k,h))
                        S.add(z,L*C(qmax,s))
                        Z[f][s,k,h]=z;by_pred.append(z);rows.append((k,h,z))
                    S.eq(lin(*[(1,z) for z in by_pred],
                             *[(-class_count(u,v,p,s,k,k),z) for u,v,p,z in D]))
                for h in range(hmax+1):
                    S.eq(lin(*[(1,z) for k,hh,z in rows if h==hh],(-1,Xf(s,h))))
                # Exact deficit of the marked common-neighbor set is no
                # greater than the unmarked extra-missing deficit; reverse
                # uses min(q,r-s)-degree as a valid upper bound.
                for d in range(1,M+1):
                    S.add(lin(*[(1,z) for k,h,z in rows if k-h>=d],
                              *[(-L,Xbase(s,j)) for j in range(M-d+1)]))
            # The selected-side degree atoms are the rank-one transport
            # counts, refined by opposite-part size and matching membership.
            for u in range(opp[f]-w+1):
                for b in range(min(1,u)+1):
                    entries=[]
                    for d in range(u-b+1):
                        z=S.var(('deficit-atom',a,f,u,b,d))
                        S.add(z,L*qmax);entries.append(z);atom[f].append((u,b,d,z))
                    S.eq(lin(*[(1,z) for z in entries],
                             *[(-(p if b else v-p),z) for uu,v,p,z in D if uu==u]))
            for (s,k,h),z in Z[f].items():
                if s!=1:continue
                S.eq(lin((1,z),*[(-1,c) for u,b,d,c in atom[f]
                                  if k==u-b and h==u-b-d]))
            # Atoms whose rank-one marked cap is impossible must vanish;
            # otherwise they would not appear in the preceding equalities.
            for u,b,d,z in atom[f]:
                if (1,u-b,u-b-d) not in Z[f]:S.add(z,0)
        # Exact count of extra-missing common-neighbor losses at every rank,
        # obtained by summing the opposite orientation's rank-one atoms.
        for f in (0,1):
            qmax=limits[f];D=oriented[f]
            @lru_cache(None)
            def tail(s,d):
                return lin(*[(1,z) for (j,k,h),z in Z[f].items() if j==s and k-h>=d])
            for s in range(1,qmax+1):
                S.eq(lin(*[(k-h,z) for (j,k,h),z in Z[f].items() if j==s],
                         *[(-(C(u-b,s)-C(u-b-d,s)),z) for u,b,d,z in atom[1-f]]))
            # Rank shadow: on adding one selected vertex, at most one
            # existing extra-deficit opposite vertex can disappear, namely
            # its matching partner. Refine by the selected neighborhood size.
            for s in range(1,qmax):
                M=min(opp[f],r-s)
                for d in range(1,M+1):
                    for v0 in range(s+1,qmax+1):
                        S.add(lin((v0-s,tail(s,d)),(-(s+1),tail(s+1,d-1)),
                                  *[( -(v0-s)*C(v,s),z)
                                    for u,v,p,z in D if v<v0 and C(v,s)]))
                # Sum of the s+1 predecessor deficits is >=s times the
                # current deficit. Convex hinge/Jensen gives the ramp law.
                for h0 in range(M+1):
                    S.add(lin(*[(max(0,s*(k-h)-(s+1)*h0),z)
                                for (j,k,h),z in Z[f].items() if j==s+1],
                              *[(-(qmax-s)*max(0,k-h-h0),z)
                                for (j,k,h),z in Z[f].items() if j==s]))
            tail.cache_clear()
    print('DEFICIT TRANSPORT',r,q,e,'new vars',len(S.indices)-start_vars,
          'new rows',len(S.rows)-start_rows,'total vars',len(S.indices),
          'total rows',len(S.rows),'rules',len(S.rules),flush=True)
    return S,cc,cl,moments

if __name__=='__main__':
    CB=G.M.H.CB;CB.T=sys.modules[__name__];CB.linprog=Active()
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
