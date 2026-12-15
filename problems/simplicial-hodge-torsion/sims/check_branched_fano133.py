#!/usr/bin/env python3
"""Literal exact 44-vertex rationally acyclic Hodge-isospectral pair."""
from itertools import combinations
from collections import defaultdict

N=7
COLS=((1,2,4),(7,1,5),(2,7,3),(1,3,5),(3,7,6))
SIGN=(1,1,1,-1,-1)
ORDER=(0,1,4,3,2)

def act(c,x):
    z=0
    for k in range(3):
        if x>>k&1: z^=c[k]
    return z

def dot(x,y): return (x&y).bit_count()%2

def actions():
    points=[]; lines=[]
    for c in COLS:
        p=tuple(act(c,x)-1 for x in range(1,8))
        assert sorted(p)==list(range(N))
        l=tuple(next(y-1 for y in range(1,8) if all(dot(y,act(c,z))==dot(x,z) for z in range(1,8))) for x in range(1,8))
        assert sorted(l)==list(range(N))
        points.append(p); lines.append(l)
    return points,lines

C=[[int(dot(x+1,y+1)==0) for y in range(N)] for x in range(N)]

def mul(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]

def trans(A): return [list(row) for row in zip(*A)]

def det(A):
    A=[row[:] for row in A]; n=len(A); assert all(len(r)==n for r in A)
    s=1; prev=1
    for k in range(n-1):
        z=next((i for i in range(k,n) if A[i][k]),None)
        if z is None: return 0
        if z!=k: A[k],A[z]=A[z],A[k]; s=-s
        p=A[k][k]
        for i in range(k+1,n):
            v=A[i][k]
            for j in range(k+1,n):
                x=p*A[i][j]-v*A[k][j]
                q,r=divmod(x,prev); assert r==0
                A[i][j]=q
            A[i][k]=0
        prev=p
    return s*A[-1][-1]

def rank2(A):
    piv={}
    for row in A:
        v=sum((a&1)<<j for j,a in enumerate(row))
        while v:
            j=v.bit_length()-1
            if j not in piv: piv[j]=v; break
            v^=piv[j]
    return len(piv)

def relmat(perms):
    return [[sum(s*int(p[j]==i) for s,p in zip(SIGN,perms)) for j in range(N)] for i in range(N)]

# Vertex types 0,1 fixed; type 2 generator sheet; types 3..7 top sheet.
# Each cell type has a complete sheet orbit or one fixed singleton.
def build(perms):
    cells=[{}, {}, {}]
    inv=[{}, {}, {}]
    def add(verts,kind,sheet):
        simplex=tuple(sorted(verts)); d=len(simplex)-1
        assert len({v[0] for v in simplex})==len(simplex)
        ident=(kind,sheet)
        assert simplex not in cells[d] or cells[d][simplex]==ident
        assert ident not in inv[d] or inv[d][ident]==simplex
        cells[d][simplex]=ident; inv[d][ident]=simplex
    u=(0,-1); v=(1,-1)
    add((u,),('u',),-1); add((v,),('v',),-1)
    add((u,v),('uv',),-1)
    for x in range(N):
        z=(2,x); add((z,),('x',),x)
        add((u,z),('ux',),x); add((v,z),('vx',),x)
    for s in range(N):
        w=[(3+i,s) for i in range(5)]
        for i,z in enumerate(w): add((z,),('w',i),s)
        for i,j in [(0,1),(1,2),(2,3),(3,4),(0,4),(0,2),(0,3)]:
            add((w[i],w[j]),('top',i,j),s)
        for i,g in enumerate(ORDER):
            h=ORDER[(i+1)%5]
            a=(2,perms[g][s]); b=(2,perms[h][s]); assert a!=b
            mid={(1,1):(v,u),(1,-1):(v,),(-1,1):(u,),(-1,-1):(u,v)}[SIGN[g],SIGN[h]]
            path=(a,)+mid+(b,)
            assert len(set(path))==len(path)
            for k,z in enumerate(path): add((w[i],z),('radial',i,k),s)
            for k,(z,z1) in enumerate(zip(path,path[1:])):
                add((w[i],z,z1),('fan',i,k),s)
            add((w[i],w[(i+1)%5],b),('transition',i),s)
        for j in range(1,4): add((w[0],w[j],w[j+1]),('fill',j),s)
    for d in (1,2):
        for simplex in cells[d]:
            for i in range(d+1): assert simplex[:i]+simplex[i+1:] in cells[d-1]
    assert tuple(map(len,cells))==(44,190,147)
    return cells

def blocks(cells,d):
    sizes=[]
    for dim in (d-1,d):
        kinds=defaultdict(set)
        for k,s in cells[dim].values(): kinds[k].add(s)
        assert all(v=={-1} or v==set(range(N)) for v in kinds.values())
        sizes.append({k:len(v) for k,v in kinds.items()})
    rows,cols=sizes
    M={}
    for simplex,(col,s) in cells[d].items():
        for k in range(d+1):
            face=simplex[:k]+simplex[k+1:]
            row,t=cells[d-1][face]
            key=row,col
            if key not in M: M[key]=[[0]*cols[col] for _ in range(rows[row])]
            M[key][max(0,t)][max(0,s)]+=(-1)**k
    return rows,cols,M

def check_blocks(A,B):
    n=0
    for d in (1,2):
        r,c,P=blocks(A,d); r2,c2,L=blocks(B,d)
        assert r==r2 and c==c2 and set(P)==set(L)
        for (i,j),D in P.items():
            E=L[i,j]; T=C if r[i]==N else [[3]]; S=C if c[j]==N else [[3]]
            assert mul(T,D)==mul(E,S)
            assert mul(S,trans(D))==mul(trans(E),T)
            n+=1
    return n

def full_cycle_matrix(cells):
    vertices=sorted(cells[0]); verts=[v[0] for v in vertices]
    parent={v:v for v in verts}
    def root(v):
        while parent[v]!=v: v=parent[v]
        return v
    tree=set(); non=[]
    for edge in sorted(cells[1]):
        a,b=map(root,edge)
        if a==b: non.append(edge)
        else: parent[a]=b; tree.add(edge)
    assert len(tree)==len(verts)-1 and len(non)==len(cells[2])
    idx={e:i for i,e in enumerate(non)}
    M=[[0]*len(cells[2]) for _ in non]
    for j,t in enumerate(sorted(cells[2])):
        for k in range(3):
            e=t[:k]+t[k+1:]
            if e in idx: M[idx[e]][j]+=(-1)**k
    return M

def main():
    p,l=actions()
    assert mul(C,C)==[[int(i==j)*2+1 for j in range(N)] for i in range(N)]
    assert det(C)!=0 and all(sum(r)==3 for r in C)
    for i in range(5):
        P=[[int(p[i][j]==k) for j in range(N)] for k in range(N)]
        L=[[int(l[i][j]==k) for j in range(N)] for k in range(N)]
        assert mul(C,P)==mul(L,C)
    for perms,want in [(p,6),(l,5)]:
        R=relmat(perms)
        assert abs(det(R))==4 and rank2(R)==want
    A=build(p); B=build(l)
    n=check_blocks(A,B)
    print('Exact boundary and transpose intertwiners:',n,'nonzero typed blocks')
    for cells,want in [(A,146),(B,145)]:
        M=full_cycle_matrix(cells)
        d=det(M); r=rank2(M)
        assert abs(d)==4 and r==want
        print('f-vector',tuple(map(len,cells)),'cycle matrix',len(M),'det',d,'rank mod 2',r)
    print('PASS: connected rationally acyclic; H1 C4 vs C2^2; all unweighted Hodge spectra equal')
if __name__=='__main__': main()
