"""Bounded-degree bipartite incidence graphs with prescribed A4 torsion.
Construction is standard-library only. Optional exact Smith diagnostics
use sympy only on the small residual after integral unit elimination.
"""
from itertools import combinations
from collections import defaultdict, deque

def cyclic_complex(N):
    if N < 2: raise ValueError('N must be >=2')
    bits=list(map(int,bin(N)[3:])); k=len(bits)
    n=5*(k+1); triangles=[]; walks=[]
    def v(i):return 5*i
    def loop(i,j,sign=1):
        a=v(i);b=a+1+2*j;c=b+1
        return [a,b,c,a] if sign==1 else [a,c,b,a]
    def concat(*paths):
        w=list(paths[0])
        for p in paths[1:]:
            assert w[-1]==p[0];w.extend(p[1:])
        return w
    walks.append(concat(loop(0,1),loop(0,0,-1)))
    for i,bit in enumerate(bits,1):
        to=[v(i),v(i-1)]; back=to[::-1]
        walks.append(concat(loop(i,0),to,loop(i-1,0,-1),back))
        y=[loop(i,1)]
        if bit:y.append(loop(i,0,-1))
        y += [to,loop(i-1,1,-1),loop(i-1,1,-1),back]
        walks.append(concat(*y))
    walks.append(loop(k,1))
    for w in walks:
        assert w[0]==w[-1] and all(x!=y for x,y in zip(w,w[1:]))
        ell=len(w)-1;s=list(range(n,n+ell));c=n+ell;n=c+1
        for i in range(ell):
            sn=s[(i+1)%ell]
            triangles += [tuple(sorted(t)) for t in ((s[i],w[i],w[i+1]),
                         (s[i],sn,w[i+1]),(c,s[i],sn))]
    assert len(set(triangles))==len(triangles)
    assert n<=29*k+16 and len(triangles)<=66*k+27
    return n,triangles

def product_circle(n,triangles):
    facets=[]
    for a,b,c in triangles:
        for i,j in [(0,1),(0,2),(1,2)]:
            facets += [tuple(sorted(t)) for t in (
                (3*a+i,3*a+j,3*b+j,3*c+j),
                (3*a+i,3*b+i,3*b+j,3*c+j),
                (3*a+i,3*b+i,3*c+i,3*c+j))]
    assert len(set(facets))==len(facets)
    return 3*n,facets

def incidence_graph(N):
    n,L=cyclic_complex(N);v,F=product_circle(n,L)
    E=[(i,v+j) for j,t in enumerate(F) for i in t]
    deg=[0]*(v+len(F))
    for i,j in E:deg[i]+=1;deg[j]+=1
    k=N.bit_length()-1
    assert v+len(F)<=681*k+291 and len(E)<=2376*k+972
    assert max(deg)<=180 and min(deg)>0
    return v+len(F),E,max(deg)

def h1_matrix(n,triangles):
    edges=sorted({e for t in triangles for e in combinations(t,2)})
    adj=[[] for _ in range(n)]
    for a,b in edges:adj[a].append(b);adj[b].append(a)
    tree=set();seen={0};q=deque([0])
    while q:
        a=q.popleft()
        for b in adj[a]:
            if b not in seen:
                seen.add(b);q.append(b);tree.add(tuple(sorted((a,b))))
    assert len(seen)==n and len(tree)==n-1
    rows={e:i for i,e in enumerate(e for e in edges if e not in tree)}
    cols=[]
    for a,b,c in triangles:
        col={}
        for e,z in [((b,c),1),((a,c),-1),((a,b),1)]:
            if e in rows:col[rows[e]]=z
        cols.append(col)
    return len(rows),cols

def unit_reduce(n,cols):
    inv=defaultdict(set)
    for j,c in enumerate(cols):
        for i in c:inv[i].add(j)
    piv=0
    while True:
        best=None
        for j,c in enumerate(cols):
            if not c:continue
            for i,z in c.items():
                if abs(z)==1:
                    score=(len(c)-1)*(len(inv[i])-1)
                    if best is None or score<best[0]:best=(score,j,i,z)
                    if score==0:break
            if best is not None and best[0]==0:break
        if best is None:break
        _,j,i,z=best;c=cols[j]
        for k in list(inv[i]-{j}):
            other=cols[k];mult=other[i]*z
            for t,x in c.items():
                nv=other.get(t,0)-mult*x
                if nv:other[t]=nv;inv[t].add(k)
                else:other.pop(t,None);inv[t].discard(k)
        for t in c:inv[t].discard(j)
        cols[j]={};piv+=1
    active=sorted({i for c in cols for i in c});cs=[c for c in cols if c]
    return n-piv,[[c.get(i,0) for c in cs] for i in active]

def exact_check(N):
    n,L=cyclic_complex(N);r,cols=h1_matrix(n,L)
    d,A=unit_reduce(r,cols)
    if A:
        from sympy import Matrix, ZZ
        from sympy.matrices.normalforms import smith_normal_form
        S=smith_normal_form(Matrix(A),domain=ZZ)
        vals=[abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]]
    else:vals=[]
    assert d==len(vals) and [x for x in vals if x>1]==[N],(N,d,A,vals)
    v,E,delta=incidence_graph(N)
    return n,len(L),v,len(E),delta,len(A),len(A[0]) if A else 0

if __name__=='__main__':
    for N in list(range(2,65))+[127,128,255,256,257,1000,65535,65536,2**32-1,2**32+1,2**64-59]:
        print(N,exact_check(N),flush=True)
    print('all PASS',74,flush=True)
