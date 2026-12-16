"""Symbolic certificate: Q(P)=5 for P=(0,0),(1,-1),(2,-4),(3,-9),(3/2,y), y>=100.
Requires SymPy. All signs are proved on x=y-100>=0 by exact root counting.
"""
from collections import defaultdict,deque
from itertools import combinations
import sympy as s
from enum_exact import maps,templates
from exact_rays import forest,sub,cross,dot,conj,neg,supp
from replay_exact import T_CHAIN
x=s.symbols('x', nonnegative=True); y=x+100
P=[(0,0),(1,-1),(2,-4),(3,-9),(s.Rational(3,2),y)]

def sign(a):
    n,d=map(s.expand,s.fraction(s.cancel(a)))
    if n==0:return 0
    def ps(p):
        p=s.Poly(p,x);assert p.eval(0)!=0 and p.count_roots(0,s.oo)==0,p
        return s.sign(p.eval(0))
    return ps(n)*ps(d)

def ray(z):
    a,b=map(s.cancel,z);g=s.gcd(a,b);assert g!=0
    sg=sign(g);a,b=s.cancel(a/g*sg),s.cancel(b/g*sg)
    lc=abs(s.Poly(a if a!=0 else b,x).LC())
    return s.cancel(a/lc),s.cancel(b/lc)

def mul(a,b):return ray((a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]))

def angle_rays(P):
    ds=[ray(sub(P[(i+1)%len(P)],p)) for i,p in enumerate(P)]
    return [neg(mul(ds[i-1],conj(ds[i]))) for i in range(len(P))]

def get_rays(P,t):
    b,L,orig,fs=t;V=b+L;flat={v for f in fs for v,a in f if a};true,es,T,free=forest(t)
    assert not free
    ar=angle_rays(P);d=[(-1,0) if v<b or v in flat else (1,0) for v in range(V)]
    for i,v in enumerate(orig):d[v]=neg(ar[i]) if v in flat else ar[i]
    av={};adj=[set() for _ in range(V)]
    def put(e,u,z):
        a,c=es[e];v=c if a==u else a
        assert sign(z[1])>0
        zz=supp(z);av[(e,u)]=z;av[(e,v)]=zz
        d[u]=mul(d[u],conj(z));d[v]=mul(d[v],conj(zz))
    for e in T:
        u,v=es[e];adj[u].add(e);adj[v].add(e)
    todo=deque(v for v in range(V) if len(adj[v])==1)
    while todo:
        u=todo.popleft()
        if len(adj[u])!=1:continue
        e=next(iter(adj[u]));a,c=es[e];v=c if a==u else a
        put(e,u,d[u]);adj[u].remove(e);adj[v].remove(e)
        if len(adj[v])==1:todo.append(v)
    assert not any(adj) and all(z==(1,0) for z in d)
    A=defaultdict(list)
    for k,f in enumerate(fs):
        ff=[v for v,_ in f];tf=true[k]
        for i,(v,flatmark) in enumerate(f):
            u,w=ff[i-1],ff[(i+1)%len(ff)];a=(u,v);c=(v,w)
            z=(1,0) if flatmark else supp(av[(2*k+(tf.index(v)%2),v)])
            A[a].append((c,z));A[c].append((a,conj(z)))
            A[a].append(((v,u),(-1,0)));A[(v,u)].append((a,(-1,0)))
    start=(0,1);rs={start:ray(sub(P[1],P[0]))};todo=deque([start])
    while todo:
        a=todo.popleft()
        for c,z in A[a]:
            w=mul(rs[a],z)
            if c in rs:assert rs[c]==w
            else:rs[c]=w;todo.append(c)
    for i,v in enumerate(orig):
        w=orig[(i+1)%len(orig)];z=ray(sub(P[(i+1)%len(P)],P[i]))
        while v!=w:
            assert rs[(v,(v+1)%b)]==z;v=(v+1)%b
    return rs

def linear_system(t):
    r=get_rays(P,t);b,L,orig,fs=t;fix=dict(zip(orig,P));unknowns=[];pts=[]
    for v in range(b+L):
        if v in fix:pts.append(fix[v]);continue
        zz=s.symbols(f'a{v} b{v}');pts.append(zz);unknowns.extend(zz)
    eq=[];ineq={}
    for (u,v),w in sorted(r.items()):
        if u>v:continue
        d=sub(pts[v],pts[u]);eq.append(s.expand(cross(w,d)));ineq[u,v]=dot(w,d)
    return pts,unknowns,eq,ineq

def lower(t):
    pts,unknowns,eq,ineq=linear_system(t)
    # Fix b8 symbolically; solve remaining seven unknowns using a square minor.
    b8=s.Symbol('b8');uv=[z for z in unknowns if z!=b8]
    A,B=s.linear_eq_to_matrix(eq,uv)
    rows=list(A.T.rref()[1]);assert len(rows)==len(uv)
    M=A[rows,:];assert sign(M.det())!=0
    sol=dict(zip(uv,M.inv()*B[rows,:]));sol={k:s.cancel(v) for k,v in sol.items()}
    assert all(s.cancel(e.subs(sol,simultaneous=True))==0 for e in eq)
    # At (1,7) inequality is increasing in b8 with negative intercept;
    # at (4,8) decreasing with negative intercept. Thus b8>0 and b8<0.
    for edge,sg in [((1,7),1),((4,8),-1)]:
        e=s.cancel(ineq[edge].subs(sol,simultaneous=True));a=s.diff(e,b8);c=e.subs(b8,0)
        assert s.cancel(e-a*b8-c)==0 and sign(a)==sg and sign(c)==-1

def upper():
    pts,uv,eq,ineq=linear_system(T_CHAIN)
    solset=s.linsolve(eq,uv);sol=dict(zip(uv,next(iter(solset))))
    a10,b10=s.symbols('a10 b10');av=s.Rational(7,19)+21/y;bv=6-5*av+s.Rational(2,3)/y
    sol={k:s.cancel(v.subs({a10:av,b10:bv},simultaneous=True)) for k,v in sol.items()}
    assert all(s.cancel(e.subs(sol,simultaneous=True))==0 for e in eq)
    assert all(sign(e.subs(sol,simultaneous=True))==1 for e in ineq.values())
    # Distinct vertices, independently of the edge positivity check.
    vv=[tuple(s.cancel(s.sympify(v).subs(sol,simultaneous=True)) for v in p) for p in pts]
    for a,b in combinations(vv,2):
        d=sub(a,b);assert sign(d[0]**2+d[1]**2)==1

def main():
    # P is simple with reflex vertices 1,2: its three lower edges
    # increase in x, and the two edges to the apex lie above that chain.
    a=angle_rays(P)
    for k in range(1,5):
        for ids in combinations(range(5),k):
            z=(1,0)
            for i in ids:z=mul(z,a[i])
            assert sign(z[1])!=0
    for ids in combinations(range(5),4):
        M=s.Matrix([[P[i][0],P[i][1],P[i][0]**2+P[i][1]**2,1] for i in ids]);assert sign(M.det())!=0
    ts=templates(4,5,(1,2),maps(4,5));assert len(ts)==2
    for t in ts:lower(t)
    upper()
    print('Exact certificate: Q(P_y)=5 for every real y>=100.')
if __name__=='__main__':main()
