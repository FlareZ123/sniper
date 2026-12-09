#!/usr/bin/env python3
"""Exact finite diagnostics for Agent 4's Fourier/rank theorem; stdlib only."""
from itertools import product, combinations
from collections import Counter
from random import Random

RNG = Random(4216202612084)

class Field:
    def __init__(self, p, degree=1):
        self.p, self.q = p, p**degree
        q = self.q
        assert degree == 1 or (p, degree) in ((2, 2), (3, 2))
        def add(a,b):
            if degree == 1: return (a+b)%p
            return (a%p+b%p)%p+p*((a//p+b//p)%p)
        def mul(a,b):
            if degree == 1: return a*b%p
            x,y,z,w=a%p,a//p,b%p,b//p
            # GF(4): T^2=T+1; GF(9): T^2=-1.
            return (x*z+(1 if p==2 else -1)*y*w)%p+p*((x*w+y*z+(y*w if p==2 else 0))%p)
        self.A=[[add(a,b) for b in range(q)] for a in range(q)]
        self.M=[[mul(a,b) for b in range(q)] for a in range(q)]
        self.neg=[next(b for b in range(q) if add(a,b)==0) for a in range(q)]
        self.inv=[0]+[next(b for b in range(q) if mul(a,b)==1) for a in range(1,q)]
        self.degree=degree
    def sum(self, xs):
        s=0
        for x in xs: s=self.A[s][x]
        return s
    def dot(self, a, b): return self.sum(self.M[x][y] for x,y in zip(a,b))
    def trace(self, a):
        if self.degree==1: return a
        b=1
        for _ in range(self.p): b=self.M[b][a]
        v=self.A[a][b]; assert v<self.p
        return v
    def rank(self, rows):
        rows=[list(r) for r in rows]
        if not rows: return 0
        r=0
        for j in range(len(rows[0])):
            h=next((i for i in range(r,len(rows)) if rows[i][j]),None)
            if h is None: continue
            rows[h],rows[r]=rows[r],rows[h]
            rows[r]=[self.M[x][self.inv[rows[r][j]]] for x in rows[r]]
            for i in range(r+1,len(rows)):
                c=self.neg[rows[i][j]]
                rows[i]=[self.A[x][self.M[c][y]] for x,y in zip(rows[i],rows[r])]
            r+=1
            if r==len(rows): break
        return r
    def span(self,basis,N):
        for cs in product(range(self.q),repeat=len(basis)):
            yield tuple(self.sum(self.M[c][v[j]] for c,v in zip(cs,basis)) for j in range(N))
    def basis(self, rows):
        out=[]
        for r in rows:
            if self.rank(out+[r])>len(out): out.append(r)
        return tuple(out)


def all_spaces(F,N):
    vectors=list(product(range(F.q),repeat=N))
    known={frozenset([tuple([0]*N)]):()}; queue=list(known)
    for sub in queue:
        basis=known[sub]
        for v in vectors:
            if v in sub: continue
            b=basis+(v,); new=frozenset(F.span(b,N))
            if new not in known: known[new]=b; queue.append(new)
    return list(known.values())

def random_basis(p,N):
    F=Field(p)
    return F.basis([tuple(RNG.randrange(p) for _ in range(N)) for _ in range(RNG.randrange(N+1))])

def matrix(F,a,k,kind):
    pairs=list(combinations(range(a),2)); B=[[0]*a for _ in range(a)]
    for (i,j),v in zip(pairs,k): B[i][j]=v; B[j][i]=F.neg[v]
    u=k[len(pairs):]
    if kind in ('plus','minus'):
        for i,v in enumerate(u): B[i][i]=v
    r=F.rank(B)
    admissible=(kind!='linear' or F.rank([row+[v] for row,v in zip(B,u)])==r)
    return r,admissible

def vp(x,p):
    assert x>0
    v=0
    while x%p==0: x//=p; v+=1
    return v

def polynomial(F,a,K,kind):
    N=a*(a+1)//2
    counts=Counter(r for k in F.span(K,N) for r,ok in [matrix(F,a,k,kind)] if ok)
    assert counts[0]>=1
    return counts

def eval_poly(F,a,K,kind,m,counts):
    q=F.q; d=len(K)
    x=sum((-1 if kind=='minus' and r%2 else 1)*c*q**((2*a-r)*m) for r,c in counts.items())
    if a>=d: x*=q**(a-d)
    else: x,rem=divmod(x,q**(d-a)); assert rem==0
    assert x>0
    return x

def feature_distribution(F,a,m,kind):
    q=F.q; A,M=F.A,F.M; neg=F.neg
    theta=next((z for z in range(q) if F.trace(z)==1),0) if F.p==2 else 0
    vec=list(product(range(q),repeat=2*m))
    def comm(x,y):
        return F.sum(A[M[x[2*j]][y[2*j+1]]][neg[M[x[2*j+1]][y[2*j]]]] for j in range(m))
    def power(x):
        if kind=='exp': return 0
        if kind=='linear': return x[0]
        r=F.sum(M[x[2*j]][x[2*j+1]] for j in range(m))
        if kind=='minus': r=F.sum([r,M[x[0]][x[0]],M[theta][M[x[1]][x[1]]]])
        return r
    C=Counter()
    for vs in product(vec,repeat=a):
        f=tuple(comm(vs[i],vs[j]) for i,j in combinations(range(a),2))+tuple(power(v) for v in vs)
        C[f]+=1
    return C

def heisenberg_checks():
    total=0; eventual=0
    for p,e,a,m in [(2,1,0,1),(3,1,0,1),(2,1,1,1),(3,1,1,1),(2,1,2,1),(3,1,2,1),
                      (2,1,3,1),(3,1,3,1),(2,1,4,1),(2,1,3,2),(3,1,2,2),
                      (2,2,1,1),(2,2,2,1),(2,2,3,1),(3,2,1,1),(3,2,2,1)]:
        F=Field(p,e); N=a*(a+1)//2
        Ks=all_spaces(Field(p),N) if N<=3 else [random_basis(p,N) for _ in range(16)]
        for kind in (('plus','minus') if p==2 else ('exp','linear')):
            dist=feature_distribution(F,a,m,kind)
            for K in Ks:
                counts=polynomial(F,a,K,kind)
                direct=F.q**a*sum(n for f,n in dist.items() if all(F.dot(k,f)==0 for k in K))
                predicted=eval_poly(F,a,K,kind,m,counts)
                assert direct==predicted,(p,e,a,m,kind,K,direct,predicted)
                total+=1
                R=max(counts); c=counts[R]; d=len(K)
                for mm in (max(1,d),d+2,d+5):
                    predicted=eval_poly(F,a,K,kind,mm,counts)
                    assert vp(predicted,p)==e*(a-d+(2*a-R)*mm)+vp(c,p)
                    eventual+=1
    return total,eventual


# Literal finite-group multiplication, independent of the bilinear feature evaluator.
class Group:
    def __init__(self,p,t,c,betas,powers):
        self.p,self.t,self.c=p,t,c; self.B=betas;self.P=powers
        self.zero=(0,)*(t+c)
        self.vec=list(product(range(p),repeat=t)); self.central=list(product(range(p),repeat=c))
        self.elements=[x+z for x in self.vec for z in self.central]
    def mul(self,x,y):
        p,t,c=self.p,self.t,self.c
        z=[x[t+k]+y[t+k] for k in range(c)]
        for i in range(t):
            carry=(x[i]+y[i])//p
            for k in range(c): z[k]+=carry*self.P[i][k]
        for i,j in combinations(range(t),2):
            carry=-x[j]*y[i]
            for k in range(c): z[k]+=carry*self.B[i,j][k]
        return tuple((x[i]+y[i])%p for i in range(t))+tuple(v%p for v in z)
    def pow(self,x,n):
        r=self.zero
        while n:
            if n&1:r=self.mul(r,x)
            x=self.mul(x,x);n//=2
        return r
    def comm(self,x,y):
        return self.mul(self.mul(self.mul(x,y),self.pow(x,self.p**2-1)),self.pow(y,self.p**2-1))
    def features(self,vs):
        t=self.t;p=self.p;a=len(vs)
        return tuple(self.comm(vs[i],vs[j])[t:] for i,j in combinations(range(a),2))+tuple(self.pow(v,p)[t:] for v in vs)
    def valid(self,vs,K):
        f=self.features(vs)
        return all(all(sum(x*v[j] for x,v in zip(k,f))%self.p==0 for j in range(self.c)) for k in K)
    def erank(self):
        t,p=self.t,self.p
        def good(B):
            vs=[v+(0,)*self.c for v in B]
            return all(self.pow(v,p)==self.zero for v in vs) and all(self.comm(u,v)==self.zero for u,v in combinations(vs,2))
        return self.c+max(len(B) for B in all_spaces(Field(p),t) if good(B))

def general_checks():
    literal=0; rankchecks=0
    for p in (2,3):
        for t,c in [(0,2),(1,1),(2,1),(2,2),(3,1),(4,0)]:
            for _ in range(4):
                def v():return tuple(RNG.randrange(p) for _ in range(c))
                H=Group(p,t,c,{ij:v() for ij in combinations(range(t),2)},[v() for _ in range(t)])
                # Associativity and central p-power sanity on sampled literal triples.
                for _ in range(16):
                    x,y,z=(RNG.choice(H.elements) for _ in range(3))
                    assert H.mul(H.mul(x,y),z)==H.mul(x,H.mul(y,z))
                    assert H.pow(x,p*p)==H.zero
                rho=H.erank()
                for a in (1,2):
                    K=random_basis(p,a*(a+1)//2);d=len(K)
                    direct=sum(H.valid(vs,K) for vs in product(H.elements,repeat=a))
                    norm=sum(H.valid(tuple(v+(0,)*c for v in vs),K) for vs in product(H.vec,repeat=a))
                    assert direct==p**(a*c)*norm
                    V=vp(direct,p)
                    assert V>=a*c+max(0,(a*t+1)//2-d*c)
                    assert V*(a+1)>=a*rho
                    literal+=1;rankchecks+=1
    for n in range(3,1001):
        t=n*n;c=n;k=2*n+2
        assert k<=t and k*t<c*k*(k-1)//2
        assert c+k-1==3*n+1
    return literal,rankchecks

if __name__=='__main__':
    print('seed 4216202612084')
    print('Fourier formula / eventual valuations:',heisenberg_checks())
    print('literal hom counts / normal-rank bound:',general_checks())
    print('998 exact union-bound inequalities PASS')
