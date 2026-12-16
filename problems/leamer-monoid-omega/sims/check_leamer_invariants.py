"""Independent literal-atom and factorization graph regression tests."""
from itertools import combinations
from math import gcd,inf
from functools import reduce,lru_cache
from collections import Counter
from leamer_omega import Columns
from leamer_invariants import *
import random,re


def literal_atoms(C,X,N):
    out=[]
    for x in range(1,X+1):
        for n in range(1,N+1):
            if C.contains(x,n) and not any(C.contains(p,q) and C.contains(x-p,n-q)
                for p in range(1,x) for q in range(1,n)):
                out.append((x,n))
    return out


def literal_factorizations(C,X,N):
    A=tuple(literal_atoms(C,X,N))
    @lru_cache(None)
    def fs(x,n,i=0):
        if (x,n)==(0,0):return ((),)
        out=[]
        for j in range(i,len(A)):
            p,q=A[j]
            if p>x:break
            if q>n:continue
            for u in fs(x-p,n-q,j):out.append((j,)+u)
        return tuple(out)
    return A,fs


def direct_catenary(F):
    if len(F)<=1:return 0
    C=[Counter(f) for f in F];p=list(range(len(F)));nc=len(F)
    def root(i):
        while i!=p[i]:i=p[i]
        return i
    # Kruskal bottleneck on the complete literal factorization graph.
    edges=[]
    for i in range(len(F)):
        for j in range(i):
            common=sum((C[i]&C[j]).values())
            edges.append((max(len(F[i]),len(F[j]))-common,i,j))
    for d,i,j in sorted(edges):
        a,b=root(i),root(j)
        if a!=b:
            p[a]=b;nc-=1
            if nc==1:return d
    raise AssertionError('unreachable')


def run():
    examples=[((2,3),1),((3,4),1),((3,5),1),((3,5),2),((4,5),1),((4,5,7),1),((4,6,9),2),((4,6,9),3),((5,6,7),1),((5,7,9),2),((5,6,8),2),((4,7),3),((5,8,11),3)]
    atomtests=graphtests=profiles=0
    for gens,s in examples:
        try:C=Columns.from_gens(gens,s)
        except AssertionError:continue
        profiles+=1;types=atom_types(C);X=2*(C.F+1)+7;N=2*C.H+8
        assert set(literal_atoms(C,X,N))==set(atoms_in_box(types,X,N))
        atomtests+=X*N
        c,w,b=catenary_degree(C,True);mu=maximum_minlength(C)
        assert 3<=c<=mu+1
        bx,by=min(X,32),min(N,10)
        A,fs=literal_factorizations(C,bx,by)
        ml=minlen_oracle(C,types);atoms=tuple(atoms_in_box(types,bx,by))
        for x in range(1,bx+1):
            for n in range(1,by+1):
                if not C.contains(x,n):continue
                F=fs(x,n,0)
                assert F and min(map(len,F))==ml(x,n)
                if len(F)>300:continue
                assert direct_catenary(F)<=c,(gens,s,x,n,c,F)
                # Compare R-component count and minima with literal graph.
                comps=r_components(C,x,n,atoms)
                p=list(range(len(F)))
                def root(i):
                    while i!=p[i]:i=p[i]
                    return i
                ix={}
                for i,f in enumerate(F):
                    for a in set(f):
                        if a in ix:p[root(i)]=root(ix[a])
                        else:ix[a]=i
                R={}
                for i,f in enumerate(F):R[root(i)]=min(R.get(root(i),inf),len(f))
                assert sorted(R.values())==sorted(min(1+ml(x-u,n-v) for u,v in comp) for comp in comps)
                graphtests+=1
        if w is not None:
            _,f=literal_factorizations(C,*w)
            F=f(*w,0)
            if len(F)<=1000:assert direct_catenary(F)>=c
        print('profile',gens,s,'mu',mu,'c',c,'witness',w,flush=True)
    print('independent tests',profiles,'profiles',atomtests,'atom membership',graphtests,'literal R-graphs',flush=True)
    # Published arithmetic formula (Haarmann et al., Corollary 4.6).
    arithmetic=0
    for m in range(2,10):
        for s in range(1,4):
            if gcd(m,s)!=1:continue
            for k in range(1,m):
                C=Columns.from_gens([m+i*s for i in range(k+1)],s)
                expected=(m-2)//k+3
                assert catenary_degree(C)==expected,(m,s,k,expected)
                arithmetic+=1
    print('arithmetic formula comparisons',arithmetic,flush=True)
    # Exact unbounded integer-set checks vs independent bounded literal DP.
    for gens,s in [((2,3),1),((3,4),1),((3,5),1),((3,5),2),((4,5),1),((4,5,7),1)]:
        C=Columns.from_gens(gens,s);c=catenary_degree(C)
        D,w=delta_set(C,c-2,True)
        triples={d:tuple(map(int,re.findall(r'\d+',v))) for d,v in w.items()}
        X=max(40,max(z[0] for z in triples.values()));N=max(12,max(z[1] for z in triples.values()))
        grid=length_sets_grid(C,X,N)
        found={d for row in grid for b in row for d in bit_deltas(b)}
        assert found==D,(gens,s,found,D)
        for d,(x,n,l) in triples.items():
            b=grid[x][n];assert b>>l&1 and b>>(l+d)&1 and all(not (b>>(l+i)&1) for i in range(1,d))
        print('exact delta',gens,s,D,w,flush=True)

if __name__=='__main__':run()
