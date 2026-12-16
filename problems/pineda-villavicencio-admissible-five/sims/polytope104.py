#!/usr/bin/env python3
"""Independent exact face-lattice and deformation-rank audit for R(6) cuts.
All geometry uses Fraction. Face lattice: intersections of tight inequality
vertex sets. Deformation tests: exact rational row elimination."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter, defaultdict
import argparse

def rank(rows):
    piv={}
    for row in rows:
        v=list(map(F,row))
        for j in sorted(piv):
            c=v[j]
            if c:
                p=piv[j]; v=[a-c*b for a,b in zip(v,p)]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is not None:
            c=v[j]; piv[j]=[x/c for x in v]
    return len(piv)

def dot(a,b): return sum(x*y for x,y in zip(a,b))

def rverts(n):
    ans=[]
    for T in combinations(range(n),3): ans.append(tuple(F(int(i in T)) for i in range(n)))
    for i in range(n):
        for r in range(3,n):
            for J in combinations([j for j in range(n) if j!=i],r):
                ans.append(tuple(F(2*r-3,r-1) if j==i else F(1,r-1) if j in J else F(0) for j in range(n)))
    return ans

def inequalities(n):
    return [(tuple(-int(i==j) for i in range(n)),0) for j in range(n)] + [(tuple(int(i==j or i==k) for i in range(n)),2) for j,k in combinations(range(n),2)]

def facets_masks(vertices,ineq):
    return [sum(1<<i for i,v in enumerate(vertices) if dot(a,v)==b) for a,b in ineq]

def bits(mask):
    while mask:
        x=mask&-mask; yield x.bit_length()-1; mask-=x

def affine_dim(vertices,mask):
    vs=[vertices[i] for i in bits(mask)]
    if not vs:return -1
    p=vs[0]; return rank([[a-b for a,b in zip(v,p)] for v in vs[1:]])

def face_lattice(vertices,ineq):
    masks=facets_masks(vertices,ineq); allmask=(1<<len(vertices))-1
    faces={allmask}; todo=[allmask]
    while todo:
        f=todo.pop()
        for m in masks:
            g=f&m
            if g and g not in faces: faces.add(g); todo.append(g)
    bydim=defaultdict(list)
    for f in faces:
        normals=[[1]*len(vertices[0])]+[a for (a,b),m in zip(ineq,masks) if f&m==f]
        d=len(vertices[0])-rank(normals)
        assert d==affine_dim(vertices,f),(d,f)
        bydim[d].append(f)
    return bydim,masks

def old_edges(vertices,ineq):
    masks=facets_masks(vertices,ineq)
    tight=[sum(1<<j for j,m in enumerate(masks) if m&(1<<i)) for i in range(len(vertices))]
    cache={}; edges=[]; n=len(vertices[0])
    for i,j in combinations(range(len(vertices)),2):
        m=tight[i]&tight[j]
        if m not in cache:cache[m]=rank([[1]*n]+[ineq[k][0] for k in bits(m)])
        if cache[m]==n-1:edges.append((i,j))
    return edges

def clip(vertices,edges,ineq,c,t):
    scores=[dot(c,v)-t for v in vertices]
    out=[v for v,s in zip(vertices,scores) if s>=0]
    for i,j in edges:
        a,b=scores[i],scores[j]
        if a*b<0:
            alpha=-a/(b-a)
            out.append(tuple(x+alpha*(y-x) for x,y in zip(vertices[i],vertices[j])))
    assert len(set(out))==len(out)
    return out,ineq+[(tuple(-x for x in c),-t)]

def edge_parallel_dim(vertices, edges, face):
    """Dimension including arbitrary ambient translations; rigid iff n+1."""
    ids=list(bits(face)); ix={v:i for i,v in enumerate(ids)}
    n=len(vertices[0]); nvar=n*len(ids); piv={}
    for a,b in edges:
        if a not in ix or b not in ix: continue
        delta=[y-x for x,y in zip(vertices[a],vertices[b])]
        k=next(i for i,x in enumerate(delta) if x)
        for j in range(n):
            if j==k:continue
            row={}
            for w,s in [(a,1),(b,-1)]:
                row[ix[w]*n+j]=s*delta[k];row[ix[w]*n+k]=-s*delta[j]
            row={j:x for j,x in row.items() if x}
            while row:
                j=min(row); val=row[j]
                if j not in piv:
                    piv[j]={k:v/val for k,v in row.items()};break
                for col,v in piv[j].items():
                    u=row.get(col,0)-val*v
                    if u:row[col]=u
                    else:row.pop(col,None)
    return nvar-len(piv)

def audit(vertices,ineq,full=True):
    bydim,masks=face_lattice(vertices,ineq); d=len(vertices[0])-1
    assert len(bydim[d])==1
    edges=[tuple(bits(f)) for f in bydim[1]]
    assert all(len(e)==2 for e in edges)
    print('f-vector',tuple(len(bydim[k]) for k in range(d)), flush=True)
    print('3-face (v,f) census',dict(sorted(Counter((f.bit_count(),sum(g&f==g for g in bydim[2])) for f in bydim[3]).items())),flush=True)
    bad=[]
    for f in bydim[3]:
        v=f.bit_count(); m=sum(g&f==g for g in bydim[2])
        if v<=m and edge_parallel_dim(vertices,edges,f)==len(vertices[0])+1: bad.append(f)
    print('indecomposable 3-faces',len(bad),flush=True)
    if not full:return not bad
    whole=(1<<len(vertices))-1
    gd=edge_parallel_dim(vertices,edges,whole)
    print('whole ambient edge-parallel dimension',gd,flush=True)
    print('triangles',sum(f.bit_count()==3 for f in bydim[2]),flush=True)
    indecomp_facets=[f for f in bydim[d-1] if edge_parallel_dim(vertices,edges,f)==len(vertices[0])+1]
    print('indecomposable facets',len(indecomp_facets),flush=True)
    return not bad and gd==len(vertices[0])+1 and bool(indecomp_facets) and any(f.bit_count()==3 for f in bydim[2])

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--coeff',nargs=6,type=int,default=[0,2,4,200,202,204])
    p.add_argument('--threshold',type=F,default=F(103))
    p.add_argument('--only-three',action='store_true'); a=p.parse_args()
    v=rverts(6);ineq=inequalities(6);edges=old_edges(v,ineq)
    print('old vertices, edges',len(v),len(edges),flush=True)
    w,j=clip(v,edges,ineq,a.coeff,a.threshold)
    print('cut vertices',len(w),flush=True)
    ok=audit(w,j,not a.only_three)
    print('valid' if ok else 'not valid',flush=True)
    if not ok: raise SystemExit(1)
