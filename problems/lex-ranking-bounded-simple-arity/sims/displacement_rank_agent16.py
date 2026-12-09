"""Weighted 231-avoider profile DP by displacement triangular closure.
Exact Python reference (Strassen multiplication, sparse classical cutoff).
"""
from itertools import permutations, combinations
from random import Random
from math import prod

def standard(w):
    z={x:i+1 for i,x in enumerate(sorted(w))}
    return tuple(z[x] for x in w)

def subpatterns(w):
    return {standard(s) for k in range(len(w)+1) for s in combinations(w,k)}

class Grammar:
    def __init__(self,basis):
        self.basis=set(basis)
        assert (2,3,1) in self.basis and () not in self.basis
        P=set().union(*(subpatterns(w) for w in self.basis))
        self.P=P
        e=frozenset({()}); states=[e]; idx={e:0}; delta={}
        while True:
            old=len(states)
            for i,a in enumerate(states[:old]):
                for j,b in enumerate(states[:old]):
                    if (i,j) in delta: continue
                    s=set()
                    for u in a:
                        for v in b:
                            z=tuple(x+len(u) for x in v)
                            z1=tuple(x+len(u)+1 for x in v)
                            for w in (u+z,(len(u)+1,)+u+z1):
                                if w in P: s.add(w)
                    if s & self.basis:
                        delta[i,j]=-1; continue
                    s=frozenset(s)
                    if s not in idx: idx[s]=len(states); states.append(s)
                    delta[i,j]=idx[s]
            if len(states)==old: break
        self.states=states; self.idx=idx; self.delta=delta; self.q=len(states)
        self.transitions=[(i,j,k) for (i,j),k in delta.items() if k>=0]
    def profile(self,w): return self.idx[frozenset(subpatterns(w)&self.P)]

def zeros(n): return [[0]*n for _ in range(n)]
def identity(n):
    x=zeros(n)
    for i in range(n): x[i][i]=1
    return x

def add(a,b,sgn=1): return [[x+sgn*y for x,y in zip(r,s)] for r,s in zip(a,b)]
def quadrants(a):
    h=len(a)//2
    return ([r[:h] for r in a[:h]],[r[h:] for r in a[:h]],
            [r[:h] for r in a[h:]],[r[h:] for r in a[h:]])
def join(a,b,c,d): return [r+s for r,s in zip(a,b)]+[r+s for r,s in zip(c,d)]

def classical(a,b):
    n=len(a); c=zeros(n)
    for i,row in enumerate(a):
        for k,x in enumerate(row):
            if not x: continue
            for j,y in enumerate(b[k]):
                if y: c[i][j]+=x*y
    return c

def multiply(a,b,cutoff=16):
    n=len(a)
    if n<=cutoff: return classical(a,b)
    A,B,C,D=quadrants(a); E,F,G,H=quadrants(b)
    mul=lambda x,y:multiply(x,y,cutoff)
    m1=mul(add(A,D),add(E,H)); m2=mul(add(C,D),E)
    m3=mul(A,add(F,H,-1)); m4=mul(D,add(G,E,-1))
    m5=mul(add(A,B),H); m6=mul(add(C,A,-1),add(E,F))
    m7=mul(add(B,D,-1),add(G,H))
    return join(add(add(add(m1,m4),m5,-1),m7),add(m3,m5),add(m2,m4),add(add(add(m1,m2,-1),m3),m6))

def closure(h,cutoff=16):
    """H strictly upper triangular, power-of-two dimension: K=(I-H)^-1."""
    n=len(h)
    if n<=cutoff:
        k=identity(n)
        for i in range(n-1,-1,-1):
            for j in range(i+1,n):
                x=h[i][j]
                if x:
                    for z in range(j,n):
                        k[i][z]+=x*k[j][z]
        return k
    a,b,_,d=quadrants(h)
    ka=closure(a,cutoff); kd=closure(d,cutoff)
    return join(ka,multiply(multiply(ka,b,cutoff),kd,cutoff),zeros(n//2),kd)

class Table:
    def __init__(self,W,basis,cutoff=16):
        self.W=W; self.n=n=len(W); self.g=g=Grammar(basis); q=g.q
        assert all(len(row)==n for row in W)
        self.F={}
        self.cutoff=cutoff
        for d in range(n,-n-1,-1):
            H,lo,hi,ix=self.matrix(d)
            K=closure(H,cutoff)
            for i in range(lo,hi+1):
                for t in range(i,hi+1):
                    self.F[i,i-d,t-i]=tuple(K[ix(i,s)][ix(t,0)] for s in range(q))
    def matrix(self,d):
        n=self.n; g=self.g; q=g.q
        lo=max(d,0); hi=min(n,n+d); m=(hi-lo+1)*q
        N=1<<(m-1).bit_length(); H=zeros(N)
        def ix(i,s):return (i-lo)*q+s
        for i in range(lo,hi):
            for k in range(i+1,hi+1):
                left=self.F[i+1,i-d,k-i-1]
                pivot=self.W[i][k-d-1]
                for a,b,s in g.transitions:
                    H[ix(i,s)][ix(k,b)]+=pivot*left[a]
        return H,lo,hi,ix
    def gradients(self):
        """All cell derivatives of the root sum, without division."""
        n=self.n; g=self.g; q=g.q; adj={(0,0,n):[1]*q}; grad=zeros(n)
        for d in range(n):
            H,lo,hi,ix=self.matrix(d); K=closure(H,self.cutoff); G=zeros(len(H))
            for i in range(lo,hi+1):
                for t in range(i,hi+1):
                    w=adj.get((i,i-d,t-i))
                    if w is not None:
                        for s in range(q):G[ix(i,s)][ix(t,0)]=w[s]
            KT=[list(row) for row in zip(*K)]
            D=multiply(multiply(KT,G,self.cutoff),KT,self.cutoff)
            nxt={}
            for i in range(lo,hi):
                for k in range(i+1,hi+1):
                    key=(i+1,i-d,k-i-1); left=self.F[key]; pivot=self.W[i][k-d-1]
                    w=nxt.setdefault(key,[0]*q)
                    for a,b,s in g.transitions:
                        z=D[ix(i,s)][ix(k,b)]
                        grad[i][k-d-1]+=z*left[a]
                        w[a]+=z*pivot
            adj=nxt
        return grad
    def mass(self,i,j,m,w): return sum(x*y for x,y in zip(self.F[i,j,m],w))
    def branch(self,i,j,m,k,w):
        g=self.g; c=self.W[i][j+k]; L=self.F[i+1,j,k]; R=self.F[i+1+k,j+k+1,m-1-k]
        wl=[0]*g.q
        for a,b,s in g.transitions: wl[a]+=c*R[b]*w[s]
        return sum(x*y for x,y in zip(L,wl)),wl,c
    def unrank(self,t):
        w=[1]*self.g.q
        assert 0<=t<self.mass(0,0,self.n,w)
        return self._unrank(0,0,self.n,w,t)[0]
    def _unrank(self,i,j,m,w,t):
        if m==0: return (),0,1,t
        lo=0;hi=m-1; T=self.mass(i,j,m,w)
        while lo<=hi:
            k=lo;d,wl,c=self.branch(i,j,m,k,w)
            if t<d:break
            t-=d;T-=d;lo+=1
            if lo>hi:raise AssertionError('unrank range')
            k=hi;d,wl,c=self.branch(i,j,m,k,w)
            if t>=T-d:
                t-=T-d;break
            T-=d;hi-=1
        else:raise AssertionError('unrank range')
        u,a,x,t=self._unrank(i+1,j,k,wl,t)
        wr=[0]*self.g.q
        for b in range(self.g.q):
            s=self.g.delta[a,b]
            if s>=0: wr[b]=c*x*w[s]
        v,b,y,t=self._unrank(i+1+k,j+k+1,m-1-k,wr,t)
        return (j+k+1,)+u+v,self.g.delta[a,b],c*x*y,t
    def rank(self,p): return self._rank(0,0,self.n,[1]*self.g.q,p)[0]
    def _rank(self,i,j,m,w,p):
        if m==0:return 0,0,1
        k=p[0]-j-1
        branch,wl,c=self.branch(i,j,m,k,w)
        if k<=m-1-k:offset=sum(self.branch(i,j,m,l,w)[0] for l in range(k))
        else:offset=self.mass(i,j,m,w)-branch-sum(self.branch(i,j,m,l,w)[0] for l in range(k+1,m))
        off,a,x=self._rank(i+1,j,k,wl,p[1:k+1]); offset+=off
        wr=[0]*self.g.q
        for b in range(self.g.q):
            s=self.g.delta[a,b]
            if s>=0:wr[b]=c*x*w[s]
        off,b,y=self._rank(i+1+k,j+k+1,m-1-k,wr,p[k+1:]); offset+=off
        return offset,self.g.delta[a,b],c*x*y

def check():
    rng=Random(161345)
    # Independent signed matrix arithmetic tests, forcing Strassen.
    matrix_checks=0
    for n in (2,4,8,16,32):
        for _ in range(3):
            a=[[rng.randint(-3,3) for _ in range(n)] for _ in range(n)]
            b=[[rng.randint(-3,3) for _ in range(n)] for _ in range(n)]
            assert multiply(a,b,2)==classical(a,b)
            h=[[rng.randint(-3,3) if j>i else 0 for j in range(n)] for i in range(n)]
            z=identity(n)
            for i in range(n):
                for j in range(n):z[i][j]-=h[i][j]
            assert classical(z,closure(h,2))==identity(n)
            matrix_checks+=2
    bases=[((2,3,1),),((2,3,1),(3,2,1)),((2,3,1),(1,3,2)),((2,3,1),(2,1,4,3)),((2,3,1),(1,2,3,4))]
    ps={m:[(p,subpatterns(p)) for p in permutations(range(1,m+1))] for m in range(7)}
    rect_checks=rank_checks=gradient_checks=0
    for n in range(1,7):
        for bs in bases:
            for signed in (False,True):
                W=[[rng.randint(-2 if signed else 0,3) for _ in range(n)] for _ in range(n)]
                tab=Table(W,bs,cutoff=8); g=tab.g
                for (i,j,m),v in tab.F.items():
                    ref=[0]*g.q
                    for p,s in ps[m]:
                        if s&set(bs): continue
                        ref[g.idx[frozenset(s&g.P)]]+=prod(W[i+k][j+x-1] for k,x in enumerate(p))
                    assert tuple(ref)==v,(n,bs,i,j,m,ref,v)
                    rect_checks+=1
                grad=zeros(n)
                for p,s in ps[n]:
                    if s&set(bs):continue
                    weights=[W[k][x-1] for k,x in enumerate(p)]
                    for k,x in enumerate(p):grad[k][x-1]+=prod(weights[:k]+weights[k+1:])
                assert tab.gradients()==grad,(n,bs,grad,tab.gradients())
                gradient_checks+=n*n
                if not signed:
                    offset=0
                    for p,s in ps[n]:
                        if s&set(bs):continue
                        weight=prod(W[k][x-1] for k,x in enumerate(p))
                        if not weight:continue
                        assert tab.rank(p)==offset
                        for r in {offset,offset+weight//2,offset+weight-1}:
                            assert tab.unrank(r)==p
                            rank_checks+=1
                        offset+=weight
                    assert offset==sum(tab.F[0,0,n])
    print('matrix tests:',matrix_checks,'exact weighted rectangles:',rect_checks,'weighted rank/unrank offsets:',rank_checks,'cell derivatives:',gradient_checks)
if __name__=='__main__':check()
