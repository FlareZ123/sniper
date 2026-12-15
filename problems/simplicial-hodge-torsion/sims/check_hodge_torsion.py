#!/usr/bin/env python3
"""Exact reproducible certificate for MO 516263 (Agent 56, 2026-12-15).

Builds an abstract presentation complex and both 8-sheeted covers. Tests
triangle flatness, connectivity, face counts, exact chain intertwiners (including
transposes), and independent mod-2 first homology via bitset elimination.
No external dependencies. Optional --write DIRECTORY exports maximal simplices.
"""
from collections import defaultdict, deque
from itertools import combinations
from pathlib import Path
import argparse
import json

# Affine maps z |-> u*z+b modulo 8; multiplication is composition.
I = (1, 0)
G = [(u,b) for u in (1,3,5,7) for b in range(8)]

def mul(g,h):
    return (g[0]*h[0]%8, (g[0]*h[1]+g[1])%8)

def inv(g):
    return (g[0], -g[0]*g[1]%8)

def act(g,z,side):
    u,b=g
    return (u*z+b-(4 if side and u in (3,5) else 0))%8

VOLT = {'t':(1,1), 'r':(3,0), 's':(5,0), 'x':I}
GENS = 'trsx'

def inverse(w):
    return w[::-1].swapcase()

def comm(a,b):
    return a+b+inverse(a)+inverse(b)

RELATORS = ['t'*8,'rr','ss','xx',comm('r','s'),comm('r','x'),comm('s','x'),
            'rtR'+'T'*3,'stS'+'t'*3]
RELATORS += [comm('x','t'*j+'x'+'T'*j) for j in (1,2,4)]
RELATORS += ['xt'*8]

# Intertwiner and an explicit scaled inverse, circulant in the sheet labels.
W = (2,1,0,0,2,0,0,1)
Z = (7,10,1,-14,7,-14,1,10)

def check_small():
    assert len(RELATORS)==13 and sum(map(len,RELATORS))==94
    for g in G:
        for h in G:
            for i in range(8):
                for side in (0,1):
                    assert act(mul(g,h),i,side)==act(g,act(h,i,side),side)
        for i in range(8):
            for j in range(8):
                # M P_0(g) = P_1(g) M, on each entry.
                assert W[(i-act(g,j,0))%8]==W[(act(inv(g),i,1)-j)%8]
    for i in range(8):
        for j in range(8):
            assert sum(W[(i-k)%8]*Z[(k-j)%8] for k in range(8))==48*(i==j)
    H=[(u,0) for u in (1,3,5,7)]
    K=[(u,4 if u in (3,5) else 0) for u in (1,3,5,7)]
    for U in (H,K):
        assert len(U)==4 and all(mul(g,h) in U for g in U for h in U)
        assert all(mul(g,g)==I for g in U)
    def orbits(U):
        return sorted({tuple(sorted({act(g,i,0) for g in U})) for i in range(8)})
    assert orbits(H)==[(0,),(1,3,5,7),(2,6),(4,)]
    assert orbits(K)==[(0,4),(1,7),(2,6),(3,5)]
    # Each relator must have trivial projected voltage. Read path from left to right;
    # it applies each next edge permutation to the current sheet, so use inverse
    # generator labels below to realize left coset action of inverse word product.
    for w in RELATORS:
        a=I
        for c in w:
            h=VOLT[c.lower()]
            a=mul(a,h if c.islower() else inv(h))
        assert a==I, w
    print('PASS 32 affine actions, 32 x 64 intertwiner entries, scaled inverse, 13 relators')


def base_complex():
    """All vertices are ints. lab[a,b] acts on sheet when traversing a->b."""
    n=1
    lab={}
    triangles=set()
    loops={}
    def vertex():
        nonlocal n
        ans=n; n+=1; return ans
    def edge(a,b,g):
        assert a!=b
        if (a,b) in lab:
            assert lab[a,b]==g
        else:
            lab[a,b]=g; lab[b,a]=inv(g)
    def tri(a,b,c):
        assert len({a,b,c})==3
        f=tuple(sorted((a,b,c)))
        assert f not in triangles
        triangles.add(f)
    # For loop paths the voltage product as a left action equals inverse of
    # the usual left-to-right word, hence endpoints are consistent for relations.
    for c in GENS:
        a,b=vertex(),vertex()
        loops[c]=(0,a,b,0)
        edge(0,a,I); edge(a,b,I); edge(b,0,inv(VOLT[c]))
    for w in RELATORS:
        f=[0]
        for c in w:
            path=loops[c.lower()]
            if c.isupper(): path=path[::-1]
            f.extend(path[1:])
        assert f[0]==f[-1]==0
        f=f[:-1]
        m=len(f)
        top=[vertex() for _ in f]; apex=vertex()
        a=I
        for j in range(m):
            k=(j+1)%m
            p,q=f[j],f[k]; v,wtop=top[j],top[k]
            g=lab[p,q]
            edge(p,v,I); edge(q,wtop,I)
            edge(v,q,g); edge(v,wtop,g)
            tri(v,p,q); tri(v,wtop,q)
            # Path from apex to top[j] has cumulative path voltage a.
            edge(apex,v,a)
            a=mul(g,a)
            tri(apex,v,wtop)
        assert a==I
    edges=sorted((a,b) for a,b in lab if a<b)
    triangles=sorted(triangles)
    assert (n,len(edges),len(triangles))==(304,1140,846)
    for a,b,c in triangles:
        assert mul(lab[b,c],lab[a,b])==lab[a,c]
    return n,edges,triangles,lab


def cover(base,side):
    n,edges,triangles,lab=base
    # Vertex label 8*v+sheet, so base vertex order induces all orientations.
    V=8*n
    lift_edges=[]; lift_tri=[]
    for a,b in edges:
        for i in range(8):
            lift_edges.append((8*a+i,8*b+act(lab[a,b],i,side)))
    for a,b,c in triangles:
        for i in range(8):
            j=act(lab[a,b],i,side); k=act(lab[a,c],i,side)
            assert k==act(lab[b,c],j,side)
            lift_tri.append((8*a+i,8*b+j,8*c+k))
    assert len(lift_edges)==len(set(lift_edges)) and len(lift_tri)==len(set(lift_tri))
    assert (V,len(lift_edges),len(lift_tri))==(2432,9120,6768)
    ei={e:i for i,e in enumerate(lift_edges)}
    adjacency=[[] for _ in range(V)]
    for a,b in lift_edges:
        adjacency[a].append(b); adjacency[b].append(a)
    seen={0}; todo=deque([0])
    while todo:
        for b in adjacency[todo.popleft()]:
            if b not in seen: seen.add(b); todo.append(b)
    assert len(seen)==V
    # Rank of D_2 over F2; sign is irrelevant mod 2. Boundary columns are
    # literal triples of lifted edges. Highest-bit Gaussian elimination.
    piv={}
    for a,b,c in lift_tri:
        bits=(1<<ei[a,b])^(1<<ei[a,c])^(1<<ei[b,c])
        while bits:
            p=bits.bit_length()-1
            if p in piv: bits^=piv[p]
            else: piv[p]=bits; break
    rank=len(piv)
    b1=len(lift_edges)-V+1-rank
    assert b1==(5 if side==0 else 6)
    print(f'PASS cover {side}: V,E,F={(V,len(lift_edges),len(lift_tri))}; rank_F2 D2={rank}; b1_F2={b1}')
    return V,lift_edges,lift_tri


def check_boundary_intertwining(base,C0,C1):
    # Each lifted simplex is indexed by the sheet at its least base vertex.
    # Deletion of vertex j gives a signed permutation block, identity if j>0;
    # if j=0 the sheet is transported by the first edge voltage.
    # Verify literally on the generated boundary lists and on all entries of
    # each nontrivial block, including transpose blocks using inverse voltages.
    n,edges,triangles,lab=base
    def reps(C,dim):
        if dim==0: return [(v,) for v in range(C[0])]
        return C[dim]
    count=0
    for dim,base_simp in ((1,edges),(2,triangles)):
        base_face=[(i,) for i in range(n)] if dim==1 else edges
        face_ids={f:i for i,f in enumerate(base_face)}
        for sidx,s in enumerate(base_simp):
            for j in range(dim+1):
                f=s[:j]+s[j+1:]
                fi=face_ids[f]
                g=lab[s[0],s[1]] if j==0 else I
                for side,C in enumerate((C0,C1)):
                    S=reps(C,dim); F=reps(C,dim-1)
                    for i in range(8):
                        assert S[8*sidx+i][:j]+S[8*sidx+i][j+1:]==F[8*fi+act(g,i,side)]
                for h in (g,inv(g)):
                    for a in range(8):
                        for b in range(8):
                            assert W[(a-act(h,b,0))%8]==W[(act(inv(h),a,1)-b)%8]
                count+=1
    print(f'PASS {count} literal boundary incidence blocks and transposes; exact Hodge similarities in all degrees')


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--write',type=Path); args=ap.parse_args()
    check_small(); B=base_complex(); C0=cover(B,0); C1=cover(B,1)
    check_boundary_intertwining(B,C0,C1)
    if args.write:
        args.write.mkdir(parents=True,exist_ok=True)
        for name,C in [('H',C0),('K',C1)]:
            # Export all edges/triangles; including lower-dimensional maximal faces.
            (args.write/f'{name}.json').write_text(json.dumps({'vertices':C[0],'edges':C[1],'triangles':C[2]},separators=(',',':'))+'\n')
    print('PASS independent literal complex and homology certificate')

if __name__=='__main__': main()
