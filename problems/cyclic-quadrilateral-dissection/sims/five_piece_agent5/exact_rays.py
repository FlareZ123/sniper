"""Exact rational rays and strict linear feasibility for a fixed angle template."""
from fractions import Fraction as F
from math import gcd,lcm
from collections import defaultdict,deque

def ray(z):
    a,b=map(F,z);d=lcm(a.denominator,b.denominator);a,b=int(a*d),int(b*d);g=gcd(a,b)
    if not g:raise ValueError('zero ray')
    return a//g,b//g

def mul(a,b):return ray((a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]))
def conj(a):return a[0],-a[1]
def neg(a):return -a[0],-a[1]
def supp(a):return -a[0],a[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]

def angle_rays(P):
    ds=[ray(sub(P[(i+1)%len(P)],p)) for i,p in enumerate(P)]
    return [neg(mul(ds[i-1],conj(ds[i]))) for i in range(len(P))]

def generic(P):
    u=angle_rays(P);n=len(u)
    for mask in range(1,(1<<n)-1):
        z=(1,0)
        for i in range(n):
            if mask>>i&1:z=mul(z,u[i])
        if not z[1]:return False
    return True

def forest(t):
    b,L,orig,fs=t;V=b+L;true=[[v for v,a in f if not a] for f in fs]
    es=[(f[i],f[i+2]) for f in true for i in (0,1)]
    p=list(range(V));T=[];free=[]
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    for e,(u,v) in enumerate(es):
        a,c=root(u),root(v)
        if a==c:free.append(e)
        else:p[a]=c;T.append(e)
    return true,es,T,free

def get_rays(P,t,pars):
    b,L,orig,fs=t;V=b+L;flat={v for f in fs for v,a in f if a};true,es,T,free=forest(t)
    if len(pars)!=len(free):raise ValueError('number of half-angle tangents')
    ar=angle_rays(P);d=[(-1,0) if v<b or v in flat else (1,0) for v in range(V)]
    for i,v in enumerate(orig):d[v]=neg(ar[i]) if v in flat else ar[i]
    av={};adj=[set() for _ in range(V)]
    def put(e,u,z):
        a,c=es[e];v=c if a==u else a
        if z[1]<=0:return False
        zz=supp(z);av[(e,u)]=z;av[(e,v)]=zz
        d[u]=mul(d[u],conj(z));d[v]=mul(d[v],conj(zz));return True
    for e,x in zip(free,pars):
        x=F(x)
        if x<=0:return None
        if not put(e,es[e][0],ray((1-x*x,2*x))):return None
    for e in T:
        u,v=es[e];adj[u].add(e);adj[v].add(e)
    todo=deque(v for v in range(V) if len(adj[v])==1)
    while todo:
        u=todo.popleft()
        if len(adj[u])!=1:continue
        e=next(iter(adj[u]));a,c=es[e];v=c if a==u else a
        if not put(e,u,d[u]):return None
        adj[u].remove(e);adj[v].remove(e)
        if len(adj[v])==1:todo.append(v)
    if any(adj) or any(z!=(1,0) for z in d):return None
    A=defaultdict(list)
    for k,f in enumerate(fs):
        ff=[v for v,_ in f];tf=true[k]
        for i,(v,flatmark) in enumerate(f):
            u,w=ff[i-1],ff[(i+1)%len(ff)];a=(u,v);c=(v,w)
            if flatmark:z=(1,0)
            else:z=supp(av[(2*k+(tf.index(v)%2),v)])
            A[a].append((c,z));A[c].append((a,conj(z)))
            A[a].append(((v,u),(-1,0)));A[(v,u)].append((a,(-1,0)))
    start=(0,1);rs={start:ray(sub(P[1],P[0]))};todo=deque([start])
    while todo:
        a=todo.popleft()
        for c,z in A[a]:
            s=mul(rs[a],z)
            if c in rs:
                if rs[c]!=s:return None
            else:rs[c]=s;todo.append(c)
    for i,v in enumerate(orig):
        w=orig[(i+1)%len(orig)];z=ray(sub(P[(i+1)%len(P)],P[i]))
        while v!=w:
            if rs[(v,(v+1)%b)]!=z:return None
            v=(v+1)%b
    return rs

def rref(A,n):
    A=[list(map(F,row)) for row in A];pivs=[];r=0
    for c in range(n):
        k=next((k for k in range(r,len(A)) if A[k][c]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];v=A[r][c];A[r]=[x/v for x in A[r]]
        for j in range(len(A)):
            if j==r or not A[j][c]:continue
            v=A[j][c];A[j]=[x-v*y for x,y in zip(A[j],A[r])]
        pivs.append(c);r+=1
    if any(not any(row[:n]) and row[n] for row in A):return None
    free=[j for j in range(n) if j not in pivs];m=len(free)
    forms=[[F(0)]*(m+1) for _ in range(n)]
    for k,j in enumerate(free):forms[j][k+1]=F(1)
    for i,c in enumerate(pivs):forms[c]=[A[i][n]]+[-A[i][j] for j in free]
    return forms

def normal(row):
    den=lcm(*(x.denominator for x in row));xs=[int(x*den) for x in row];g=gcd(*xs)
    return tuple(F(x//g) for x in xs) if g else tuple(xs)

def strict_linear(rows,m):
    """Rows represent b + a*x > 0. Exact Fourier-Motzkin with witness."""
    rows=set(normal(tuple(map(F,r))) for r in rows)
    if any(not any(r[1:]) and r[0]<=0 for r in rows):return None
    rows=[r for r in rows if any(r[1:])]
    if m==0:return []
    k=min(range(1,m+1),key=lambda j:sum(r[j]>0 for r in rows)*sum(r[j]<0 for r in rows))
    lo=[r for r in rows if r[k]>0];hi=[r for r in rows if r[k]<0];zero=[r for r in rows if not r[k]]
    rem=lambda r:r[:k]+r[k+1:]
    news=[rem(r) for r in zero]
    for a in lo:
        for b in hi:news.append(rem(tuple(-b[k]*x+a[k]*y for x,y in zip(a,b))))
    z=strict_linear(news,m-1)
    if z is None:return None
    def bound(r):return -(r[0]+sum(a*x for a,x in zip(rem(r)[1:],z)))/r[k]
    L=max(map(bound,lo),default=None);U=min(map(bound,hi),default=None)
    x=(L+U)/2 if L is not None and U is not None else L+1 if L is not None else U-1 if U is not None else F(0)
    if L is not None and x<=L or U is not None and x>=U:raise AssertionError('FM')
    return z[:k-1]+[x]+z[k-1:]

def solve(P,t,pars):
    P=[tuple(map(F,p)) for p in P];b,L,orig,fs=t;V=b+L
    rs=get_rays(P,t,pars)
    if rs is None:return None
    fix=dict(zip(orig,P));free=[v for v in range(V) if v not in fix];ix={v:2*i for i,v in enumerate(free)};n=2*len(free)
    eq=[];ineq=[]
    for u,v in sorted(rs):
        if u>v:continue
        dx,dy=rs[(u,v)]
        def form(a,c):
            row=[F(0)]*(n+1)
            for w,s in [(u,-1),(v,1)]:
                if w in fix:row[0]+=s*(a*fix[w][0]+c*fix[w][1])
                else:row[1+ix[w]]+=s*a;row[2+ix[w]]+=s*c
            return row
        r=form(-dy,dx);eq.append(r[1:]+[-r[0]])
        ineq.append(form(dx,dy))
    forms=rref(eq,n)
    if forms is None:return None
    m=len(forms[0])-1 if n else 0
    rows=[]
    for r in ineq:
        z=[r[0]]+[F(0)]*m
        for i,a in enumerate(r[1:]):
            if a:z=[x+a*y for x,y in zip(z,forms[i])]
        rows.append(z)
    z=strict_linear(rows,m)
    if z is None:return None
    vals=[r[0]+sum(a*x for a,x in zip(r[1:],z)) for r in forms]
    pts=[fix[v] if v in fix else tuple(vals[ix[v]:ix[v]+2]) for v in range(V)]
    assert all(cross(rs[(u,v)],sub(pts[v],pts[u]))==0 and dot(rs[(u,v)],sub(pts[v],pts[u]))>0 for u,v in rs)
    return pts

def certificate(P,t,pts):
    """Independent geometric checker, no angle arithmetic."""
    b,L,orig,fs=t;V=b+L;P=[tuple(map(F,p)) for p in P];pts=[tuple(map(F,p)) for p in pts]
    assert len(pts)==V and len(set(pts))==V and all(pts[v]==P[i] for i,v in enumerate(orig))
    for i,v in enumerate(orig):
        w=orig[(i+1)%len(orig)];d=sub(pts[w],pts[v]);a=v
        while a!=w:
            c=(a+1)%b;e=sub(pts[c],pts[a]);assert cross(d,e)==0 and dot(d,e)>0;a=c
    from collections import Counter
    edges=Counter()
    for f in fs:
        ff=[v for v,_ in f];true=[v for v,a in f if not a]
        assert len(true)==4 and len(set(ff))==len(ff)
        for i,v in enumerate(ff):
            a,c=ff[i-1],ff[(i+1)%len(ff)];u,w=sub(pts[v],pts[a]),sub(pts[c],pts[v]);
            if f[i][1]:assert cross(u,w)==0 and dot(u,w)>0
            else:assert cross(u,w)>0
            edges[v,c]+=1
        turns=[mul(ray(sub(pts[true[(i+1)%4]],pts[v])),conj(ray(sub(pts[v],pts[true[i-1]])))) for i,v in enumerate(true)]
        assert mul(turns[0],turns[2])==(-1,0) and mul(turns[1],turns[3])==(-1,0)
    assert all(edges[i,(i+1)%b]==1 and edges[(i+1)%b,i]==0 for i in range(b))
    for (a,c),count in edges.items():
        assert count-edges[c,a]==(1 if a<b and c==(a+1)%b else -1 if c<b and a==(c+1)%b else 0)
    return True
