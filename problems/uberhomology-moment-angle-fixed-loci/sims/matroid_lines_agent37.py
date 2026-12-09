#!/usr/bin/env python3
"""Exact rank checks for the 16-line cubic construction, all characteristics.

Uses the conic (1,t,t^2) and the five-dimensional cubic space qX,qY,qZ,F,G,
where F,G restrict to p(t),t*p(t). All arithmetic is exact in Q, F_5 and F_8.
Checks every pair, every high-pair hyperplane containment, and the complete
folded-cube incidence; analytic proof handles all subsets and all fields.
"""
from itertools import combinations
from fractions import Fraction
from collections import Counter

class Field:
    def __init__(self, mode): self.mode=mode
    def n(self,x): return Fraction(x) if self.mode=='Q' else x%5 if self.mode=='F5' else x&1
    def add(self,a,b): return a+b if self.mode=='Q' else (a+b)%5 if self.mode=='F5' else a^b
    def neg(self,a): return -a if self.mode=='Q' else (-a)%5 if self.mode=='F5' else a
    def sub(self,a,b): return self.add(a,self.neg(b))
    def mul(self,a,b):
        if self.mode=='Q': return a*b
        if self.mode=='F5': return a*b%5
        out=0
        while b:
            if b&1: out^=a
            a<<=1
            if a&8: a^=0b1011
            b>>=1
        return out
    def power(self,a,n):
        out=self.n(1)
        for _ in range(n): out=self.mul(out,a)
        return out
    def inv(self,a):
        assert a
        if self.mode=='Q': return 1/a
        return self.power(a,3 if self.mode=='F5' else 6)
    def rank(self,rows):
        A=[list(v) for v in rows]; k=0
        for c in range(5):
            i=next((i for i in range(k,len(A)) if A[i][c]),None)
            if i is None: continue
            A[k],A[i]=A[i],A[k]; v=self.inv(A[k][c]); A[k]=[self.mul(a,v) for a in A[k]]
            for i in range(k+1,len(A)):
                v=A[i][c]
                if v: A[i]=[self.sub(a,self.mul(v,b)) for a,b in zip(A[i],A[k])]
            k+=1
            if k==len(A): break
        return k
    def sum(self,L):
        s=self.n(0)
        for x in L: s=self.add(s,x)
        return s


def construction(mode):
    f=Field(mode); t=list(range(5)) if mode=='F8' else [f.n(i) for i in range(5)]
    def poly_mul(a,b):
        c=[f.n(0)]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): c[i+j]=f.add(c[i+j],f.mul(x,y))
        return c
    p=[f.n(1)]
    for z in t: p=poly_mul(p,[f.neg(z),f.n(1)])
    forms=[]
    for a in ((1,0,0),(0,1,0),(0,0,1)):
        forms.append({(a[0]+1,a[1],a[2]+1):f.n(1),(a[0],a[1]+2,a[2]):f.neg(f.n(1))})
    def lift(c):
        return {(3-k//2-k%2,k%2,k//2):v for k,v in enumerate(c) if v}
    forms.extend((lift(p),lift([f.n(0)]+p)))
    def derivative(form,point,direction):
        out=f.n(0)
        for powers,coef in form.items():
            for j,n in enumerate(powers):
                if not n: continue
                term=f.mul(coef,f.n(n)); term=f.mul(term,direction[j])
                for i,e in enumerate(powers): term=f.mul(term,f.power(point[i],e-(i==j)))
                out=f.add(out,term)
        return out
    def eval_form(form,point):
        return f.sum(f.mul(coef, f.mul(f.power(point[0],a), f.mul(f.power(point[1],b),f.power(point[2],c)))) for (a,b,c),coef in form.items())
    P=[(f.n(1),z,f.mul(z,z)) for z in t]
    assert all(not eval_form(form,pt) for form in forms for pt in P)
    def vec(pt,direction): return tuple(derivative(form,pt,direction) for form in forms)
    L={0:[tuple(f.n(i==j) for i in range(5)) for j in (3,4)]}
    for i,pt in enumerate(P):
        L[1<<i]=[vec(pt,(f.n(0),f.n(1),f.n(0))),vec(pt,(f.n(0),f.n(0),f.n(1)))]
    for i,j in combinations(range(5),2): L[(1<<i)|(1<<j)]=[vec(P[i],P[j]),vec(P[j],P[i])]
    assert all(f.rank(v)==2 for v in L.values())
    def adjacent(a,b): return (a^b).bit_count() in (1,4)
    def square(a,b): return {a,b}|{c for c in L if adjacent(a,c) and adjacent(b,c)}
    counts=Counter(); squares=set()
    for a,b in combinations(L,2):
        rows=L[a]+L[b]; r=f.rank(rows); counts[r]+=1
        assert r==(3 if adjacent(a,b) else 4),(mode,a,b,r)
        if r==4:
            H={c for c in L if f.rank(rows+L[c])==4}
            assert H==square(a,b) and len(H)==4,(mode,a,b,H,square(a,b))
            squares.add(frozenset(H))
    assert counts=={3:40,4:80} and len(squares)==40
    assert f.rank([v for rows in L.values() for v in rows])==5
    print(mode,'PASS 16 singleton ranks,',sum(counts.values()),'pair ranks,',80*16,'containment tests,',len(squares),'squares')
    return L,squares


def homology(L,squares):
    import sympy as sp
    from sympy.matrices.normalforms import smith_normal_form
    from sympy.polys.domains import ZZ
    def adj(a,b): return (a^b).bit_count() in (1,4)
    E=sorted(tuple(sorted((a,b))) for a,b in combinations(L,2) if adj(a,b))
    reached={0}; tree=set()
    while len(reached)<len(L):
        e=next(e for e in E if (e[0] in reached)!=(e[1] in reached));tree.add(e);reached.update(e)
    C=[e for e in E if e not in tree]
    B=sp.zeros(len(C),len(squares))
    for j,S in enumerate(sorted(tuple(sorted(s)) for s in squares)):
        a=S[0]; b=next(x for x in S if adj(a,x)); c=next(x for x in S if x not in (a,b) and adj(b,x)); d=next(x for x in S if x not in (a,b,c))
        assert adj(c,d) and adj(d,a)
        for u,v in ((a,b),(b,c),(c,d),(d,a)):
            e=tuple(sorted((u,v)))
            if e in C: B[C.index(e),j]+=1 if u<v else -1
    D=smith_normal_form(B,domain=ZZ); diag=[abs(D[i,i]) for i in range(min(B.shape))]
    assert diag.count(1)==24 and diag.count(2)==1 and len(diag)==25,diag
    print('H1 Smith PASS: 24 ones and 2, H1=Z/2; Euler H2 rank',16-40+40-1)

if __name__=='__main__':
    for mode in ('Q','F5','F8'):
        L,S=construction(mode)
    homology(L,S)
