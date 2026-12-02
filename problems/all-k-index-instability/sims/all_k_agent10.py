#!/usr/bin/env python3
"""Independent literal certificates for #2088 and new cyclic-index-two results.
No author search code or precomputed maximal packings are imported.
"""
from itertools import combinations, product
from functools import lru_cache

class Group:
    def __init__(self, moduli, action=-1, z=None, rows=2):
        H=list(product(*(range(m) for m in moduli))); h=len(H)
        z=z or (0,)*len(moduli); ix={x:i for i,x in enumerate(H)}
        self.H=H; self.ix=ix; self.h=h; self.n=h*rows
        self.tab=[]
        for a in range(self.n):
            x,b=H[a%h],a//h; row=[]
            for c in range(self.n):
                y,d=H[c%h],c//h
                w=tuple((u+(action if b else 1)*v+b*d*zz)%m for u,v,zz,m in zip(x,y,z,moduli))
                row.append(ix[w]+h*((b+d)%rows))
            self.tab.append(row)
        self.inv=[row.index(0) for row in self.tab]; self.mask=(1<<self.n)-1
    def D(self,A,left=False):
        t,iv=self.tab,self.inv
        if left:return {t[a][iv[b]] for a in A for b in A}
        return {t[iv[a]][b] for a in A for b in A}
    def literal(self,A,B,left=False):
        t=self.tab
        U={t[b][a] if left else t[a][b] for a in A for b in B}
        return len(U)==len(A)*len(B) and all(any((t[b][a] if left else t[a][b]) in U for a in A) for b in range(self.n))
    def independent_sizes(self,A,left=False):
        D=self.D(A,left); adj=[self.mask^sum(1<<self.tab[d][b] for d in D) for b in range(self.n)]
        found={}
        def visit(R,P,X):
            if not (P|X):
                found.setdefault(R.bit_count(),tuple(i for i in range(self.n) if R>>i&1)); return
            if len(found)>1:return
            union=P|X
            pivot=max((i for i in range(self.n) if union>>i&1),key=lambda i:(P&adj[i]).bit_count())
            todo=P&~adj[pivot]
            while todo and len(found)<2:
                bit=todo&-todo;v=bit.bit_length()-1
                visit(R|bit,P&adj[v],X&adj[v]);P^=bit;X|=bit;todo^=bit
        visit(1,adj[0],0)
        for B in found.values():
            # left packings correspond to right packings of A^{-1}; invert B.
            assert self.literal(A,tuple(self.inv[b] for b in B) if left else B,left)
        return found
    def find_right(self,k):
        for rest in combinations(range(1,self.n),k-1):
            A=(0,)+rest; w=self.independent_sizes(A)
            if len(w)>1:return A,w
        raise AssertionError((self.n,k))
    def rows(self,S,T):return tuple(self.ix[x] for x in S)+tuple(self.h+self.ix[x] for x in T)
    def mismatch(self,A):
        assert len(self.D(A,True))==self.n and len(self.D(A))<self.n
    def all_stable(self,k):
        count=0
        for rest in combinations(range(1,self.n),k-1):
            A=(0,)+rest;D=self.D(A);E=self.D(A,True)
            assert (len(D)==self.n)==(len(E)==self.n)
            if self.n//k>=3:
                for W in (D,E):
                    P=set(range(self.n))-W
                    assert not any(self.tab[c][self.inv[b]] not in W for b,c in combinations(P,2))
            else:assert self.n//k==2
            count+=1
        return count

def check_review():
    g=Group((3,6),rows=1);A=g.rows([(0,0),(1,0),(0,1)],[])
    assert len(g.independent_sizes(A))==2
    right=0; upper=0; excluded=0
    for m in [6,8,9,10,11]:
        g=Group((m,))
        for k in range(3,2*m//3+1):g.find_right(k);right+=1
    for m in [9]+list(range(11,20)):
        g=Group((m,));S={0,1,3};k=2*m//3+1
        for T in combinations(sorted(set(range(m))-S),k-3):
            A=tuple(S)+tuple(m+x for x in T)
            if len(g.D(A,True))==g.n and len(g.D(A))<g.n:break
        else:raise AssertionError(m)
        g.mismatch(A);upper+=1
    for m in (6,8,10):excluded+=Group((m,)).all_stable(2*m//3+1)
    base=[(6,2,[[0,1,3],[0,1,2]]),(6,3,[[0,1,3],[0,1],[0,1,2]]),(8,2,[[0,1,3,5],[0,1,2,4]]),(10,2,[[0,1,3,5],[0,1,2,5,6,7]]),(10,5,[[0,1,3],[0,1,2,4,6],[0,1,2,4,6],[0,1,2,4],[0,1,2,4,6]])]
    for m,p,U in base:
        g=Group((m,p));S=[(0,0),(1,0),(3,0)];T=[(i,j) for i in range(m) for j in range(p) if i not in U[j]]
        A=g.rows(S,T);assert len(A)==p*(2*m//3)+1;g.mismatch(A)
    for m in (3,4):Group((2*m,),z=(m,)).find_right(3)
    g=Group((8,2),z=(4,0));A=g.rows([(0,0),(0,1),(1,0)],[(1,1),(2,0),(2,1),(3,0),(3,1),(6,0)]);g.mismatch(A)
    for q in (6,7):
        for split in (False,True):
            if split:
                g=Group((q,2),z=(0,1));lift=lambda j,b:(j,b)
            else:
                g=Group((2*q,),z=(q,));lift=lambda j,b:(j+b*q,)
            S0={0,1,3};S=[lift(j,0) for j in S0]+[lift(0,1)];T=[lift(j,0) for j in range(q) if j not in S0]+[lift(2,1)]
            A=g.rows(S,T);assert len(A)==q+2;g.mismatch(A)
    print('independent review: abelian triple,',right,'dihedral lower,',upper,'dihedral upper,',excluded,'exclusions, 5 noncyclic bases, 7 dicyclic bases PASS')

def check_new():
    print('order-16 modular/semidihedral exclusions:',sum(Group((8,),action=a).all_stable(5) for a in (5,3)))
    for m in (12,16,20):
        g=Group((m,),action=m//2-1);k=2*(m//3)+1;g.mismatch((0,1)+tuple(m+j for j in range(2,k)))
    # Upper modular witness, and both top R sizes in every tested m == 1 mod 3.
    checked=0; upper=0
    for m in range(12,129,4):
        g=Group((m,),action=1+m//2);L=m//2
        A=(0,1)+tuple(m+j for j in range(L-1,m));assert len(A)==L+3;g.mismatch(A);upper+=1
        if m%3!=1:continue
        q=(m-1)//3;alpha=1+L
        for trim in (False,True):
            T=[j for j in range(q) if not(trim and j==2)]
            A=tuple(range(q))+tuple(m+(alpha*j)%m for j in T)
            assert len(g.D(A))==m+2*q-1
            assert g.literal(A,(0,q,2*q)) and g.literal(A,(0,q+2))
            checked+=1
    print('new modular top witnesses:',checked,'upper witnesses:',upper,'semidihedral 3 PASS')

def exhaustive_generating_modular(m):
    # In a 2-group, right multiplication by an augmentation-one element of F2[P]
    # is invertible. Here we also check every pivot, so no theorem is needed for this finite census.
    g=Group((m,),action=1+m//2); n=g.n;L=m//2;mask=g.mask;k=(n-2)//3
    checked=0; size_candidates=0
    for v in range(0,L,2):
        B=(0,1,m+v);R=[0]*n
        for a in range(n):
            for b in B:R[g.tab[a][b]]^=1<<a
        R[0]^=1<<n
        for i in range(n):
            j=next(j for j in range(i,n) if R[j]>>i&1);R[i],R[j]=R[j],R[i]
            for j in range(n):
                if j!=i and R[j]>>i&1:R[j]^=R[i]
        C=[i for i in range(n) if R[i]>>n&1];cb=sum(1<<i for i in C)
        assert len(C)%2==1
        for h in range(1,n):
            hc=sum(1<<g.tab[h][c] for c in C);A0=mask^cb^hc;checked+=1
            if A0.bit_count()!=k:continue
            size_candidates+=1
            A=[i for i in range(n) if A0>>i&1]
            assert len({g.tab[a][b] for a in A for b in B})!=3*k
    print('generating triple census m=',m,':',checked,'hole/triple cases;',size_candidates,'size-matching candidates, no near tiling')

if __name__=='__main__':
    check_review();check_new()
    for m in (16,64,256):exhaustive_generating_modular(m)
