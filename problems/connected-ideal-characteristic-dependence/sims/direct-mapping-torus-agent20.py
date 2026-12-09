#!/usr/bin/env python3
"""Exact independent DRS diagnostics; 30-vertex direct mapping-torus complex."""
from itertools import combinations


def simplex_edges(triangles):
    return {tuple(sorted(e)) for t in triangles for e in combinations(t,2)}


def construct(m=5):
    assert m >= 5
    sizes = [m, 2*m, m, m, m]
    layers=[]; k=0
    for n in sizes:
        layers.append(list(range(k,k+n))); k+=n
    B,T,U,V,W=layers
    triangles=[]
    def tri(*t):
        assert len(set(t))==3
        triangles.append(tuple(sorted(t)))
    # Mapping cylinder of the 2-fold covering T -> B.
    for i in range(2*m):
        j=i%m; ip=(i+1)%(2*m)
        tri(T[i],T[ip],B[j]);tri(T[ip],B[j],B[(j+1)%m])
    # Homeomorphic annulus T -> U; two upper edges per lower edge.
    for j in range(m):
        i=2*j; ip=(i+1)%(2*m); ipp=(i+2)%(2*m)
        tri(T[i],T[ip],U[j]);tri(T[ip],T[ipp],U[j]);tri(T[ipp],U[j],U[(j+1)%m])
    # Three ordinary annuli U -> V -> W -> B.
    for P,Q in [(U,V),(V,W),(W,B)]:
        for j in range(m):
            jp=(j+1)%m
            tri(P[j],P[jp],Q[j]);tri(P[jp],Q[j],Q[jp])
    assert len(triangles)==len(set(triangles))==13*m
    return k, set(triangles), layers


def unit_rank(n,edges,triangles):
    # Sparse integer row elimination using only unit pivots; every pivot
    # therefore works over every field.  No finite-characteristic inference.
    row_index={e:i for i,e in enumerate(sorted(edges))}
    rows=[{} for _ in edges]
    for j,t in enumerate(sorted(triangles)):
        a,b,c=t
        for e,v in [((b,c),1),((a,c),-1),((a,b),1)]:
            rows[row_index[e]][j]=v
    active=set(range(len(rows))); cols=set(range(len(triangles))); rank=0
    while cols:
        pivot=next(((i,j,v) for i in sorted(active) for j,v in sorted(rows[i].items()) if j in cols and abs(v)==1),None)
        if pivot is None: break
        i,j,v=pivot; active.remove(i); cols.remove(j); rank+=1
        p={k:w*v for k,w in rows[i].items() if k in cols}
        for r in active:
            a=rows[r].pop(j,0)
            if a:
                for k,w in p.items():
                    new=rows[r].get(k,0)-a*w
                    if new: rows[r][k]=new
                    else: rows[r].pop(k,None)
    return rank


def verify_graph(n,faces):
    E=simplex_edges(faces)
    A=[set() for _ in range(n)]
    for a,b in E:A[a].add(b);A[b].add(a)
    assert {(a,b,c) for a,b in E for c in A[a]&A[b] if b<c}==faces
    assert all(not A[a]&A[b]&A[c] for a,b,c in faces)
    for a,b in combinations(range(n),2):
        if b not in A[a]:
            assert all(y in A[x] for x,y in combinations(A[a]&A[b],2))
    seen={0};stack=[0]
    while stack:
        for v in A[stack.pop()]-seen:seen.add(v);stack.append(v)
    assert len(seen)==n
    return E


def check(m):
    n,triangles,_=construct(m)
    edges=verify_graph(n,triangles)
    rank=unit_rank(n,edges,triangles)
    assert rank==len(triangles)
    assert (n,len(edges),len(triangles))==(6*m,19*m,13*m)
    print(f'm={m} vertices={n} edges={len(edges)} triangles={len(triangles)} rank_d2={rank} PASS')


def presentation(q):
    """Triangulate binary presentation of Z/q."""
    assert q >= 2
    L=q.bit_length()-1
    g=L+1
    # Signed letters are +/- (i+1).
    relators=[[-(i+1),i,i] for i in range(1,L+1)]
    relators.append([i+1 for i in range(g) if q>>i&1])
    n=1+2*g
    faces=set()
    edges={tuple(sorted(e)) for i in range(g) for e in [(0,2*i+1),(2*i+1,2*i+2),(2*i+2,0)]}
    for word in relators:
        walk=[]
        for a in word:
            x,y=2*abs(a)-1,2*abs(a)
            if a<0: x,y=y,x
            walk.extend([0,x,y])
        m=len(walk)
        top=list(range(n,n+m)); apex=n+m;n+=m+1
        for i in range(m):
            j=(i+1)%m
            for t in [(top[i],top[j],walk[i]),(top[j],walk[i],walk[j]),(top[i],top[j],apex)]:
                assert len(set(t))==3
                faces.add(tuple(sorted(t)))
    edges|=simplex_edges(faces)
    ell=sum(map(len,relators))
    assert (n,len(edges),len(faces))==(1+2*g+3*ell+g,3*g+12*ell,9*ell)
    return n,edges,faces


def flag_no_square_subdivision(n,edges,faces):
    mid={e:n+i for i,e in enumerate(sorted(edges))}
    n+=len(edges)
    out=set()
    for a,b,c in sorted(faces):
        boundary=[mid[(a,c)],a,mid[(a,b)],b,mid[(b,c)],c]
        inner=[n,n+1,n+2];n+=3
        out.add(tuple(inner))
        for i in range(3):
            x,y,z=boundary[2*i],boundary[2*i+1],boundary[(2*i+2)%6]
            for t in [(x,y,inner[i]),(y,z,inner[i]),(z,inner[i],inner[(i+1)%3])]:
                out.add(tuple(sorted(t)))
    return n,out


def mod_rank(edges,faces,p):
    # Sparse row-echelon reduction of boundary columns over F_p.
    E={e:i for i,e in enumerate(sorted(edges))}; basis={}
    for a,b,c in sorted(faces):
        col={E[(b,c)]:1,E[(a,c)]:p-1,E[(a,b)]:1}
        while col:
            i=min(col);v=col[i]
            if i not in basis:
                inv=pow(v,-1,p)
                basis[i]={j:w*inv%p for j,w in col.items()};break
            for j,w in basis[i].items():
                z=(col.get(j,0)-v*w)%p
                if z:col[j]=z
                else:col.pop(j,None)
    return len(basis)


def check_q(q):
    n,E,F=presentation(q)
    N,X=flag_no_square_subdivision(n,E,F)
    assert N==n+len(E)+3*len(F)
    EX=verify_graph(N,X)
    nulls=[]
    for p in (2,3,5,7,11):
        d=len(X)-mod_rank(EX,X,p);assert d==int(q%p==0)
        nulls.append(d)
    print(f'q={q} vertices={N} edges={len(EX)} triangles={len(X)} nullities={nulls} PASS')


if __name__=='__main__':
    for m in range(5,16): check(m)
    for q in (2,3,5,6,12,30,105):check_q(q)
