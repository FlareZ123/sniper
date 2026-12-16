#!/usr/bin/env python3
"""Independent exact certificate for the rank/girth construction (Python 3 + sympy)."""
from itertools import combinations
from collections import Counter
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

FACETS = [(1,2,3),(1,2,4),(1,3,5),(1,4,6),(1,5,6),
          (2,3,6),(2,4,5),(2,5,6),(3,4,5),(3,4,6)]

def req(test, msg):
    if not test:
        raise ValueError(msg)

def pair(a,b):
    return tuple(sorted((a,b)))

def edge_set(faces):
    return set(e for f in faces for e in combinations(sorted(f),2))

def betti_smith(vertices, triangles, edges=None):
    # Non-tree oriented edge coordinates are an integral cycle basis:
    # recover tree coordinates by leaf elimination.
    vertices = sorted(vertices)
    triangles = sorted({tuple(sorted(t)) for t in triangles})
    edges = sorted(edge_set(triangles) if edges is None else set(edges))
    nbr = {v:set() for v in vertices}
    for a,b in edges:
        nbr[a].add(b); nbr[b].add(a)
    seen={vertices[0]}; todo=[vertices[0]]; tree=set()
    while todo:
        a=todo.pop(0)
        for b in sorted(nbr[a]-seen):
            seen.add(b); todo.append(b); tree.add(pair(a,b))
    req(len(seen)==len(vertices),'graph not connected')
    free_edges=[e for e in edges if e not in tree]
    ei={e:i for i,e in enumerate(free_edges)}; edge_lookup=set(edges)
    A=Matrix.zeros(len(free_edges),len(triangles))
    for j,(a,b,c) in enumerate(triangles):
        for e,sgn in [((b,c),1),((a,c),-1),((a,b),1)]:
            req(e in edge_lookup,'triangle edge missing')
            if e in ei:
                A[ei[e],j]=sgn
    D=smith_normal_form(A,domain=ZZ)
    diag=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
    return {'vertices':len(vertices),'edges':len(edges),'triangles':len(triangles),
            'cycle_rank':len(free_edges),'boundary_rank':len(diag),
            'H1_free':len(free_edges)-len(diag), 'H1_torsion':[x for x in diag if x>1]}

def main():
    E=sorted(edge_set(FACETS))
    req(len(E)==15,'original edge count')
    req(set(Counter(e for t in FACETS for e in combinations(t,2)).values())=={2},'not two triangles per edge')
    original=betti_smith(range(1,7),FACETS)
    req(original['H1_free']==0 and original['H1_torsion']==[2],'original H1 mismatch')
    req(original['boundary_rank']==len(FACETS),'original H2 nonzero')
    print('original',original)
    labels=[(0,v) for v in range(1,7)] + [(1,*e) for e in E] + [(2,*t) for t in FACETS]
    ids={x:i for i,x in enumerate(labels)}; V=set(range(len(labels)))
    low=set(); squares=set()
    for e in E:
        for v in e:
            low.add(pair(ids[(0,v)],ids[(1,*e)]))
    for t in FACETS:
        c=ids[(2,*t)]
        for e in combinations(t,2):
            low.add(pair(c,ids[(1,*e)]))
        for v in t:
            mids=[ids[(1,*e)] for e in combinations(t,2) if v in e]
            req(len(mids)==2,'bad corner')
            squares.add(frozenset([ids[(0,v)],*mids,c]))
    nbr={v:set() for v in V}
    for a,b in low:
        nbr[a].add(b); nbr[b].add(a)
    high=set(combinations(sorted(V),2))-low
    hs=set(); counts=Counter()
    for a,b in low:
        req(not (nbr[a]&nbr[b]),'triangle in low graph')
    for a,b in high:
        common=nbr[a]&nbr[b]
        req(len(common)<=2,'three common neighbors')
        H=frozenset({a,b}|common); hs.add(H); counts[len(common)]+=1
        if len(common)==2:
            req(H in squares,'non-cell four-cycle')
    for H in squares:
        req(H in hs,'missing square')
    for a,b in high:
        req(sum({a,b}<=H for H in hs)==1,'ambiguous high pair')
    for b in V:
        for a,c in combinations(sorted(nbr[b]),2):
            req(any({a,b,c}<=H for H in hs),'path not covered')
    for H,J in combinations(hs,2):
        I=H&J
        req(len(I)<=2 and (len(I)<2 or tuple(sorted(I)) in low),'bad H intersection')
    print('quadrangulation vertices',len(V),'low edges',len(low),'squares',len(squares),
          'high pairs by common neighbor count',dict(sorted(counts.items())),
          'hyperplane blocks',Counter(map(len,hs)))
    xt={t for H in hs for t in combinations(sorted(H),3)}
    x=betti_smith(V,xt,low|high)
    req(x['H1_torsion']==[2] and x['H1_free']==counts[0],'X H1 mismatch')
    chi=len(V)-len(low|high)+len(xt)-len(squares)
    req(chi==1-x['H1_free'],'Euler mismatch (H2/H3 vanish by collapse)')
    print('nonspanning complex',x,'tetrahedra',len(squares),'Euler',chi)
    for a in range(2,8):
        print('a',a,'rank',a+3,'girth',a+1,'ground_size',len(V)*(a+1),
              'DH(-4,2j)',2*(a+7),'HH(-3,2j)',2*(a+6))
    # Folded five-cube: coset representative with high bit zero.
    V=set(range(16)); low={pair(v,v^d) for v in V for d in (1,2,4,8,15)}
    nbr={v:set() for v in V}
    for u,v in low:
        nbr[u].add(v); nbr[v].add(u)
    hs=set(); high=set(combinations(sorted(V),2))-low
    for u,v in low:
        req(not (nbr[u]&nbr[v]),'folded cube triangle')
    for u,v in high:
        common=nbr[u]&nbr[v]
        req(len(common)==2,'folded cube common neighbors')
        hs.add(frozenset({u,v}|common))
    req(len(low)==len(hs)==40,'folded cube cell count')
    for u,v in high:
        req(sum({u,v}<=H for H in hs)==1,'folded cube ambiguous high pair')
    xt={t for H in hs for t in combinations(sorted(H),3)}
    x=betti_smith(V,xt,low|high)
    req(x['H1_free']==0 and x['H1_torsion']==[2],'folded cube H1')
    chi=len(V)-len(low|high)+len(xt)-len(hs)
    req(chi==16,'folded cube Euler characteristic')
    print('folded five-cube',x,'tetrahedra',len(hs),'Euler',chi,'H2 rank',chi-1)
    print('PASS structural certificate and exact integral H1')

if __name__=='__main__':
    main()
