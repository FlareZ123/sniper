"""Exact all-plane signed-multiplier obstruction for the literal (4,5) lift.
Replay: python verify_plane_multiplier_agent5.py (Python 3 + NumPy).
NumPy is used only for bounded, exact int64 dot products; no solver is used.
"""
from collections import Counter, defaultdict
from functools import reduce
from itertools import combinations, product
from math import gcd
import numpy as np
from verify_overlap_line_multiplier_agent5 import polys


def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b):
    x,y,z=a; u,v,w=b
    return y*w-z*v,z*u-x*w,x*v-y*u

def primitive(v):
    g=reduce(gcd,v)
    if not g:return None
    t=tuple(x//g for x in v)
    return t if next(x for x in t if x)>0 else tuple(-x for x in t)

def slices(P,n):
    i=next(i for i in range(3) if n[i]);js=[j for j in range(3) if j!=i]
    G=defaultdict(dict)
    for p,m in P.items(): G[dot(n,p)][tuple(p[j] for j in js)]=m
    return G

def line_pattern(g):
    return tuple(g.get(z,0) for z in range(min(g),max(g)+1))

def candidate_normals(Ps):
    # Planes containing Q=(0,0,1): isolated projected fibers contain the
    # three incompatible Q-patterns unless the normal is in this finite list.
    G=[]
    for P in Ps:
        g=defaultdict(dict)
        for (x,u,z),m in P.items(): g[x,u][z]=m
        G.append({p:line_pattern(h) for p,h in g.items()})
    req={(1,0,0,1),(1,0,1,0,1),(1,1,1,2,1,1,1)}
    assert req<=set().union(*(set(g.values()) for g in G))
    cand={primitive((q[1]-p[1],p[0]-q[0],0)) for g in G for p,q in combinations(g,2)}
    assert len(cand)==328
    qplanes=[]
    for n in sorted(cand):
        seen=set()
        for g in G:
            levels=defaultdict(list)
            for p in g:levels[dot(n[:2],p)].append(p)
            seen.update(g[v[0]] for v in levels.values() if len(v)==1)
        if not req<=seen:qplanes.append(n)
    assert len(qplanes)==22
    # Planes not containing Q: every occupied normal level of every P
    # must contain at least two support points. At p choose a direction d
    # to another point in that level. Find a point pp with no parallel d
    # neighbor, so the normal must be primitive cross(d,q-pp) for some q.
    P=min(Ps,key=len);p=min(P);Q=(0,0,1)
    Ds={primitive(sub(q,p)) for q in P if q!=p}-{Q}
    N=set()
    for d in sorted(Ds):
        for A in Ps:
            counts=Counter(cross(v,d) for v in A)
            singleton=[v for v in A if counts[cross(v,d)]==1]
            if singleton:pp=min(singleton);break
        else:raise AssertionError(('common non-Q direction',d))
        for q in A:
            if q==pp:continue
            n=primitive(cross(d,sub(q,pp)))
            assert n is not None
            if n[2]:N.add(n)
    print('non-Q candidate generation',len(Ds),len(N),flush=True)
    # Speed filter: retain normals that give each selected point a neighbor.
    # All products are exact int64, with an explicit overflow bound.
    A=np.asarray(sorted(N),dtype=np.int64)
    W=np.asarray(list(product(range(-1,2),repeat=3)),dtype=np.int64)
    for P in sorted(Ps,key=len):
        B=np.asarray(sorted(P),dtype=np.int64)
        assert 3*int(np.max(np.abs(B)))<2**63
        pts=[B[0],B[-1],*B[np.argmin(B@W.T,axis=0)]]
        for p in pts:
            ds=B-p;ds=ds[np.any(ds,axis=1)]
            assert 3*int(np.max(np.abs(A)))*int(np.max(np.abs(ds)))<2**63
            keep=[np.any(A[i:i+2000]@ds.T==0,axis=1) for i in range(0,len(A),2000)]
            A=A[np.concatenate(keep)]
            assert len(A)>0
    nonq=[n for n in map(tuple,A.tolist()) if all(1 not in Counter(dot(n,p) for p in P).values() for P in Ps)]
    assert len(nonq)==188
    print('Q-plane candidates',len(qplanes),'non-Q candidates',len(nonq),flush=True)
    return qplanes+nonq

def hull(points):
    p=sorted(set(points));assert p
    def turn(o,a,b):return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
    if len(p)<=1:return p
    h=[];k=[]
    for x in p:
        while len(h)>=2 and turn(h[-2],h[-1],x)<=0:h.pop()
        h.append(x)
    for x in reversed(p):
        while len(k)>=2 and turn(k[-2],k[-1],x)<=0:k.pop()
        k.append(x)
    return h[:-1]+k[:-1]

def face(g,d,sign):
    a,b=d;f=lambda p:sign*(a*p[1]-b*p[0]);l=min(map(f,g))
    pts={p:m for p,m in g.items() if f(p)==l}
    i=0 if a else 1;step=d[i];assert step>0
    # Points on a primitive integer line differ by integer multiples of d.
    vals={p[i]//step:m for p,m in pts.items()};assert len(vals)==len(pts)
    return line_pattern(vals)

def prefix_unsat(patterns):
    assert all(p[0]==p[-1]==1 for p in patterns)
    if (1,) in patterns and any(max(p)>1 for p in patterns):return True
    if not any(max(p)>1 for p in patterns):return False
    active=[(1,)]
    for k in range(1,26):
        new=[]
        for h in active:
            s=[sum(p[j]*h[k-j] for j in range(1,min(k+1,len(p)))) for p in patterns]
            for v in range(-min(s),2-max(s)):new.append(h+(v,))
        if not new:return True
        if len(new)>10000:return False # never counts as exclusion
        active=new
    return False

def face_exclusion(G):
    ds=set()
    for g in G:
        if max(g.values())<=1:continue
        H=hull(g)
        for p,q in zip(H,H[1:]+H[:1]):
            if p!=q:ds.add(primitive(sub(q,p)))
    for d in sorted(ds):
        for s in [-1,1]:
            pats={face(g,d,s) for g in G}
            if prefix_unsat(pats) or prefix_unsat({p[::-1] for p in pats}):return True
    return False

# For each remaining normal other than (1,0,0), a finite backward-closed
# coefficient set generated by target u and positive generic weight w.
PREFIX={
 (0,1,0):((-3,1),(-1,1)),(1,-1,0):((-3,1),(-1,2)),
 (3,-1,0):((-1,-1),(-3,-2)),(4,-1,0):((-3,-4),(-4,-1)),
 (0,0,1):((-5,4),(0,4)),(0,1,-3):((-4,5),(-1,0)),
 (0,1,-2):((-4,5),(-1,0)),(0,1,-1):((-3,4),(1,2)),
 (0,1,1):((-5,-3),(-1,0)),(0,1,2):((-5,-2),(-1,0)),
 (0,1,3):((-2,-3),(0,-1)),(0,2,-3):((-3,1),(-1,0)),
 (0,2,-1):((-5,1),(-1,0)),(0,2,3):((-4,-3),(-1,0)),
 (1,-1,-2):((-5,-4),(-4,2)),(1,-1,-1):((-4,1),(-3,1)),
 (1,1,2):((-3,-2),(-4,2)),(2,-1,-1):((-2,3),(0,2)),
 (3,-1,-2):((-5,-4),(-3,0)),(3,-1,-1):((-5,-2),(-3,0)),
 (4,-1,-3):((-1,3),(-3,1)),(4,-1,-2):((-5,-2),(-4,0)),
 (4,-1,-1):((-1,2),(1,3)),(4,-1,1):((-3,1),(-4,0)),
 (4,-1,2):((-1,-5),(-4,0)),(4,-1,3):((-1,-4),(-4,0)),
 (5,-1,-2):((-5,-3),(-3,-1)),(8,-2,-3):((-2,3),(-4,0)),
 (8,-2,1):((-5,-1),(-4,0)),(8,-2,3):((-5,1),(-4,0)),
}

def normalize(g,key):
    p=min(g,key=key);assert g[p]==1
    return {sub(q,p):m for q,m in g.items()}

def plane_prefix(G,w,u):
    key=lambda p:(dot(w,p),p)
    pats={tuple(sorted(normalize(g,key).items())) for g in G}
    ds={p for g in pats for p,m in g if p!=(0,0)}
    assert all(dot(w,d)>0 for d in ds) and key(u)>=key((0,0))
    D={u,(0,0)};todo=[u]
    for p in todo:
        for d in ds:
            v=sub(p,d)
            if key(v)>=key((0,0)) and v not in D:D.add(v);todo.append(v)
    D=sorted(D,key=key);assert D[0]==(0,0)
    ix={p:i for i,p in enumerate(D)};C=[]
    for p in D:
        forms={tuple(sorted((ix[sub(p,d)],m) for d,m in g if d!=(0,0) and sub(p,d) in ix)) for g in pats}
        C.append(sorted(forms,key=lambda f:(len(f),f)))
    h=[0]*len(D);h[0]=1;nodes=0
    def rec(i):
        nonlocal nodes
        nodes+=1
        if i==len(D):return True
        lo=None;hi=None
        for f in C[i]:
            s=sum(h[j]*m for j,m in f)
            lo=-s if lo is None else max(lo,-s)
            hi=1-s if hi is None else min(hi,1-s)
            if lo>hi:return False
        for v in range(lo,hi+1):
            h[i]=v
            if rec(i+1):return True
        return False
    assert not rec(1),('unclosed prefix',w,u)
    return len(D),nodes

# A signed sum of coefficient functionals in the last plane. Each tuple is
# (P index, x slice, normalized target, signed integer weight).
LAST=[(0,-3,(-1,1),3),(3,0,(-3,2),1),(0,-3,(-4,3),7),
 (0,-3,(-6,3),7),(0,0,(-9,3),3),(2,-4,(-1,0),-7),
 (2,-4,(2,1),-1),(1,2,(-2,1),-1),(2,-4,(-3,1),-3),
 (1,2,(0,2),-3),(5,-3,(-4,1),-3),(1,-2,(-1,2),-7),
 (1,2,(-2,2),-1),(2,-4,(1,3),-7),(1,2,(-3,2),-1),
 (5,-4,(-1,3),-7),(2,-4,(-2,3),-6),(1,2,(-3,3),-1),
 (2,-4,(-4,3),-1),(1,-2,(-4,3),-6),(1,-2,(-5,3),-3),
 (3,-1,(-6,3),-7),(3,-1,(-9,3),-3)]

def last_plane(Ps):
    key=lambda p:(-p[0]+3*p[1],p)
    G=[slices(P,(1,0,0)) for P in Ps]
    C=Counter();upper=0
    for i,x,u,a in LAST:
        for d,m in normalize(G[i][x],key).items():
            v=sub(u,d)
            if key(v)>=key((0,0)):C[v]+=a*m
        upper+=max(0,a)
    C={p:v for p,v in C.items() if v}
    assert C=={(0,0):28} and upper==21
    print('last plane:',len(LAST),'coefficient inequalities,',28,'>',upper,flush=True)

def main():
    Ps,D=polys()
    # Unimodular shear sends the shared Q step to the third basis vector.
    Ps=[Counter({(x,y-5*z,z):m for (x,y,z),m in P.items()}) for P in Ps]
    assert D[-1]==(0,5,1)
    assert Counter(Ps[0].values())=={1:1212,2:18}
    N=candidate_normals(Ps)
    assert len(set(N))==210
    vertices=faces=0;left=[]
    for n in N:
        G=[g for P in Ps for g in slices(P,n).values()]
        assert any(all(m==1 for m in g.values()) for g in G)
        if any(g[p]>1 for g in G for p in hull(g)):vertices+=1;continue
        if face_exclusion(G):faces+=1;continue
        left.append(n)
    assert (vertices,faces)==(60,119)
    assert set(left)==set(PREFIX)|{(1,0,0)}
    print('vertex exclusions',vertices,'face exclusions',faces,'remaining',len(left),flush=True)
    nvar=nodes=0
    for n,(w,u) in PREFIX.items():
        G=[g for P in Ps for g in slices(P,n).values()]
        a,b=plane_prefix(G,w,u);nvar+=a;nodes+=b
    print('prefix exclusions',len(PREFIX),'variables',nvar,'nodes',nodes,flush=True)
    last_plane(Ps)
    print('ALL 210 PLANES EXCLUDED; no degree bound')

if __name__=='__main__':main()
