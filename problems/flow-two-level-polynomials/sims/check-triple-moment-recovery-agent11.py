#!/usr/bin/env python3
"""Independent exact census and triple-moment recovery certificate.
Requires Python 3, NetworkX and SymPy. No author's checker is imported.
"""
import itertools as I
import collections as C
import functools as F
import math
import networkx as nx
import sympy as S

@F.lru_cache(None)
def pairs(n): return tuple(I.combinations(range(n),2))
@F.lru_cache(None)
def ep(n): return {e:i for i,e in enumerate(pairs(n))}
@F.lru_cache(None)
def perm(n):
    return [(tuple(1<<ep(n)[tuple(sorted((p[i],p[j])))] for i,j in pairs(n)),
             tuple(1<<x for x in p)) for p in I.permutations(range(n))]
@F.lru_cache(None)
def canonical(n,m,r=0):
    iset=[i for i in range(len(pairs(n))) if m>>i&1]
    rset=[i for i in range(n) if r>>i&1]
    return min((sum(a[i] for i in iset),sum(b[i] for i in rset)) for a,b in perm(n))
def mask(G): return sum(1<<ep(len(G))[tuple(sorted(e))] for e in G.edges())
def E(m,n=6): return {e for i,e in enumerate(pairs(n)) if m>>i&1}
def sub(A,R,es):
    A=tuple(sorted(A)); d={x:i for i,x in enumerate(A)}
    m=sum(1<<ep(len(A))[tuple(sorted((d[i],d[j])))] for i,j in es if i in d and j in d)
    r=sum(1<<d[i] for i in R)
    return (len(A),*canonical(len(A),m,r))
def flow(m):
    es=tuple(E(m)); n=len(es); g=nx.Graph(); g.add_nodes_from(range(6)); g.add_edges_from(es)
    if list(nx.bridges(g)): return [0]*26
    out=[0]*26
    for s in range(1<<n):
        p=list(range(6))
        def root(i):
            while p[i]!=i: i=p[i]
            return i
        for i,(u,v) in enumerate(es):
            if s>>i&1: p[root(u)]=root(v)
        k=s.bit_count(); d=k-6+len({root(i) for i in range(6)})
        for j in range(d+1): out[n+j]+=(-1)**(n-k+d-j)*math.comb(d,j)
    return out

def representatives():
    # Atlas representatives, with a separate orbit-coverage proof: every labeled
    # min-degree-two mask belongs to one of these disjoint orbits.
    types=sorted([canonical(6,mask(g))[0] for g in nx.graph_atlas_g()
                  if len(g)==6 and min(dict(g.degree()).values())>=2],key=lambda m:(m.bit_count(),m))
    assert len(types)==len(set(types))==62
    inc=[sum(1<<i for i,e in enumerate(pairs(6)) if v in e) for v in range(6)]
    valid={m for m in range(1<<15) if min((m&a).bit_count() for a in inc)>=2}
    seen=set()
    for m in types:
        orb={sum(a[i] for i in range(15) if m>>i&1) for a,b in perm(6)}
        assert orb<=valid and not seen&orb
        seen.update(orb)
    assert seen==valid and len(seen)==12068
    return types

def rows(types):
    base=C.defaultdict(lambda:[0]*len(types)); cond=C.defaultdict(lambda:[0]*len(types))
    for col,m in enumerate(types):
        es=E(m)
        for p,q in [(3,3),(3,4),(3,5),(4,4),(4,5)]:
            s=p+q-6
            for a in I.combinations(range(6),p):
                A=set(a); X=set(range(6))-A
                for r in I.combinations(a,s):
                    R=set(r); B=R|X
                    if any(tuple(sorted((u,v))) in es for u in A-R for v in X): continue
                    re=sorted(e for e in es if set(e)<=R)
                    EA={e for e in es if set(e)<=A and e not in re}
                    EB={e for e in es if set(e)<=B and e not in re}
                    if s<=2 or (len(re)==3 and s==3):
                        for assignments in I.product((1,2,3),repeat=len(re)):
                            if s==3 and any(x!=3 for x in assignments): continue
                            P=sub(A,R,EA|{e for e,x in zip(re,assignments) if x&1})
                            Q=sub(B,R,EB|{e for e,x in zip(re,assignments) if x&2})
                            base[(s,P,Q)][col]+=1
                    if s==3 and p==4:
                        # Require the *ambient* root to induce J. Root edges in
                        # the monomial but not J come from absent-edge factors.
                        for j in range(1<<len(re)):
                            J={e for i,e in enumerate(re) if j>>i&1}
                            P=sub(A,R,EA|J); Q=sub(B,R,EB|J)
                            cond[(len(J),len(EA),P,Q)][col]+=(-1)**(len(re)-len(J))
    return base,cond

def moment_rows(types):
    # T_j = sum over induced j-edge triples R of binomial(t(R),3).
    # Coefficient counts distinguished R and unordered common-neighbor triple.
    result=[]
    for j in range(4):
        rr=[]
        for m in types:
            es=E(m); a=0
            for r in I.combinations(range(6),3):
                R=set(r); X=set(range(6))-R
                if any(tuple(sorted((u,v))) not in es for u in R for v in X): continue
                if any(set(e)<=X for e in es): continue
                re=sum(set(e)<=R for e in es)
                if re>=j: a+=math.comb(re,j)*(-1)**(re-j)
            rr.append(a)
        result.append(rr)
    return S.Matrix(result)

def main():
    types=representatives(); base,cond=rows(types)
    polys=list(zip(*(flow(m) for m in types)))
    assert S.Matrix(polys).rank()==16
    B=S.Matrix(polys+[v for k,v in base.items() if k[0]<=2])
    M=S.Matrix(polys+list(base.values()))
    assert B.rank()==58 and M.rank()==60
    L=S.Matrix.hstack(*B.nullspace()); K=S.Matrix.hstack(*M.nullspace())
    assert sum(not any(L[i,:]) for i in range(62))==50
    assert sum(not any(K[i,:]) for i in range(62))==55
    expected={0xfdc:(-4,-16),0x1bbc:(S.Rational(17,4),17),
              0xfdd:(S.Rational(-5,4),-2),0x1b9f:(S.Rational(1,4),2),
              0x1bbd:(1,0),0x1bfe:(0,-1),0x1fdd:(0,1)}
    assert {m:tuple(K[i,:]) for i,m in enumerate(types) if any(K[i,:])}==expected
    print('rank 58 (50 individual), rank 60 (55 individual); kernel verified')
    for j in range(4):
        V=S.Matrix([r for k,r in cond.items() if k[0]==j])*L
        assert V.rank()==(2 if j==3 else 4)
        print('one uniform root class',j,'total rank',58+V.rank())
        known=[r for k,r in cond.items() if k[0]==j and k[1]<3]
        assert not any(S.Matrix(known)*K)
    T=moment_rows(types)
    expected58=S.Matrix([[-S.Rational(27,4),29,-30,S.Rational(11,2)],
                          [-S.Rational(5,4),4,-2,-5],[0,-1,0,-S.Rational(3,2)],[0,0,0,1]])
    expected60=S.Matrix([[-S.Rational(27,4),-30],[-S.Rational(5,4),-2],[0,0],[0,0]])
    assert T*L==expected58 and (T*L).det()!=0
    assert T*K==expected60 and (T*K)[:2,:].det()==-24
    print('four moment rows full rank over rank-58 system; two over rank-60')
    print('all exact checks PASS')
if __name__=='__main__': main()
