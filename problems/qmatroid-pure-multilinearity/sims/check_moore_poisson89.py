#!/usr/bin/env python3
"""Independent exact finite checks of Moore-plane parametrization and counting.

Uses prime-field polynomial arithmetic, obtains the relative subfield by the
Frobenius equation, enumerates candidate planes and compares X with direct
rank-deficient ground r-space enumeration for several dimensions and q=2,3,4.
No random search or floating point in verification.
"""
from itertools import product, combinations
from collections import Counter
from math import prod, factorial
from fractions import Fraction

class Field:
    def __init__(self,p,pol,q):
        self.p=p;self.N=len(pol)-1;self.Q=p**self.N;self.q=q
        self.pol=pol
        assert pol[-1]==1 and self.Q>=q
        self.digits=[tuple((x//p**i)%p for i in range(self.N)) for x in range(self.Q)]
        # For these small cases certify every nonzero element invertible. This
        # certifies that the monic quotient polynomial defines a field.
        self.addtab=[[self.enc([(a+b)%p for a,b in zip(u,v)]) for v in self.digits] for u in self.digits]
        self.negtab=[self.enc([(-a)%p for a in u]) for u in self.digits]
        self.multab=[[self.rawmul(u,v) for v in self.digits] for u in self.digits]
        self.invtab=[0]+[self.pow(x,self.Q-2) for x in range(1,self.Q)]
        assert all(self.mul(x,self.invtab[x])==1 for x in range(1,self.Q))
        self.F=tuple(x for x in range(self.Q) if self.pow(x,q)==x)
        assert len(self.F)==q
        b=[];S={0}
        for x in range(1,self.Q):
            if x not in S:
                b.append(x);S=self.span(b)
            if len(S)==self.Q:break
        assert len(S)==self.Q and q**len(b)==self.Q
        self.basis=tuple(b);self.m=len(b)
    def enc(self,u):return sum(x*self.p**i for i,x in enumerate(u))
    def rawmul(self,u,v):
        p=self.p;n=self.N;z=[0]*(2*n-1)
        for i,a in enumerate(u):
            for j,b in enumerate(v):z[i+j]+=a*b
        for i in range(2*n-2,n-1,-1):
            c=z[i]%p
            for j in range(n):z[i-n+j]-=c*self.pol[j]
        return self.enc([x%p for x in z[:n]])
    def add(self,a,b):return self.addtab[a][b]
    def neg(self,a):return self.negtab[a]
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):return self.multab[a][b]
    def inv(self,a):assert a;return self.invtab[a]
    def pow(self,a,k):
        b=1
        while k:
            if k&1:b=self.mul(a,b)
            a=self.mul(a,a);k//=2
        return b
    def linear(self,b,c):
        y=0
        for x,a in zip(b,c):y=self.add(y,self.mul(x,a))
        return y
    def span(self,b):
        S={0}
        for x in b:S={self.add(z,self.mul(a,x)) for z in S for a in self.F}
        return frozenset(S)
    def rank(self,M):
        if not M:return 0
        A=[list(v) for v in M];k=0
        for j in range(len(A[0])):
            i=next((i for i in range(k,len(A)) if A[i][j]),None)
            if i is None:continue
            A[k],A[i]=A[i],A[k];v=self.inv(A[k][j]);A[k]=[self.mul(v,x) for x in A[k]]
            for i in range(k+1,len(A)):
                v=A[i][j]
                if v:A[i]=[self.sub(x,self.mul(v,y)) for x,y in zip(A[i],A[k])]
            k+=1
            if k==len(A):break
        return k
    def subspaces(self,n,d):
        # Unique RREF, entries in the actual embedded relative subfield.
        for piv in combinations(range(n),d):
            pp=set(piv);free=[(i,j) for i in range(d) for j in range(piv[i]+1,n) if j not in pp]
            for vals in product(self.F,repeat=len(free)):
                R=[[0]*n for _ in range(d)]
                for i,j in enumerate(piv):R[i][j]=1
                for (i,j),v in zip(free,vals):R[i][j]=v
                yield R
    def groundbasis(self,R):return [self.linear(self.basis,v) for v in R]
    def candidate_planes(self,r):
        Q=self.Q;q=self.q;N=q**(r-1)
        counts=Counter()
        # Independent parameter extensions of the starting 1-direction.
        def visit(t,S):
            if len(t)==r-1:
                E=self.span(t);D=1
                for x in E:D=self.mul(D,self.sub(1,x))
                assert D
                y=self.inv(D);xs=[self.mul(self.pow(x,N),y) for x in t]
                E=self.span(xs);v=1
                for x in E:v=self.mul(v,self.sub(y,x))
                assert v==1
                P=self.span(xs+[y]);assert len(P)==q**r
                counts[P]+=1
                return
            for x in range(Q):
                if x not in S:
                    visit(t+[x],frozenset(self.add(z,self.mul(a,x)) for z in S for a in self.F))
        visit([],self.span([1]))
        h=prod(q**r-q**i for i in range(1,r))
        T=prod(Q-q**i for i in range(1,r))
        assert sum(counts.values())==T and set(counts.values())=={h}
        assert len(counts)*h==T
        return set(counts)
    def direct(self,B,r):
        # Build rank-r generator from Moore graph and -v, and count deficient
        # r-spaces by independent RREF enumeration in its ground space.
        G=[[self.pow(x,self.q**j) for j in range(r)] for x in B]
        G.append([0]*(r-1)+[self.neg(1)])
        ans=0
        for R in self.subspaces(len(G),r):
            M=[[self.linear([u[j] for u in G],row) for j in range(r)] for row in R]
            rk=self.rank(M)
            assert rk>=r-1
            ans+=rk<r
        return ans

def check(p,pol,q,r,d,limit=20):
    F=Field(p,pol,q);P=F.candidate_planes(r)
    H=Counter();N=0
    for R in F.subspaces(F.m,d):
        B=F.groundbasis(R);U=F.span(B);X=sum(S<=U for S in P);H[X]+=1
        if N<limit:assert X==F.direct(B,r)
        N+=1
    p_t=prod(Fraction(q**d-q**i,q**F.m-q**i) for i in range(r))
    assert sum(x*n for x,n in H.items())==N*len(P)*p_t
    # Second factorial moment check uses exact pair span dimension.
    if len(P)<=1000:
        tot=Fraction(0)
        for A,B in combinations(P,2):
            t=2*r;I=len(A&B)
            while I>1:I//=q;t-=1
            if t<=d:tot+=2*prod(Fraction(q**d-q**i,q**F.m-q**i) for i in range(t))
        assert sum(x*(x-1)*n for x,n in H.items())==N*tot
    print('PASS q=%d m=%d r=%d d=%d candidate_planes=%d subspaces=%d direct=%d histogram=%s'%(q,F.m,r,d,len(P),N,min(N,limit),dict(sorted(H.items()))))

if __name__=='__main__':
    check(2,[1,1,0,0,0,0,1],2,2,4,30) # GF(64)
    check(2,[1,1,0,0,0,0,1],2,3,4,30)
    check(2,[1,0,1,0,0,1],2,4,4,100) # GF(32)
    check(3,[2,1,0,0,1],3,3,3,100) # GF(81)
    check(2,[1,1,0,0,0,0,1],4,3,3,100) # GF(64), relative GF(4)
    check(2,[1,1,0,1,1,0,0,0,1],4,3,3,100) # GF(256), relative GF(4)
