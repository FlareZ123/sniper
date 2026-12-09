#!/usr/bin/env python3
"""Explicit fixed-cardinality local-profile and mixed free-union hull."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
import json
import order26_labelled_agent17 as L
from order26_three_cardinality_agent17 import total_of,restricted,dense_ray
C=L.C

def build(k,T,mode=2):
    MIN=L.CLUTTERS[k]; M,V,_=L.build(MIN,0)
    n=15-len(MIN);R=L.R;PP={};vv={}
    p=lambda u,j,h:M.idx[(('p',u,j),h)]
    for u in range(R+1):
        cap=max(V[u,1]);a0=V[u,0]==[0]
        pp=restricted(T,n,cap,a0,u==R);assert pp
        PP[u]=pp;M.group(('local',u),pp)
        idx=lambda a:M.idx[(('local',u),a)]
        for j in range(4):
            for h in V[u,j]:
                row={idx(q):v for q in pp if (v:=(int(q[0]==h) if j==0 else sum(x==h for x in q[1:4]) if j==1 else sum(x==h for x in q[4:7]) if j==2 else int(q[-1]==h)))}
                row[p(u,j,h)]=-C(3,j);M.row(row,tag=('local',u,j,h,1));M.row({i:-v for i,v in row.items()},tag=('local',u,j,h,-1))
        by=defaultdict(list)
        for q in pp:by[total_of(q)].append(idx(q))
        vs=tuple(sorted(by));vv[u]=vs;M.group(('col',u),vs)
        for v in vs:
            row={i:1 for i in by[v]};row[M.idx[(('col',u),v)]]=-1
            M.row(row,tag=('col',u,v,1));M.row({i:-x for i,x in row.items()},tag=('col',u,v,-1))
    def gi(u,v):return M.idx[(('col',u),v)]
    qs=list(product(*(range(t+1) for t in T)))
    for q in qs:
        if not sum(q):continue
        if mode==2 and sum(x!=0 for x in q)>1 and sum(q)>3:continue
        for u in range(R+1):
            row={}
            for w in L.subs(u):
                sign=-(-1)**((u^w).bit_count())
                for v in vv[w]:
                    coef=C(v[0],q[0])*C(v[1],q[1])*C(v[2],q[2])*C(v[3],q[3])
                    if coef:row[gi(w,v)]=sign*coef
            M.row(row,tag=('mixed',q,u))
    for u in range(R):
        for f in range(L.r):
            if u>>f&1:continue
            w=u|(1<<f)
            for q in qs:
                if not sum(q):continue
                if mode==2 and sum(x!=0 for x in q)>1:continue
                row={gi(u,v):1 for v in vv[u] if all(a>=b for a,b in zip(v,q))}
                row.update({gi(w,v):-1 for v in vv[w] if all(a>=b for a,b in zip(v,q))});M.row(row,tag=('mono',u,w,q))
    weights=[x for x in product((0,1),repeat=4) if sum(x) and sum(a*b for a,b in zip(x,T))]
    for wt in weights:
        total=sum(a*b for a,b in zip(wt,T))
        @lru_cache(None)
        def tail(u,t):return {gi(u,v):1 for v in vv[u] if sum(a*b for a,b in zip(wt,v))>=t}
        for u in range(R):
            if u.bit_count()<4:continue
            for w in range(u+1,R):
                if w.bit_count()<4 or u|w!=R:continue
                z=u&w
                for s in range(1,total+1):
                    for t in range(max(1,total+1-s),total+1):
                        row=defaultdict(int)
                        for a,b,c in ((u,s,1),(w,t,1),(z,s+t-total,-1)):
                            for i,v in tail(a,b).items():row[i]+=c*v
                        M.row(row,1,tag=('overlap',wt,u,w,s,t))
    return M

def verify(k,T,c):
    assert c['k']==k and tuple(c['T'])==T and c['mode']==2 and not c['cuts']
    M=build(k,T,c['mode']);gap=M.exact(dense_ray(c,len(M.rows)))
    assert gap==c['gap'] and gap>0;return gap

def generate(k,T,mode=2):
    M=build(k,T,mode);a=M.solve(time_limit=600)
    if a[0]!='EXCLUDED':return None
    scale,gap,y=a[3]
    return {'k':k,'T':T,'mode':mode,'cuts':[],'scale':scale,'gap':gap,'y':y}
