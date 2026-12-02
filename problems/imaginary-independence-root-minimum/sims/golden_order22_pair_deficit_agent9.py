#!/usr/bin/env python3
"""Fixed missing-matching second factorial deficit moments."""
import sys
from collections import Counter,defaultdict
import golden_order22_deficit_agent9 as D
from golden_deficit_laws_agent9 import C
from golden_mark_matching_agent12 import states
from active_solver_agent17 import Active
B=D.B;lin=D.lin

def build(r,q,e):
    S,cc,cl,moments=D.build(r,q,e)
    _,orb,omega=D.G.M.H.M.graph(22-r-q,e)
    groups=defaultdict(list)
    for a,b in orb.items():groups[b].append(a)
    reps=sorted(groups);nv,nr=len(S.indices),len(S.rows)
    def data(a):
        if a==0:return [(r,q,q,B.constant(1))]
        w=omega[a]
        return [(u,v,p,S.var(('fixed-overlap',a,u,v,p)))
                for u in range(r-w+1) for v in range(q-w+1)
                for p in states(r,q,u,v)]
    # Global mask populations of sets of retained matching pairs. For pairs,
    # retain the number (0,1,2) of off-diagonal missing edges as well.
    PM={}
    for j in range(2,q+1):
        for a in reps:
            for z in range(3 if j==2 else 1):
                x=S.var(('matched-subset-mask',j,a,z));S.add(x,C(q,j));PM[j,a,z]=x
        S.eq(lin(*[(1,x)for (jj,a,z),x in PM.items()if jj==j]),C(q,j))
    for a in reps:
        L=len(groups[a]);w=omega[a];d0=data(a)
        coef={b:sum((b&c)==c for c in groups[a])for b in reps}
        for j in range(2,q+1):
            S.eq(lin(*[(coef[b],x)for (jj,b,z),x in PM.items()if jj==j],
                     *[(-C(p,j),x)for u,v,p,x in d0]))
        # The unmarked and singleton-orbit pair transport is the default.
        # Higher marked orbits still participate in global mask moments.
        if a.bit_count()>1:continue
        atoms=[[],[]];limits=[q-w,r-w];opp=[r,q]
        for f,d in enumerate((d0,[(v,u,p,x)for u,v,p,x in d0])):
            sel=limits[f];om=opp[f];mmax=om-w
            # Refine the previous rank-one atoms by both part sizes and
            # the number of retained pairs, so endpoint incidence is exact.
            E=[]
            for m,n,p,W in d:
                for b in (0,1):
                    count=p if b else n-p
                    if not count:continue
                    t=[]
                    for h in range(m-b+1):
                        x=S.var(('pair-refined-degree',a,f,m,n,p,b,h));S.add(x,L*count)
                        E.append((m,n,p,b,h,x));t.append(x)
                    S.eq(lin(*[(1,x)for x in t],(-count,W)))
            for m in range(mmax+1):
                for b in range(min(1,m)+1):
                    for h in range(m-b+1):
                        old=S.var(('deficit-atom',a,f,m,b,h))
                        S.eq(lin((-1,old),*[(1,x)for mm,n,p,bb,hh,x in E if (mm,bb,hh)==(m,b,h)]))
            # Unordered pairs; extra neighbor counts a1,a2 exclude both
            # designated partners. f1/f2 are the possible deleted off-diagonal
            # extra nonedges, c is the size of the union after those deletions.
            T=[];M=min(om,r-2);hmax=M-w
            for m in sorted(set(u for u,v,p,W in d)):
                for b1 in (0,1):
                    for b2 in range(b1,2):
                        bsum=b1+b2;k=m-bsum
                        if k<0 or k>M:continue
                        counts=[(C(p,bsum)*C(n-p,2-bsum),W)for mm,n,p,W in d if mm==m]
                        if not any(z for z,W in counts):continue
                        t=[]
                        for a1 in range(k+1):
                            for a2 in range(k+1):
                                for f1 in range(b2+1):
                                    for f2 in range(b1+1):
                                        if b1==b2 and (a1,f1)>(a2,f2):continue
                                        for c in range(max(a1,a2,k-hmax),min(k,a1+a2)+1):
                                            x=S.var(('pair-deficit-atom',a,f,m,b1,b2,a1,a2,f1,f2,c));S.add(x,L*C(sel,2));t.append(x)
                                            T.append((m,b1,b2,a1,a2,f1,f2,c,x))
                        S.eq(lin(*[(1,x)for x in t],*[(-z,W)for z,W in counts if z]))
            atoms[f]=T
            # Rank-two transport projection.
            for k in range(M+1):
                for h in range(min(k,hmax)+1):
                    z=S.var(('deficit-transport',a,f,2,k,h))
                    S.eq(lin((-1,z),*[(1,x)for m,b1,b2,a1,a2,f1,f2,c,x in T if m-b1-b2==k and k-c==h]))
            # Endpoint type incidence, conditioned on the OTHER endpoint's
            # matching flag. The marginal of the original extra degree is
            # a_i+f_i, not just the reduced a_i.
            incidence=defaultdict(list)
            for m,b1,b2,a1,a2,f1,f2,c,x in T:
                incidence[m,b1,a1+f1,b2].append((1,x))
                incidence[m,b2,a2+f2,b1].append((1,x))
            for m,n,p,b,h,x in E:
                for b_other in (0,1):
                    count=p-b if b_other else n-p-1+b
                    assert count>=0
                    if count:incidence[m,b,h,b_other].append((-count,x))
            for terms in incidence.values():S.eq(lin(*terms))
            for z in range(3):
                S.eq(lin(*[(1,x)for m,b1,b2,a1,a2,f1,f2,c,x in T if b1==b2==1 and f1+f2==z],
                         *[(-coef[b],x)for (j,b,zz),x in PM.items()if j==2 and zz==z]))
        # Pair-atom exact second factorial moment in the transposed direction.
        for f in (0,1):
            for s in range(1,limits[f]+1):
                M=min(opp[f],r-s);hmax=M-w
                Z=[(C(k-h,2),S.var(('deficit-transport',a,f,s,k,h)))
                   for k in range(M+1)for h in range(min(k,hmax)+1)if k-h>=2]
                terms=[]
                for m,b1,b2,a1,a2,f1,f2,c,x in atoms[1-f]:
                    k=m-b1-b2
                    z=C(k,s)-C(k-a1,s)-C(k-a2,s)+C(k-c,s)
                    assert z>=0
                    if z:terms.append((-z,x))
                S.eq(lin(*Z,*terms))
    print('PAIR DEFICIT TRANSPORT',r,q,e,'new vars',len(S.indices)-nv,'new rows',len(S.rows)-nr,flush=True)
    return S,cc,cl,moments

if __name__=='__main__':
    CB=D.G.M.H.CB;CB.T=sys.modules[__name__];CB.linprog=Active()
    r,q,e,sec=map(int,sys.argv[1:5]);ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
