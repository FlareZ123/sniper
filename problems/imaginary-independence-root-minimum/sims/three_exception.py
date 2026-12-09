#!/usr/bin/env python3
"""Three marked vertices, automorphism-orbit aggregate incidence profiles."""
import two_exception as T
B=T.B
from functools import lru_cache
from itertools import permutations,combinations
from math import gcd,lcm
from collections import defaultdict,Counter
import numpy as np
from scipy.spatial import ConvexHull
import sys
C=B.C;lin=B.lin;constant=B.constant;Sys=B.Sys;turan=B.turan;kk=B.kk;colored_caps=B.colored_caps

def graph(e):
    edges=list(combinations(range(3),2))[:e]
    cliques=[m for m in range(8) if all((i,j) in edges for i,j in combinations([i for i in range(3) if m>>i&1],2))]
    perms=[]
    for p in permutations(range(3)):
        if {tuple(sorted((p[i],p[j]))) for i,j in edges}==set(edges):perms.append(p)
    orb={m:min(sum(1<<p[i] for i in range(3) if m>>i&1) for p in perms) for m in range(8)}
    omega={m:max(c.bit_count() for c in cliques if c&m==c) for m in range(8)}
    return cliques,orb,omega

def comp(total,n):
    if n==1:yield (total,);return
    for a in range(total+1):
        for b in comp(total-a,n-1):yield (a,)+b

@lru_cache(None)
def local_points(q,e):
    """All local clique vectors, each tagged with its exact maximum clique."""
    cliques,orb,omega=graph(e);pts=set()
    for P in range(8):
        if orb[P]!=P:continue
        masks=[a for a in range(8) if a&P==a]
        cc=[a for a in cliques if a&P==a]
        covering=[[i for i,a in enumerate(masks) if a&c==c] for c in cc]
        for l in range(q+1):
            for xs in comp(l,len(masks)):
                h=[sum(xs[i] for i in ix) for ix in covering]
                cap=max(a+c.bit_count() for a,c in zip(h,cc))
                if cap>q:continue
                p=tuple(sum(C(a,s-c.bit_count()) for a,c in zip(h,cc)) for s in range(q+1))
                pts.add((cap,p))
    return tuple(sorted(pts))

@lru_cache(None)
def local_hull(q,cap,e,s):
    pts=sorted({(p[1],p[2],p[s]) for c,p in local_points(q,e) if c<=cap})
    if len(pts)<4 or np.linalg.matrix_rank(np.asarray(pts,float)-pts[0])<3:return []
    ch=ConvexHull(np.asarray(pts,float));out=set()
    for tri in ch.simplices:
        a,b,c=(pts[i]for i in tri);n=B.cross(tuple(b[i]-a[i]for i in range(3)),tuple(c[i]-a[i]for i in range(3)))
        if not any(n):continue
        d=sum(x*y for x,y in zip(n,a));v=[sum(x*y for x,y in zip(n,p))-d for p in pts]
        if max(v)<=0:pass
        elif min(v)>=0:n=tuple(-x for x in n);d=-d
        else:continue
        g=gcd(*n,d);n=tuple(x//g for x in n);d//=g
        assert all(sum(x*y for x,y in zip(n,p))<=d for p in pts)
        out.add((*n,d))
    return sorted(out)

def build(r,q,e):
    S=Sys();m=q+3;n=r+m
    cliques,orb,omega=graph(e);sizes=Counter(orb.values());groups=sorted(sizes)
    profiles={0:B.bipartite_profile(S,'U',r,q,r)}
    for a in groups[1:]:
        w=omega[a];profiles[a]=T.multi_profile(S,'M'+str(a),r-w,q-w,r-w,sizes[a])
    def sym(rows):
        # rows: [(coefficient, markmask, orientation/function-index, s, k)]
        # Each actual profile is replaced by its orbit mean after averaging
        # over graph automorphisms. Multiply by a common denominator.
        D=lcm(*(sizes[orb[a]] for _,a,_,_,_ in rows))
        return lin(*[(c*D//sizes[orb[a]],profiles[orb[a]][f](s,k)) for c,a,f,s,k in rows])
    seen=set()
    def add(rows):
        row=sym(rows);key=tuple(sorted(row.items()))
        if key not in seen:seen.add(key);S.add(row)
    # Exact Boolean-lattice inversion of rectangle incidences.
    for a in range(8):
        if orb[a]!=a:continue
        for s in range(q+1):
            for j in range(r+1):
                add([(-(-1)**((b^a).bit_count()),b,1,s,j) for b in range(8) if b&a==a])
    # Intersection / union threshold constraints in both orientations.
    for f,P,Q in [(3,r,q),(4,q,r)]:
        for a,b in combinations(range(8),2):
            for s in range(Q+1):
                for k in range(P+1):
                    if a&b==a:add([(1,b,f,s,k),(-1,a,f,s,k)])
                    elif a&b==b:add([(1,a,f,s,k),(-1,b,f,s,k)])
                    else:add([(1,a,f,s,k),(1,b,f,s,k),(-1,a&b,f,s,k),(-1,a|b,f,s,max(0,2*k-P))])
    @lru_cache(None)
    def A(s,k):
        return lin(*[(1,profiles[a][0](s-a.bit_count(),k)) for a in groups if a in cliques])
    @lru_cache(None)
    def cl(s,k=0):return lin(*[(1,A(s,j)) for j in range(k,r-s+1)])
    @lru_cache(None)
    def moments(s,j):return lin(*[(C(k,j),A(s,k)) for k in range(r-s+1)])
    @lru_cache(None)
    def cc(j):return lin((1,constant(C(r,j))),*[(C(k,j-s),A(s,k)) for s in range(1,q+1) for k in range(r-s+1)])
    S.residue_start=len(S.rows);pows=B.powers(r)
    for i in range(4):S.eq(lin(*[(pows[j][i],cc(j)) for j in range(r+1)]))
    S.residue_end=len(S.rows)
    zt=turan(n,r)
    for j in range(2,r+1):S.add(cc(j),zt[j])
    for j in range(1,r):S.add(lin((r*(j+1),cc(j+1)),(-n*(r-j),cc(j))))
    for p in range(n):S.add(lin((2*(2*p+1)-n,cc(2)),(-3,cc(3))),n*p*(p+1))
    for s in range(2,q+1):
        for k in range(r-s+1):
            S.add(lin((s,cl(s,k)),(-(m-s+1),cl(s-1,k))))
            S.add(lin((s,cl(s,k)),(-C(m-1,s-1),cl(1,k))))
            d=(k+(s-1)*r+s-1)//s
            if k and d<=r-1:
                for v0 in range(m):
                    z0=C(v0,s-1);b=C(v0,s)-z0*v0
                    S.add(lin((z0,cl(1,d)),(1,cl(s)),(-1,cl(s,k))),C(m,s)-b)
            if s>=3 and k:
                d=((k-1)*(s-1)+r)//s+1
                if d<=r-s+1:S.add(lin((1,cl(s)),(-1,cl(s,k)),(-(m-s+1),cl(s-1)),(m-s+1,cl(s-1,d))))
        if s>=3:
            z0=C(m-2,s-2);S.add(lin((z0,cl(2)),(-1,cl(s))),z0*C(m,2)-C(m,s))
    for j in range(r):
        cap=min(q,r-j);zt=turan(m,cap)
        for s in range(1,cap):S.add(lin((cap*(s+1),moments(s+1,j)),(-m*(cap-s),moments(s,j))))
        for s in range(2,cap+1):S.add(lin((m,moments(s,j)),(-zt[s],moments(1,j))))
        for s in range(3,cap+1):
            for a,b,c,d in local_hull(q,cap,e,s):
                S.add(lin((a,moments(1,j)),(b,moments(2,j)),(c,moments(s,j))),d*C(r,j))
    for k in range(r-1):
        for s in range(2,min(q,r-k)+1):S.add(lin((m,cl(s,k)),(-turan(m,q)[s],cl(1,k))))
    for k in range(r-2):
        for s in range(3,min(q,r-k)+1):
            for a,b,c,d in B.hull(m,q,s,-1,True):S.add(lin((a,cl(1,k)),(b,cl(2,k)),(c,cl(s,k))),d)
    tabs=colored_caps(n,r)
    for k in range(2,r):
        tab=tabs[k-1];S.rule(cc(k),cc(k+1),lambda z,tab=tab:tab[min(z,len(tab)-1)],C(r,k),turan(n,r)[k])
    for s in range(1,q):
        for k in range(r-s):S.rule(cl(s,k),cl(s+1,k),lambda z,s=s:kk(s,z),0,turan(m,q)[s])
    ext=colored_caps(m,q)
    for s in range(2,q+1):
        for k in range(r-s+1):
            S.rule(cl(1,k),cl(s,k),lambda z,s=s:turan(z,q)[s] if len(turan(z,q))>s else 0,0,m)
            if s>=3:
                def cap(z,s=s):
                    for k2 in range(2,s):
                        tab=ext[k2-1];z=tab[min(z,len(tab)-1)]
                    return z
                S.rule(cl(2,k),cl(s,k),cap,0,turan(m,q)[2])
    return S,cc,cl,moments

if __name__=='__main__':
    import cert_branch as CB
    CB.T=sys.modules[__name__]
    r,q,e,sec=map(int,sys.argv[1:5]);CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
