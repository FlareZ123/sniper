"""Sparse dyadic prefix/suffix products for weighted 231/213 rank and prefix intervals.
Requires displacement_rank_agent16.py in the same directory.
"""
from bisect import bisect_right
from functools import lru_cache
from itertools import permutations
from math import prod
from random import Random
from displacement_rank_agent16 import Table, multiply, classical, zeros, subpatterns


def dot(x,y): return sum(a*b for a,b in zip(x,y))

def default_density(j):
    return (j+1)*(j+1).bit_length()**2

def lengths(n,density):
    grid=[0]; powers=[]
    if not n:return grid,powers
    grid.append(1);powers.append(1)
    a=1;j=0
    while a<n:
        t=min(a,density(j)); assert t>=1
        for k in range(1,t+1):
            x=min(n,a+k*a//t)
            if x>grid[-1]:grid.append(x)
            if x==n:break
        a*=2;j+=1;powers.append(min(n,a))
    return grid,powers


def band_product(H,M,E,q,L0,L1,side,cutoff=16):
    """H*M, restricting H by L0<u-i<=L1 (left) or M by
    L0<t-u+1<=L1 (right). E endpoints, q states per endpoint.
    Partition into blocks of h=L1-L0 endpoints; <=3 inner blocks.
    """
    h=L1-L0;assert h>0 and side in ('left','right')
    P=1<<(h*q-1).bit_length(); C=zeros(E*q)
    for i0 in range(0,E,h):
        i1=min(E,i0+h)
        for t0 in range(0,E,h):
            t1=min(E,t0+h)
            if side=='left': a=i0+L0+1;b=i1-1+L1
            else:a=t0-L1+1;b=t1-1-L0
            a=max(a,0);b=min(b,E-1)
            if a>b:continue
            for u0 in range((a//h)*h,b+1,h):
                u1=min(E,u0+h);X=zeros(P);Y=zeros(P)
                for i in range(i0,i1):
                    for u in range(u0,u1):
                        if side=='left' and not L0<u-i<=L1:continue
                        for s in range(q):
                            for z in range(q):X[(i-i0)*q+s][(u-u0)*q+z]=H[i*q+s][u*q+z]
                for u in range(u0,u1):
                    for t in range(t0,t1):
                        if side=='right' and not L0<t-u+1<=L1:continue
                        for z in range(q):
                            for s in range(q):Y[(u-u0)*q+z][(t-t0)*q+s]=M[u*q+z][t*q+s]
                Z=multiply(X,Y,cutoff)
                for i in range(i0*q,i1*q):
                    for t in range(t0*q,t1*q):C[i][t]+=Z[i-i0*q][t-t0*q]
    return C


class GridTable(Table):
    def __init__(self,W,basis,density=default_density,cutoff=16):
        super().__init__(W,basis,cutoff)
        n=self.n;q=self.g.q
        self.grid,self.powers=lengths(n,density)
        self.grid_index={L:k for k,L in enumerate(self.grid)}
        self.floor=[bisect_right(self.grid,k)-1 for k in range(n+1)]
        self.P={};self.S={}
        for d in range(n,-n-1,-1):
            H,lo,hi,ix=self.matrix(d);E=hi-lo+1
            if E<=2:continue
            M=zeros(len(H))
            for u in range(lo,hi+1):
                for t in range(u,hi+1):
                    for b,x in enumerate(self.F[u,u-d,t-u]):M[ix(u,b)][ix(t,0)]=x
            cumulative=[zeros(E*q),zeros(E*q)]
            L0=0
            for L in self.grid[1:]:
                if L>=E-1:break # all rectangles saturated: use F
                for side,store,acc in zip(('left','right'),(self.P,self.S),cumulative):
                    inc=band_product(H,M,E,q,L0,L,side,cutoff)
                    for i in range(E*q):
                        for t in range(E*q):acc[i][t]+=inc[i][t]
                    for i in range(lo,hi):
                        for t in range(i+L+1,hi+1):
                            store[i,i-d,t-i,L]=tuple(acc[ix(i,s)][ix(t,0)] for s in range(q))
                L0=L

    def branchvec(self,i,j,m,k):
        c=self.W[i][j+k];L=self.F[i+1,j,k];R=self.F[i+1+k,j+k+1,m-1-k]
        ans=[0]*self.g.q
        for a,b,s in self.g.transitions:ans[s]+=c*L[a]*R[b]
        return ans

    def at(self,i,j,m,L,side):
        if L==0:return (0,)*self.g.q
        if L>=m:return self.F[i,j,m]
        return (self.P if side=='left' else self.S)[i,j,m,L]

    def from_side(self,i,j,m,k,side):
        L=self.grid[self.floor[k]]
        v=list(self.at(i,j,m,L,side))
        branches=range(L,k) if side=='left' else range(m-k,m-L)
        for z in branches:
            for s,x in enumerate(self.branchvec(i,j,m,z)):v[s]+=x
        return v

    def cumulative(self,i,j,m,k):
        if k<=m-k:return self.from_side(i,j,m,k,'left')
        return [a-b for a,b in zip(self.F[i,j,m],self.from_side(i,j,m,m-k,'right'))]

    def compare(self,prefix):
        """Signed-ring less/equal/greater weight of the target prefix."""
        assert len(prefix)<=self.n
        q=self.g.q;zero=(0,)*q
        def rec(i,j,m):
            full=self.F[i,j,m]
            if not m or i>=len(prefix):return zero,full
            v=prefix[i]
            if v<=j:return zero,zero
            if v>j+m:return full,zero
            k=v-j-1;c=self.W[i][j+k]
            L0,L1=rec(i+1,j,k);R0,R1=rec(i+1+k,j+k+1,m-1-k)
            R=self.F[i+1+k,j+k+1,m-1-k]
            less=self.cumulative(i,j,m,k);eq=[0]*q
            for a,b,s in self.g.transitions:
                less[s]+=c*(L0[a]*R[b]+L1[a]*R0[b])
                eq[s]+=c*L1[a]*R1[b]
            return less,eq
        L,E=rec(0,0,self.n);l=sum(L);e=sum(E)
        return l,e,sum(self.F[0,0,self.n])-l-e

    def choose(self,i,j,m,w,t):
        T=self.mass(i,j,m,w);assert 0<=t<T
        old=0
        for L in self.powers:
            if t<dot(self.at(i,j,m,L,'left'),w):side='left';break
            if t>=T-dot(self.at(i,j,m,L,'right'),w):side='right';break
            old=L
        else:raise AssertionError('pivot missing')
        a=self.grid_index[old]+1;b=self.grid_index[L]
        while a<b:
            k=(a+b)//2;z=dot(self.at(i,j,m,self.grid[k],side),w)
            hit=t<z if side=='left' else t>=T-z
            if hit:b=k
            else:a=k+1
        L0=self.grid[a-1];L=self.grid[a]
        if side=='left':
            t-=dot(self.at(i,j,m,L0,'left'),w);start=L0;end=min(L,m)
        else:
            t-=T-dot(self.at(i,j,m,L,'right'),w);start=max(0,m-L);end=m-L0
        for k in range(start,end):
            z,wl,c=self.branch(i,j,m,k,w)
            if t<z:return k,t,wl,c
            t-=z
        raise AssertionError('grid interval missing pivot')

    def unrank_copy(self,t):
        w=[1]*self.g.q;ans=[0]*self.n
        assert 0<=t<self.mass(0,0,self.n,w)
        def rec(i,j,m,w,t):
            if not m:return 0,1,t
            k,t,wl,c=self.choose(i,j,m,w,t);ans[i]=j+k+1
            a,x,t=rec(i+1,j,k,wl,t);wr=[0]*self.g.q
            for b in range(self.g.q):
                s=self.g.delta[a,b]
                if s>=0:wr[b]=c*x*w[s]
            b,y,t=rec(i+1+k,j+k+1,m-1-k,wr,t)
            return self.g.delta[a,b],c*x*y,t
        _,_,offset=rec(0,0,self.n,w,t)
        return tuple(ans),offset


class Index:
    """231 or 213 basis; arbitrary signed weights for compare, nonnegative
    integer weights for rank/unrank/copy offsets. Prefix need not be feasible.
    """
    def __init__(self,W,basis,density=default_density,cutoff=16):
        self.n=len(W);self.W=W;self.rev=(2,3,1) not in basis
        if self.rev:
            assert (2,1,3) in basis
            W=[list(reversed(row)) for row in W]
            basis=[tuple(len(p)+1-x for x in p) for p in basis]
        self.tab=GridTable(W,basis,density,cutoff)
        self.total=sum(self.tab.F[0,0,self.n]);self.nonnegative=all(x>=0 for r in W for x in r)
    def flip(self,p):return tuple(self.n+1-x for x in p) if self.rev else tuple(p)
    def compare(self,prefix):
        l,e,g=self.tab.compare(self.flip(prefix))
        return (g,e,l) if self.rev else (l,e,g)
    def rank(self,p):return self.compare(p)[0]
    def unrank_copy(self,t,prefix=()):
        assert self.nonnegative
        l,e,_=self.compare(prefix);assert 0<=t<e
        t+=l
        if self.rev:t=self.total-1-t
        p,z=self.tab.unrank_copy(t);p=self.flip(p)
        if self.rev:z=prod(self.W[i][v-1] for i,v in enumerate(p))-1-z
        return p,z


@lru_cache(None)
def avoid231(n):
    if not n:return ((),)
    return tuple((k+1,)+a+tuple(k+1+x for x in b) for k in range(n)
                 for a in avoid231(k) for b in avoid231(n-1-k))


def check():
    rng=Random(1391); matrix_checks=prefix_checks=copy_checks=grid_checks=0
    for E in range(2,12):
        for q in (1,2,3):
            N=E*q
            H=[[rng.randrange(-2,3) for _ in range(N)] for _ in range(N)]
            M=[[rng.randrange(-2,3) for _ in range(N)] for _ in range(N)]
            for _ in range(3):
                a=rng.randrange(E);b=rng.randrange(a+1,E+1)
                X=[[x if a<j//q-i//q<=b else 0 for j,x in enumerate(row)] for i,row in enumerate(H)]
                Y=[[x if a<j//q-i//q+1<=b else 0 for j,x in enumerate(row)] for i,row in enumerate(M)]
                assert band_product(H,M,E,q,a,b,'left',4)==classical(X,M)
                assert band_product(H,M,E,q,a,b,'right',4)==classical(H,Y)
                matrix_checks+=2
    bases=[((2,3,1),),((2,3,1),(3,2,1)),((2,3,1),(1,3,2)),((2,3,1),(2,1,4,3)),((2,1,3),),((2,1,3),(1,2,3,4))]
    for n in range(1,8):
        for bs in bases:
            rev=(2,3,1) not in bs
            ps=[tuple(n+1-x for x in p) if rev else p for p in avoid231(n)]
            ps=sorted(p for p in ps if not set(bs)&subpatterns(p))
            for signed in (False,True):
                W=[[rng.randrange(-2 if signed else 0,4) for _ in range(n)] for _ in range(n)]
                I=Index(W,bs,density=lambda j:1,cutoff=16);T=I.tab
                # Independent branch recurrence for every stored vector and grid length.
                for (i,j,m,L),v in T.P.items():
                    ref=[0]*T.g.q
                    for k in range(L):
                        for s,x in enumerate(T.branchvec(i,j,m,k)):ref[s]+=x
                    assert tuple(ref)==v;grid_checks+=1
                for (i,j,m,L),v in T.S.items():
                    ref=[0]*T.g.q
                    for k in range(m-L,m):
                        for s,x in enumerate(T.branchvec(i,j,m,k)):ref[s]+=x
                    assert tuple(ref)==v;grid_checks+=1
                weights=[prod(W[i][v-1] for i,v in enumerate(p)) for p in ps]
                assert sum(weights)==I.total
                samples={()}
                for p in ps[:30]:
                    samples.update(p[:k] for k in range(n+1))
                for _ in range(30):
                    k=rng.randrange(n+1);samples.add(tuple(rng.randrange(0,n+2) for _ in range(k)))
                for target in samples:
                    l=e=g=0
                    for p,w in zip(ps,weights):
                        u=p[:len(target)]
                        if u<target:l+=w
                        elif u==target:e+=w
                        else:g+=w
                    assert I.compare(target)==(l,e,g),(bs,n,target,I.compare(target),(l,e,g))
                    prefix_checks+=1
                    if not signed and e:
                        t=rng.randrange(e);p,z=I.unrank_copy(t,target)
                        assert p[:len(target)]==target and I.rank(p)+z==l+t
                        assert 0<=z<prod(W[i][v-1] for i,v in enumerate(p));copy_checks+=1
                if not signed:
                    off=0
                    for p,w in zip(ps,weights):
                        if w:
                            assert I.rank(p)==off
                            for z in {0,w-1,w//2}:
                                assert I.unrank_copy(off+z)==(p,z);copy_checks+=1
                        off+=w
    print('band products',matrix_checks,'grid vectors',grid_checks,'signed/nonnegative prefix intervals',prefix_checks,'copy offsets',copy_checks,'PASS')

if __name__=='__main__':check()
