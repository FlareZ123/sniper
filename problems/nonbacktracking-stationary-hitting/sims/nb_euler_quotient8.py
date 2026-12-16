#!/usr/bin/env python3
"""Exact rational checker for the Eulerian quotient/Kemeny companion.

Every dense block is K_(d+1) minus a matching of its designated ports.
Only ordinary, non-target vertices of one block are grouped. The reduced
conductance system is exact by permutations of those vertices.
"""
from collections import defaultdict
from fractions import Fraction as F
import sympy as sp


def solve(n, edges, source, sink):
    """Edges (a,b,conductance), source has total zero; sink potential zero."""
    L = sp.zeros(n, n)
    for a, b, c in edges:
        L[a,a] += c; L[b,b] += c
        L[a,b] -= c; L[b,a] -= c
    keep = [i for i in range(n) if i != sink]
    h = L.extract(keep, keep).inv(method='DM') * sp.Matrix([source[i] for i in keep])
    v = [F(0)] * n
    for i, x in zip(keep, h):
        v[i] = F(x)
    return v


def quotient(n, es, pi):
    ee = [(a,b,sp.Integer(1)) for a,b in es]
    L = sp.zeros(n,n)
    for a,b in es:
        L[a,a]+=1; L[b,b]+=1; L[a,b]-=1; L[b,a]-=1
    inv = L[:-1,:-1].inv(method='DM')
    G = [[F(inv[i,j]) if i<n-1 and j<n-1 else F(0) for j in range(n)] for i in range(n)]
    R = [[G[i][i]+G[j][j]-2*G[i][j] for j in range(n)] for i in range(n)]
    w = [R[a][b] for a,b in es]
    assert sum(w)==n-1 and all(0<=x<=1 for x in w)
    z = [sum(pi[s]*(R[s][a]-R[s][b]) for s in range(n)) for a,b in es]
    roots = [sum((1-wj)**2+3*(R[s][a]-R[s][b])**2 for wj,(a,b) in zip(w,es)) for s in range(n)]
    assert len(set(roots))==1 and roots[0]<=len(es), ('tau',roots)
    avgr = sum(pi[s]*pi[t]*R[s][t] for s in range(n) for t in range(n))
    S = sum((wj*wj+zj*zj)/2 for wj,zj in zip(w,z))
    assert S == F(roots[0]-len(es),6) + (sum(w)+sum(x*x for x in w))/3-avgr
    assert S <= F(2*(n-1),3)-sum(x*(1-x) for x in w)/3-avgr
    # Independently solve the actual source-to-target systems, not just R algebra.
    J = []
    for target in range(n):
        v = solve(n,ee,[pi[i]-(i==target) for i in range(n)],target)
        J.append([v[a]-v[b] for a,b in es])
    assert S == sum(J[b][j]**2+J[a][j]**2 for j,(a,b) in enumerate(es))
    return S,J


def dense_graph(k,es,d):
    b=d+1
    ports=[0]*k; ext=[]
    for a,c in es:
        ext.append((a*b+ports[a],c*b+ports[c]))
        ports[a]+=1;ports[c]+=1
    assert max(ports)<=b and all(x%2==0 for x in ports)
    edges=[]
    for i,r in enumerate(ports):
        for a in range(b):
            for c in range(a+1,b):
                if a<r and a%2==0 and c==a+1:
                    continue
                edges.append((i*b+a,i*b+c))
    edges.extend(ext)
    adj=[[] for _ in range(k*b)]
    for a,c in edges:
        adj[a].append(c);adj[c].append(a)
    assert all(len(x)==d for x in adj)
    return edges,ext,ports,adj


def block_flow(k,es,d,graph,target,plus,reduced=True):
    edges,ext,ports,adj=graph
    b=d+1;n=k*b
    cls=[-1]*n; sizes=[]
    for i,r in enumerate(ports):
        bulk=[]
        for a in range(b):
            x=i*b+a
            if a<r or x==target or not reduced:
                cls[x]=len(sizes);sizes.append(1)
            else:bulk.append(x)
        if bulk:
            for x in bulk:cls[x]=len(sizes)
            sizes.append(len(bulk))
    sink=cls[target]
    ctar=F(d-2,d-1) if plus else F(1)
    conduct=defaultdict(F)
    for a,c in edges:
        x,y=sorted((cls[a],cls[c]))
        if x!=y:conduct[x,y]+=ctar if target in (a,c) else F(1)
    E=[(a,c,v) for (a,c),v in conduct.items()]
    v=solve(len(sizes),E,[F(s,n)-(i==sink) for i,s in enumerate(sizes)],sink)
    p=[ctar*v[cls[u]] for u in adj[target]]
    assert sum(p)==1-F(1,n) and all(0<=x<=1 for x in p)
    external=[(ctar if target in (a,c) else 1)*(v[cls[a]]-v[cls[c]]) for a,c in ext]
    assert all(abs(x)<=1 for x in external)
    return p,external


def dense_gap(k,es,d,J,compare_full=False):
    graph=dense_graph(k,es,d);edges,ext,ports,adj=graph
    n=k*(d+1);b=d+1;r=max(ports);m=len(es)
    A=F(2*(r+2),d-1);eps=2*A+F(1,d-2);T=2*A+F(1,d)
    mu=F(n-1,n*d);g=F(0);count=0
    maxerr=F(0)
    for i,nport in enumerate(ports):
        reps=[(i*b+a,1) for a in range(nport)]
        if nport<b:reps.append((i*b+nport,b-nport))
        for target,mult in reps:
            p,j0=block_flow(k,es,d,graph,target,False)
            q,j1=block_flow(k,es,d,graph,target,True)
            if compare_full:
                assert (p,j0)==block_flow(k,es,d,graph,target,False,False)
                assert (q,j1)==block_flow(k,es,d,graph,target,True,False)
            for j in (j0,j1):
                assert sum((a-c)**2 for a,c in zip(j,J[i]))<=m*eps*eps
                maxerr=max(maxerr,max(abs(a-c) for a,c in zip(j,J[i])))
            val=sum((a-mu)*(c-mu) for a,c in zip(p,q))
            assert val>=0
            if target%b>=nport and d>=2*r:
                assert val<=2*r*T*T
            g+=mult*val;count+=1
    return g,maxerr,count


def flower(l,t):
    es=[]
    for j in range(t):
        vs=[0]+list(range(1+j*(l-1),1+(j+1)*(l-1)))
        es+=list(zip(vs,vs[1:]+vs[:1]))
    return 1+t*(l-1),es


def main():
    cases=[('parallel2',2,[(0,1),(0,1)]),('cycle3',3,[(0,1),(1,2),(2,0)]),
           ('flower3x2',*flower(3,2)),('cycle5',*flower(5,1)),
           ('theta4',6,[(0,x) for x in range(2,6)]+[(x,1) for x in range(2,6)])]
    total=0
    for name,k,es in cases:
        S,J=quotient(k,es,[F(1,k)]*k)
        # A nonuniform source exercises the exact average-resistance term.
        quotient(k,es,[F(2*(i+1),k*(k+1)) for i in range(k)])
        print(f'{name}: quotient S/k={float(S/k):.9f} ({S/k})')
        for d in (4,8,24,80):
            g,err,count=dense_gap(k,es,d,J,compare_full=(name=='parallel2' and d==4))
            r=max(sum(a==i or b==i for a,b in es) for i in range(k));m=len(es)
            A=F(2*(r+2),d-1);eps=2*A+F(1,d-2);T=2*A+F(1,d)
            if d>=2*r:
                # m*eps is a rational relaxation of sqrt(m)*eps.
                bound=2*m*(2*(m*eps+F(1,d))+d*T*T)+2*k*r*(d+1)*T*T
                assert abs(g-S)<=bound
            print(f'  d={d:2d} d*Delta/n={float(g*d/(k*(d+1))):.9f} '
                  f'abs(Delta-S)={float(abs(g-S)):.9f} max external error={float(err):.9f}')
            total+=count
    for l,t in [(3,5),(5,5),(8,5)]:
        k,es=flower(l,t)
        root=[F(1)]+[F(0)]*(k-1)
        S,_=quotient(k,es,root)
        assert S==F(t*(l-1)*(2*l-1),3*l)
        S,_=quotient(k,es,[F(1,k)]*k)
        print(f'flower l={l},t={t}: uniform S/k={float(S/k):.9f}; root formula PASS')
    print(f'PASS: exact quotient identities/ceilings, {total} symmetry-reduced target checks, independent full solve of smallest graph.')

if __name__=='__main__':main()
