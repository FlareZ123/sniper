"""Exact rational equal-area strict quadrangulation from a conforming triangulation.

The input is a finite list of nondegenerate rational triangles, with disjoint
interiors, whose union is a connected polygonal domain. Shared triangle sides
must be conforming. This module checks local incidence and connectivity, but
assumes the geometric conforming-triangulation premise (not a general polygon
validator). All returned coordinates and area checks use Fraction.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import ceil


def add(a,b): return (a[0]+b[0], a[1]+b[1])
def sub(a,b): return (a[0]-b[0], a[1]-b[1])
def mul(s,a): return (s*a[0], s*a[1])
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def det(a,b): return a[0]*b[1]-a[1]*b[0]
def turn(a,b,c): return det(sub(b,a),sub(c,a))
def lerp(a,b,t): return add(a,mul(t,sub(b,a)))
def area2(poly): return sum(det(a,b) for a,b in zip(poly,poly[1:]+poly[:1]))
def edge(a,b): return tuple(sorted((a,b)))


def ccw_triangle(t):
    t=tuple((F(x),F(y)) for x,y in t)
    if len(t)!=3 or area2(t)==0:
        raise ValueError('nondegenerate triangle required')
    return t if area2(t)>0 else (t[0],t[2],t[1])


def strict_quad(q):
    return len(q)==4 and len(set(q))==4 and all(turn(q[i],q[(i+1)%4],q[(i+2)%4])>0 for i in range(4))


def solve3(rows):
    """Solve three exact linear equalities. None for dependent rows."""
    a=[list(r) for r in rows]
    for i in range(3):
        pivot=next((j for j in range(i,3) if a[j][i]),None)
        if pivot is None: return None
        a[i],a[pivot]=a[pivot],a[i]
        v=a[i][i]
        a[i]=[x/v for x in a[i]]
        for j in range(3):
            if j!=i:
                c=a[j][i]
                a[j]=[x-c*y for x,y in zip(a[j],a[i])]
    return tuple(r[3] for r in a)


def rational_center(t):
    """LP in barycentric lambda_0, lambda_1, and positive slack delta.

    All inequalities are row[0]*l0+row[1]*l1+row[2]*delta <= row[3].
    The incenter witnesses positive slack. Enumerating all 3-row vertices
    is an exact constant-dimensional rational LP algorithm.
    """
    A,B,C=t
    rows=[(-1,0,1,0),(0,-1,1,0),(1,1,1,1),(0,0,-1,0)]
    for U,V in zip(t,t[1:]+t[:1]):
        d=sub(V,U); L=dot(d,d)
        k0=dot(sub(C,U),d); k1=dot(sub(A,C),d); k2=dot(sub(B,C),d)
        rows += [(-k1,-k2,L,k0),(k1,k2,L,L-k0)]
    rows=[tuple(map(F,row)) for row in rows]
    best=None
    for chosen in combinations(rows,3):
        x=solve3(chosen)
        if x is None: continue
        if all(sum(r[i]*x[i] for i in range(3))<=r[3] for r in rows):
            if best is None or x[2]>best[2]: best=x
    assert best is not None and best[2]>0
    l0,l1,_=best; l2=1-l0-l1
    p=add(add(mul(l0,A),mul(l1,B)),mul(l2,C))
    return p


def triangle_edges(t): return [edge(t[i],t[(i+1)%3]) for i in range(3)]


def incidence_area(t,p):
    return {edge(t[i],t[(i+1)%3]):turn(t[i],t[(i+1)%3],p) for i in range(3)}


def feet_interior(t,p):
    return all(0<dot(sub(p,U),sub(V,U))<dot(sub(V,U),sub(V,U)) for U,V in zip(t,t[1:]+t[:1]))


def center_from_incidence(t,x):
    S=area2(t)
    return tuple(sum(x[edge(t[(i+1)%3],t[(i+2)%3])]*t[i][j] for i in range(3))/S for j in range(2))


def threshold(triangles):
    """Return normalized triangles, baseline incidence data, graph, and N."""
    ts=[ccw_triangle(t) for t in triangles]
    if not ts: raise ValueError('empty triangulation')
    centers=[rational_center(t) for t in ts]
    xs=[incidence_area(t,p) for t,p in zip(ts,centers)]
    inc=defaultdict(list); margins=[]
    for i,(t,p,x) in enumerate(zip(ts,centers,xs)):
        assert min(x.values())>0 and feet_interior(t,p)
        margins.extend(z/2 for z in x.values())
        for U,V in zip(t,t[1:]+t[:1]):
            e=edge(U,V); inc[e].append(i)
            d=sub(V,U); L=dot(d,d); v=dot(sub(p,U),d)
            rho=min(v,L-v)
            K=sum(abs(dot(sub(w,U),d)) for w in t)/area2(t)
            assert rho>0 and K>0
            margins.append(rho/(2*K))
    if any(len(ids)>2 for ids in inc.values()): raise ValueError('nonconforming edge incidence')
    graph=[[] for _ in ts]
    for e,ids in inc.items():
        if len(ids)==2:
            i,j=ids; graph[i].append((j,e)); graph[j].append((i,e))
            U,V=e
            assert turn(U,V,centers[i])*turn(U,V,centers[j])<0
    parent={0:None}; order=[0]
    for i in order:
        for j,e in graph[i]:
            if j not in parent:
                parent[j]=(i,e); order.append(j)
    if len(order)!=len(ts): raise ValueError('disconnected edge dual')
    ys={e:sum(xs[i][e] for i in ids) for e,ids in inc.items()}
    S=sum(area2(t) for t in ts)
    assert sum(ys.values())==S
    N=3 if len(ts)==1 else 1+ceil(max(12*len(inc)*S/min(margins),3*S/min(ys.values())))
    return ts,xs,inc,ys,parent,order,S,N


def dyadic_above(bound):
    D=1
    while D<=bound: D*=2
    return D


def largest_grid(D,ok):
    """Largest integer j in [0,D] with a monotone decreasing predicate."""
    lo,hi=0,D+1
    while hi-lo>1:
        m=(lo+hi)//2
        if ok(F(m,D)): lo=m
        else: hi=m
    return F(lo,D)


def split_quad(q,k):
    """Split strict CCW rational quad into exactly k strict equal-area quads."""
    assert strict_quad(q) and k>=1
    if k==1: return [q]
    A,B,C,D=q; U=sub(B,A); V=sub(C,D); W=sub(D,A)
    a,b,c=det(U,W),det(U,V),det(V,W)
    T=a+b+c
    assert T==area2(q)
    m=min(a,a+b,c,c+b); M=max(a,a+b,c,c+b)
    assert m>0
    grid=dyadic_above(32*M*M*k/(m*T))
    cuts=[(A,D)]; last_t=last_s=F(0)
    for i in range(1,k):
        target=F(i,k)*T
        t=largest_grid(grid,lambda t:(a+c)*t+b*t*t<=target)
        s=(target-a*t)/(c+b*t)
        assert last_t<t<1 and last_s<s<1
        assert a*t+c*s+b*t*s==target
        cuts.append((lerp(A,B,t),lerp(D,C,s)))
        last_t,last_s=t,s
    cuts.append((B,C))
    out=[(p,r,s,q) for (p,q),(r,s) in zip(cuts,cuts[1:])]
    assert all(strict_quad(q) and area2(q)==T/k for q in out)
    return out


def three_quads(t):
    C=mul(F(1,3),add(add(t[0],t[1]),t[2]))
    mids=[lerp(t[i],t[(i+1)%3],F(1,2)) for i in range(3)]
    out=[(t[i],mids[i],C,mids[(i-1)%3]) for i in range(3)]
    assert all(strict_quad(q) and area2(q)==area2(t)/3 for q in out)
    return out


def triangle_n(t,n):
    """All n>=3, rational independent radial parameters, no square roots."""
    assert n>=3
    A,B,C=t; grid=dyadic_above(32*n*n)
    cuts=[]; last_r=last_s=F(0)
    for j in range(3,n):
        target=F(j,n)
        r=largest_grid(grid,lambda r:r*r<=target)
        s=target/r
        assert last_r<r<1 and last_s<s<1
        assert r*s==target
        cuts.append((lerp(A,B,r),lerp(A,C,s)))
        last_r,last_s=r,s
    cuts.append((B,C))
    out=three_quads((A,*cuts[0]))
    out += [(p,r,s,q) for (p,q),(r,s) in zip(cuts,cuts[1:])]
    assert len(out)==n and all(strict_quad(q) and area2(q)==area2(t)/n for q in out)
    return out


def quadrangulate(triangles,n):
    """Exact rational output for every n>=threshold(triangles)[-1]."""
    ts,xs,inc,ys,parent,order,S,N=threshold(triangles)
    if n<N: raise ValueError(f'constructive guarantee requires n >= {N}')
    if len(ts)==1: return triangle_n(ts[0],n)
    u=S/n; root_edge=next(e for e,ids in inc.items() if len(ids)==2)
    k={}
    for e,ids in inc.items():
        if e==root_edge: continue
        k[e]=ys[e]//u if len(ids)==2 else 3*(ys[e]//(3*u))
    k[root_edge]=n-sum(k.values())
    assert min(k.values())>0 and sum(k.values())==n
    for e,ids in inc.items(): xs[ids[0]][e]+=k[e]*u-ys[e]
    residual=[sum(x.values())-area2(t) for t,x in zip(ts,xs)]
    for i in reversed(order[1:]):
        j,e=parent[i]; v=residual[i]
        xs[i][e]-=v; xs[j][e]+=v
        residual[i]=0; residual[j]+=v
    assert all(r==0 for r in residual)
    cs=[center_from_incidence(t,x) for t,x in zip(ts,xs)]
    for t,x,c in zip(ts,xs,cs):
        assert min(x.values())>0 and sum(x.values())==area2(t)
        assert incidence_area(t,c)==x and feet_interior(t,c)
    assert all(sum(xs[i][e] for i in ids)==k[e]*u for e,ids in inc.items())
    out=[]
    for e,ids in inc.items():
        U,V=e
        if len(ids)==2:
            P,Q=(cs[i] for i in ids)
            if turn(U,V,P)<0: P,Q=Q,P
            q=(U,Q,V,P)
            assert strict_quad(q) and area2(q)==k[e]*u
            out.extend(split_quad(q,k[e]))
        else:
            t=ccw_triangle((U,V,cs[ids[0]])); assert k[e]%3==0
            assert area2(t)==k[e]*u
            for q in three_quads(t): out.extend(split_quad(q,k[e]//3))
    assert len(out)==n and all(strict_quad(q) and area2(q)==u for q in out)
    return out


def self_test():
    # Acute, obtuse, and very thin rational triangles; every n=3..30.
    triangles=[((0,0),(2,0),(0,1)),((0,0),(4,0),(1,F(1,7))),((0,0),(1,0),(3,2))]
    count=0
    for t in triangles:
        for n in range(3,31):
            count+=len(quadrangulate([t],n))
    # Non-parallelogram and obtuse convex quads; direct strip stress tests.
    for q in [((0,0),(5,0),(4,3),(1,2)),((0,0),(2,0),(5,1),(4,F(3,2)))]:
        q=tuple(tuple(map(F,p)) for p in q)
        assert strict_quad(q)
        for k in (2,3,7,17,53): count+=len(split_quad(q,k))
    # Two conforming triangles in a square.  The integer bound is
    # deliberately conservative but the algorithm runs at consecutive counts.
    square=[((0,0),(1,0),(1,1)),((0,0),(1,1),(0,1))]
    N=threshold(square)[-1]
    for n in (N,N+1): count+=len(quadrangulate(square,n))
    print(f'PASS rational equal-area/strict-turn assertions; {count} output quads; square threshold={N}')
    # Nonconvex L domain: three unit squares, conformingly triangulated.
    L=[]
    for x,y in [(0,0),(1,0),(0,1)]:
        a=(x,y); b=(x+1,y); c=(x+1,y+1); d=(x,y+1)
        L.extend(((a,b,c),(a,c,d)))
    NL=threshold(L)[-1]
    q=quadrangulate(L,NL)
    print(f'PASS nonconvex L domain; {len(q)} quads; doubled area per quad={area2(q[0])}')


if __name__=='__main__': self_test()
