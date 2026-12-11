#!/usr/bin/env python3
"""Finite exact affine-cell normal form for extended omega; stdlib only.
Depends on signed_cell_omega34.py for the initial excess-cell construction.
"""
from fractions import Fraction
from itertools import combinations, product
from math import gcd,lcm
from signed_cell_omega34 import SignedCellOmega,comps,below,det


def pivots(A):
    """Independent row indices and rank, exact rational Gaussian elimination."""
    if not A:return []
    B=[list(map(Fraction,a)) for a in A];ids=list(range(len(B)));p=0
    for j in range(len(B[0])):
        q=next((i for i in range(p,len(B)) if B[i][j]),None)
        if q is None:continue
        B[p],B[q]=B[q],B[p];ids[p],ids[q]=ids[q],ids[p]
        v=B[p][j]
        B[p]=[x/v for x in B[p]]
        for i in range(p+1,len(B)):
            v=B[i][j]
            if v:B[i]=[x-v*y for x,y in zip(B[i],B[p])]
        p+=1
        if p==len(B):break
    return ids[:p]


def inverse(A):
    n=len(A)
    B=[list(map(Fraction,a))+[Fraction(i==j) for j in range(n)] for i,a in enumerate(A)]
    for i in range(n):
        p=next(j for j in range(i,n) if B[j][i]);B[i],B[p]=B[p],B[i]
        v=B[i][i];B[i]=[x/v for x in B[i]]
        for j in range(n):
            if j!=i:
                v=B[j][i]
                if v:B[j]=[x-v*y for x,y in zip(B[j],B[i])]
    return [a[n:] for a in B]


class WeightedNormalCells:
    def __init__(self,M,gens,h):
        self.M=M;self.d=tuple(a for a,w in gens);self.gain=tuple(w for a,w in gens);self.h=h
        self.k=len(self.d);self.grade=tuple(M.grade(a,h) for a in self.d)
        assert all(w>0 for w in self.grade)
        A=[[a[i] for a in self.d] for i in range(M.r)]
        self.rows=pivots(A);self.r=len(self.rows)
        if not self.k:
            self.K=1;self.bad=();self.C=();self.cells=[(M.zero,0,(),(),(),())];return
        self.K=self.relation_cap()
        self.bad=self.bad_ideal()
        self.C=tuple(max((v[j] for v in self.bad),default=0) for j in range(self.k))
        self.cells=self.normal_cells()

    def phi(self,v):
        return self.M.normalize(tuple(sum(a[j]*c for a,c in zip(self.d,v)) for j in range(self.M.dim)))

    def score(self,v):return sum(a*b for a,b in zip(self.gain,v))
    def key(self,v):return self.score(v),tuple(-a for a in v)

    def relation_cap(self):
        """Exact scaled circuit-side cap, restricted to independent free rows."""
        if self.k==self.r:return 1
        largest=0
        for s in range(2,min(self.k,self.r+1)+1):
            for I in combinations(range(self.k),s):
                for rows in combinations(self.rows,s-1):
                    v=tuple((-1)**j*det([[self.d[I[l]][i] for l in range(s) if l!=j] for i in rows]) for j in range(s))
                    if not any(v):continue
                    if all(v) and all(sum(v[j]*self.d[I[j]][i] for j in range(s))==0 for i in self.rows):
                        g=gcd(*v);v=tuple(x//g for x in v)
                        assert min(v)<0<max(v)
                        order=1
                        for i,m in enumerate(self.M.tor):
                            delta=sum(v[j]*self.d[I[j]][self.M.r+i] for j in range(s))
                            order=lcm(order,m//gcd(m,delta))
                        largest=max(largest,order*sum(x for x in v if x>0),order*sum(-x for x in v if x<0))
                    break
        assert largest>=1
        return max(1,(self.k-self.r)*largest)

    def best_vectors(self,U):
        """DP chooses max gain, lex least count vector; additive key order."""
        M=self.M;z=M.zero;root=(0,)*self.k
        buckets=[[] for _ in range(U+1)];buckets[0]=[z];F={z:root}
        for d in range(U+1):
            for x in buckets[d]:
                v=F[x]
                for i,(a,g) in enumerate(zip(self.d,self.grade)):
                    if d+g>U:continue
                    y=M.add(x,a);w=v[:i]+(v[i]+1,)+v[i+1:]
                    if y not in F:
                        F[y]=w;buckets[d+g].append(y)
                    elif self.key(w)>self.key(F[y]):F[y]=w
        return F

    def bad_ideal(self):
        # Every nonoptimal vector contains the worse side of a bounded
        # relation generator. Exact DP need only compare vectors <= K.
        if self.k==self.r:return ()
        F=self.best_vectors(max(self.grade)*self.K);bad=[]
        for n in range(1,self.K+1):
            for v in comps(self.k,n):
                if any(below(a,v) for a in bad):continue
                if F[self.phi(v)]!=v:bad.append(v)
        return tuple(bad)

    def normal_cells(self):
        """Partition canonical vectors by clipping; free columns independent."""
        M=self.M;out=[]
        for b in product(*(range(c+1) for c in self.C)):
            if any(below(a,b) for a in self.bad):continue
            I=tuple(j for j,c in enumerate(self.C) if b[j]==c)
            A=[[self.d[j][i] for j in I] for i in range(M.r)]
            rows=pivots(A)
            assert len(rows)==len(I),(self.d,self.bad,b,I)
            inv=inverse([A[i] for i in rows])
            out.append((self.phi(b),self.score(b),b,I,tuple(rows),tuple(tuple(a) for a in inv)))
        return out

    def decode(self,z,cell):
        """Exact free-linear solve, nonnegative integrality and torsion check."""
        M=self.M;offset,g,b,I,rows,inv=cell
        y=M.sub(z,offset)
        a=[sum(c*y[j] for c,j in zip(row,rows)) for row in inv]
        if any(c<0 or c.denominator!=1 for c in a):return None
        v=list(b)
        for j,c in zip(I,a):v[j]+=int(c)
        if self.phi(v)!=z:return None
        return tuple(v)

    def query(self,z):
        best=None
        for cell in self.cells:
            v=self.decode(z,cell)
            if v is not None:
                # Disjoint canonical count cells are also disjoint in values.
                assert best is None,(self.d,z,best,v)
                best=v
        return best

    def check(self,U):
        F=self.best_vectors(U);n=0
        for z,v in F.items():
            assert self.query(z)==v,(self.d,z,v,self.query(z))
            n+=1
        return n


class NormalCellOmega:
    def __init__(self,M):
        self.M=M;self.normal={key:WeightedNormalCells(M,M.generators(key),M.grades[key]) for key in M.cells}
    def query(self,x,with_witness=False):
        M=self.M;best=None;wit=None
        x=M.normalize(x)
        for key,offsets in M.cells.items():
            C=self.normal[key]
            for off in offsets:
                v=C.query(M.add(x,off))
                if v is None:continue
                score=C.score(v)
                if best is None or score>best:
                    best=score;wit=(key,off,v)
        return (best,wit) if with_witness else best
    def check_witness(self,x,score,wit):
        M=self.M;key,off,v=wit;J,I=key
        u=[0]*M.k;w=[0]*M.k
        for j,c in zip(J,v):u[j]=c
        for j,c in zip(I,v[len(J):]):w[j]=c
        y=M.add(off,M.phi(w))
        assert M.sub(M.phi(u),x)==y and sum(u)==score
        mem=M.dag([(a,0) for a in M.a],M.grade0,max(0,M.grade(y,M.grade0)))
        assert y in mem and all(not c or M.sub(y,a) not in mem for c,a in zip(u,M.a))


def main():
    cases=[
        ([(1,)],(1,),()), ([(2,),(3,)],(1,),()), ([(3,),(5,)],(1,),()),
        ([(1,0),(2,1)],(1,1),()), ([(2,0),(1,1),(0,2)],(1,1),()),
        ([(1,0),(1,1),(1,2),(1,3)],(1,0),()), ([(1,-1),(1,0),(1,1)],(1,0),()),
        ([(1,0),(1,1)],(1,),(2,)), ([(1,0),(1,1)],(1,),(3,)),
        ([(1,0,0),(1,0,1),(0,1,1)],(1,1),(2,)),
        ([(1,0,0),(0,1,0),(1,1,1)],(1,1),(2,)),
        ([(2,0,0),(1,1,0),(0,2,0),(0,0,1)],(1,1,1),()),
        ([(1,0,0),(0,1,0),(0,0,1),(1,1,1)],(1,1,1),()),
        ([(1,-1,0),(1,0,1),(1,1,0),(1,0,-1)],(1,0,0),()),
        ([(4,),(6,),(9,)],(1,),()),
    ]
    count=0;states=0;witnesses=0
    for atoms,h,tor in cases:
        M=SignedCellOmega(atoms,h,tor);C=NormalCellOmega(M)
        q=sum(F.check(12) for F in C.normal.values());states+=q
        words=[u for n in range(4) for u in comps(M.k,n)]
        X={M.sub(M.phi(p),M.phi(q)) for p,q in product(words,repeat=2)};X=sorted(X)
        out=M.omega_batch(X)
        for x,e in zip(X,out):
            v,w=C.query(x,True);assert v==e,(atoms,x,v,e)
            C.check_witness(x,v,w);witnesses+=1
        count+=len(X)
        print('PASS',atoms,tor,'queries',len(X),'normal states',q,'signed families',len(C.normal),'normal cells',sum(len(F.cells) for F in C.normal.values()),'max relation cap',max(F.K for F in C.normal.values()),flush=True)
    M=SignedCellOmega([(2,),(3,)],(1,));C=NormalCellOmega(M)
    # Huge binary-encoded targets: no enumeration or DP after preprocessing.
    for x in [10**100+i for i in range(5)]:
        # Pure-2 bullets: excess 0 for even x, 3 for odd x.
        # Pure-3 bullets have length <= (x+4)/3; mixed bullets have excess 0.
        assert C.query((x,))==(x+3*(x%2))//2,(x,C.query((x,)))
    for x in [-10**100+i for i in range(5)]:assert C.query((x,))==0
    print('PASS huge single queries 10; total',count,'literal witnesses',witnesses,'normal states',states,flush=True)

if __name__=='__main__':main()
