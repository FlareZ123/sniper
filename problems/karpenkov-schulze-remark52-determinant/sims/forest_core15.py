"""Exact independent force elimination and two-terminal forest-core tests.
Standard library only. Reproduce: python3 forest_core15.py.
"""
from fractions import Fraction as Q
from itertools import combinations
import random


def edge(a,b): return tuple(sorted((a,b)))
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def wedge(a,b): return a[0]*b[1]-a[1]*b[0]
def B(p,a,b,c): return wedge(sub(p[b],p[a]),sub(p[c],p[a]))
def invsign(seq): return (-1)**sum(x>y for i,x in enumerate(seq) for y in seq[i+1:])
def det(M):
    M=[list(map(Q,row)) for row in M]; n=len(M); d=Q(1)
    assert all(len(row)==n for row in M)
    for i in range(n):
        pivot=next((j for j in range(i,n) if M[j][i]),None)
        if pivot is None: return Q(0)
        if pivot!=i: M[i],M[pivot]=M[pivot],M[i]; d=-d
        q=M[i][i]; d*=q
        for j in range(i+1,n):
            c=M[j][i]/q
            if c:
                for k in range(i+1,n): M[j][k]-=c*M[i][k]
                M[j][i]=0
    return d

def rank(M):
    M=[list(map(Q,row)) for row in M]; a=0
    if not M: return 0
    for i in range(len(M[0])):
        pivot=next((j for j in range(a,len(M)) if M[j][i]),None)
        if pivot is None: continue
        M[a],M[pivot]=M[pivot],M[a]; q=M[a][i]
        for j in range(a+1,len(M)):
            c=M[j][i]/q
            if c:
                for k in range(i+1,len(M[0])): M[j][k]-=c*M[a][k]
                M[j][i]=0
        a+=1
        if a==len(M): break
    return a

def force(p,E):
    M=[[Q(0) for _ in E] for _ in range(2*len(p))]
    for j,(a,b) in enumerate(E):
        d=sub(p[b],p[a]); M[2*a][j],M[2*a+1][j]=d
        M[2*b][j],M[2*b+1][j]=-d[0],-d[1]
    return M

def nh(p,E):
    A=[[] for _ in p]
    for a,b in E: A[a].append(b); A[b].append(a)
    return all(B(p,i,j,k)!=0 for i,ns in enumerate(A) for j,k in combinations(ns,2))

def condensed(p,E,h):
    """Return signed pivot product, representative order, pivot order, row order,
    full hub force columns and component amplitudes (one normalized per tree)."""
    N=len(p); E=sorted(E); A=[[] for _ in p]
    for a,b in E: A[a].append(b); A[b].append(a)
    idx={e:i for i,e in enumerate(E)}
    seen=set(); cols=[]; reps=[]; pivs=[]; rcore=[]; product=Q(1); parts=[]
    for root0 in range(h,N):
        if root0 in seen: continue
        comp={root0}; todo=[root0]
        while todo:
            v=todo.pop()
            for w in A[v]:
                if w>=h and w not in comp: comp.add(w);todo.append(w)
        seen|=comp
        root,parent=next((v,w) for v in sorted(comp) for w in A[v] if w<h)
        rep=edge(root,parent); reps.append(idx[rep]); s={rep:Q(1)}
        queue=[(root,parent)]; done=set()
        for v,a in queue:
            assert v not in done and len(A[v])==3
            done.add(v); b,c=[w for w in A[v] if w!=a]
            rcore.extend([2*v,2*v+1]); pivs.extend([idx[edge(v,b)],idx[edge(v,c)]])
            P=B(p,v,b,c); assert P; product*=P
            d=sub(p[a],p[v]); u=sub(p[b],p[v]); w=sub(p[c],p[v]); t=s[edge(v,a)]
            s[edge(v,b)]=-t*wedge(d,w)/P; s[edge(v,c)]=-t*wedge(u,d)/P
            for child in (b,c):
                if child>=h: queue.append((child,v))
        assert done==comp
        f=[Q(0)]*(2*h)
        for (a,b),t in s.items():
            if a<h:
                d=sub(p[b],p[a]);f[2*a]+=t*d[0];f[2*a+1]+=t*d[1]
            if b<h:
                d=sub(p[a],p[b]);f[2*b]+=t*d[0];f[2*b+1]+=t*d[1]
        cols.append(f);parts.append((comp,s,f))
    for j,(a,b) in enumerate(E):
        if b<h:
            reps.append(j);f=[Q(0)]*(2*h);d=sub(p[b],p[a]);f[2*a],f[2*a+1]=d;f[2*b],f[2*b+1]=-d[0],-d[1];cols.append(f)
    assert sorted(pivs+reps)==list(range(len(E)))
    W=list(map(list,zip(*cols))) if cols else [[] for _ in range(2*h)]
    return product,reps,pivs,rcore,W,parts

def check(p,E,h,terminal=False):
    E=sorted(E); M=force(p,E); P,reps,pivs,core,W,parts=condensed(p,E,h)
    assert rank(M)==2*(len(p)-h)+rank(W)
    assert len(E)==2*len(p)-3
    pins={0,1,2}; rows=[i for i in range(len(M)) if i not in pins]
    hrows=[i for i in range(2*h) if i not in pins]
    D=det([M[i] for i in rows]); residual=det([W[i] for i in hrows])
    sign=invsign([rows.index(i) for i in core+hrows])*invsign(pivs+reps)
    assert D==sign*P*residual
    if terminal:
        E2=[];g=[]
        for comp,s,f in parts:
            hubs=sorted({a for e in s for a in e if a<h}); assert len(hubs)==2
            a,b=hubs; j=next(v for v in comp if edge(a,v) in s and edge(b,v) in s)
            q=wedge(f[2*a:2*a+2],sub(p[j],p[a]))/B(p,a,b,j)
            d=sub(p[b],p[a]); assert f[2*a:2*a+2]==[q*x for x in d]
            assert f[2*b:2*b+2]==[-q*x for x in d]
            E2.append((a,b));g.append(q)
        for a,b in E:
            if b<h: E2.append((a,b));g.append(Q(1))
        H=force(p[:h],E2); assert W==[[x*t for x,t in zip(row,g)] for row in H]
        assert rank(W)==rank([[x for x,t in zip(row,g) if t] for row in H])
        assert residual==det([H[i] for i in hrows])*prod(g)
    return D, W

def prod(xs):
    z=Q(1)
    for x in xs:z*=x
    return z

def g8(a,b,n):
    # Original core vertices 3,4,5,6,7,8 become n..n+5.
    return [edge(x,n+j) for x in (a,b) for j in range(4)]+[edge(n,n+4),edge(n+1,n+4),edge(n+2,n+5),edge(n+3,n+5),edge(n+4,n+5)]

def remark52(p):
    # Original labels 1..8; source ratios, force central-edge pivot sign.
    z=lambda *v:B(p,*(i-1 for i in v))
    M1=z(1,4,2)*z(4,7,8)*z(7,3,2)*z(3,1,5)/(Q(z(1,4,5)*z(4,7,2)*z(7,3,8)*z(3,1,2)))
    M2=z(1,6,2)*z(6,8,5)*z(8,7,4)*z(7,3,2)*z(3,1,5)/(Q(z(1,6,5)*z(6,8,2)*z(8,7,5)*z(7,3,4)*z(3,1,2)))
    E=sorted(g8(0,1,2)); F=force(p,E); rows=list(range(3,16)); D=-det([F[i] for i in rows])
    PP=z(1,4,2)*z(1,6,2)*z(6,8,5)*z(8,7,4)*z(7,3,2)*z(3,1,5)
    assert D==(p[1][1]-p[0][1])*PP*(1/M1+1/M2-1)
    # Independent central-edge pivot order: 37,47,58,68,13,23,14,24,15,25,16,26,78.
    cperm=[8,9,10,11,0,4,1,5,2,6,3,7,12]; rperm=[12,13,14,15,4,5,6,7,8,9,10,11,3]
    assert invsign(cperm)==1 and invsign([rows.index(i) for i in rperm])==1
    P=z(7,3,4)*z(8,5,6)*z(3,1,2)*z(4,1,2)*z(5,1,2)*z(6,1,2)
    assert det([[F[i][j] for j in cperm[:-1]] for i in rperm[:-1]])==P
    assert P*z(8,7,4)*z(7,3,2)/Q(z(7,3,4)*z(3,1,2)) == z(7,3,2)*z(8,7,4)*z(1,4,2)*z(6,8,5)*z(1,2,5)*z(1,6,2)
    return D


def random_p(n,E,rng,horizontal=False):
    while True:
        p=[(rng.randrange(-40,41),rng.randrange(-40,41)) for _ in range(n)]
        if horizontal:p[1]=(p[1][0],p[0][1])
        if len(set(p))==n and nh(p,E):return p

def main():
    rng=random.Random(26121397715)
    example=[(3,-6),(-3,6),(1,-6),(-4,3),(-1,6),(4,-3),(-3,3),(3,-3)]
    assert remark52(example)==0
    check(example,g8(0,1,2),2,True)
    for i in range(120):
        p=random_p(8,g8(0,1,2),rng,i%5==0);remark52(p);check(p,g8(0,1,2),2,True)
    # Three-terminal K3,3, then mixed two-/three-terminal cores.
    for i in range(60):
        E=[edge(a,b) for a in range(3) for b in range(3,6)]
        check(random_p(6,E,rng,i%5==0),E,3)
        E=g8(0,1,3)+[edge(a,9) for a in range(3)]+[(1,2)]
        check(random_p(10,E,rng,i%5==0),E,3)
    # Replace each edge of a triangular hub graph by G8; local factors multiply.
    E=g8(0,1,3)+g8(1,2,9)+g8(0,2,15)
    for i in range(30):check(random_p(21,E,rng,i%5==0),E,3,True)
    # A direct hub edge plus two G8 replacements.
    E=g8(0,1,3)+g8(1,2,9)+[(0,2)]
    for i in range(30):check(random_p(15,E,rng,i%5==0),E,3,True)
    print('PASS: source example + 120 G8 central-edge checks; 120 mixed/general forest-core and 60 two-terminal multicomponent exact rank/determinant tests.')

if __name__=='__main__':main()
