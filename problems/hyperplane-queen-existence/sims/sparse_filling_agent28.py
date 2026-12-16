"""Exact checks for bounded-degree sparse signed projection filling.
Uses integer arithmetic and NumPy for small modular eliminations.
"""
from collections import Counter
from itertools import product
from math import factorial, prod
import random
import numpy as np


def normals(d):
    return [v for v in product((-1,0,1), repeat=d)
            if any(v) and next(x for x in v if x)>0]


def dot(a,b): return sum(x*y for x,y in zip(a,b))


def add(C, key, w):
    if w:
        C[key]+=w
        if not C[key]: del C[key]


def factor(C, fs, w, q):
    fs=tuple(sorted(a%q for a in fs))
    if 0 not in fs: add(C,fs,w)


def expand_factors(fs,q):
    C=Counter({0:1})
    for a in fs:
        E=Counter()
        for b,w in C.items():
            add(E,(a+b)%q,w); add(E,b,-w)
        C=E
    return C


def product_error(a,b,q):
    """D(a)D(b)-D(ab)D(1), as signed triple products."""
    C=Counter(); a%=q; b%=q
    while b>1:
        c=b//2
        if b%2:
            factor(C,(a,2*c,1),1,q)
            factor(C,(2*a*c,a,1),-1,q)
        factor(C,(a,c,c),1,q)
        factor(C,(a,a,c),-1,q)
        a=(2*a)%q; b=c
    return C


def raise_order(C,r,q):
    E=Counter(); total=0
    for fs,w in C.items():
        a=fs[0]
        for j,b in enumerate(fs[1:]):
            rest=(1,)*j+fs[j+2:]
            for triple,c in product_error(a,b,q).items():
                factor(E,triple+rest,w*c,q)
            a=a*b%q
        if w<0:
            factor(E,(a,-a)+(1,)*(r-1),-w,q)
            a=-a%q
        count=abs(w)
        # Binary doubling compresses repeated D(a), retaining exact
        # higher-order corrections. 2D(a)=D(2a)-D(a)^2.
        while count:
            if count&1:
                factor(E,(total,a)+(1,)*(r-1),-1,q)
                total=(total+a)%q
            count//=2
            if count:
                factor(E,(a,a)+(1,)*(r-1),-count,q)
                a=2*a%q
    assert total==0
    return E


def decompose(f,T,q):
    assert sum(f.values())==0
    assert all(sum(w*pow(a,t,q) for a,w in f.items())%q==0
               for t in range(1,T))
    C=Counter()
    for a,w in f.items(): factor(C,(a,),w,q)
    for r in range(1,T): C=raise_order(C,r,q)
    return C


def expand(C,q):
    f=Counter()
    for fs,w in C.items():
        for a,b in expand_factors(fs,q).items(): add(f,a,w*b)
    return f


def isolator(v):
    d=len(v); i=next(i for i,x in enumerate(v) if x)
    assert v[i]==1
    e=lambda j:tuple(int(k==j) for k in range(d))
    plus=lambda a,b:tuple(x+y for x,y in zip(a,b))
    neg=lambda a:tuple(-x for x in a)
    out=[e(i)]
    for j in range(d):
        if j==i: continue
        if not v[j]: out += [plus(e(i),e(j)),plus(e(i),neg(e(j)))]
        else: out += [e(j),plus(e(j),tuple(v[j]*x for x in e(i)))]
    return out


class Basis:
    def __init__(self,n,q):
        self.n=n; self.q=q; self.rows=[]; self.labels=[]
    def add(self,v,label):
        if len(self.labels)==self.n:return
        v=np.asarray(v,dtype=np.int64)%self.q
        expr=np.zeros(self.n,dtype=np.int64);expr[len(self.labels)]=1
        for i,b,e in self.rows:
            c=int(v[i])
            if c:v=(v-c*b)%self.q;expr=(expr-c*e)%self.q
        nz=np.flatnonzero(v)
        if len(nz):
            i=int(nz[0]);c=pow(int(v[i]),-1,self.q)
            self.rows.append((i,v*c%self.q,expr*c%self.q));self.labels.append(label)
    def solve(self,v):
        v=np.asarray(v,dtype=np.int64)%self.q;expr=np.zeros(self.n,dtype=np.int64)
        for i,b,e in self.rows:
            c=int(v[i])
            if c:v=(v-c*b)%self.q;expr=(expr+c*e)%self.q
        if np.any(v): raise ValueError('moment not in image')
        return [(label,int(c)) for label,c in zip(self.labels,expr) if c]


def comps(t,d):
    if d==1:yield (t,)
    else:
        for a in range(t+1):
            for c in comps(t-a,d-1):yield (a,)+c


def moment_basis(m,d,q,V,t):
    mons=list(comps(t,d));A=Basis(len(mons),q)
    for a in product(range(t+1),repeat=d):
        A.add([prod(pow(x,y,q) for x,y in zip(a,mon))%q for mon in mons],a)
    B=Basis(len(V)*m,q)
    for u in product(range(m),repeat=d):
        rs=[dot(v,u)%m for v in V]
        for a in A.labels:
            col=np.zeros(len(V)*m,dtype=np.int64)
            for i,v in enumerate(V):col[i*m+rs[i]]=pow(dot(v,a),t,q)
            B.add(col,(u,a))
        if len(B.labels)==len(V)*m:break
    return B


def project(E,m,d,q):
    V=normals(d); f=Counter()
    for (u,a),w in E.items():
        for i,v in enumerate(V):add(f,(i,dot(v,u)%m,dot(v,a)%q),w)
    return f


def fill(f,m,d,q,low_preimage):
    """Given the low integer preimage, construct all remaining high terms.
    The theorem obtains low_preimage by a fixed integral lattice basis.
    """
    V=normals(d); T=2*d-1; R=Counter(f);E=Counter()
    def emit(u,a,w):
        add(E,(u,a),w)
        for i,v in enumerate(V):add(R,(i,dot(v,u)%m,dot(v,a)%q),-w)
    def diff_emit(u,hs,w):
        D=Counter({(0,)*d:1})
        for h in hs:
            N=Counter()
            for a,c in D.items():
                add(N,tuple((x+y)%q for x,y in zip(a,h)),c);add(N,a,-c)
            D=N
        for a,c in D.items():emit(u,a,w*c)
    for u,w in low_preimage.items():emit(u,(0,)*d,w)
    assert all(sum(R.get((i,r,z),0) for z in range(q))==0
               for i in range(len(V)) for r in range(m))
    for t in range(1,T):
        M=[sum(R.get((i,r,z),0)*pow(z,t,q) for z in range(q))%q
           for i in range(len(V)) for r in range(m)]
        if not any(M):continue
        B=moment_basis(m,d,q,V,t)
        for (u,a),c in B.solve(M):
            h=tuple(c*pow(factorial(t),-1,q)*x%q for x in a)
            diff_emit(u,[h]+[a]*(t-1),1)
        assert all(sum(R.get((i,r,z),0)*pow(z,t,q) for z in range(q))%q==0
                   for i in range(len(V)) for r in range(m))
    for i,v in enumerate(V):
        iso=isolator(v);anchor=next(j for j,x in enumerate(v) if x)
        for r in range(m):
            f0={z:R[(i,r,z)] for z in range(q) if R.get((i,r,z),0)}
            if not f0:continue
            C=decompose(f0,T,q)
            assert expand(C,q)==Counter(f0)
            u=tuple(r if j==anchor else 0 for j in range(d))
            for fs,w in C.items():
                hs=[tuple(x*pow(dot(v,b)%q,-1,q)*a%q for x in b)
                    for a,b in zip(fs,iso)]
                diff_emit(u,hs,w)
            assert all(not R.get((i,r,z),0) for z in range(q))
    assert not R
    assert project(E,m,d,q)==Counter(f)
    return E


def main():
    rng=random.Random(286)
    for q in (7,11,101):
        for _ in range(100):
            a,b=rng.randrange(q),rng.randrange(q)
            C=Counter();factor(C,(a,b),1,q);factor(C,(a*b,1),-1,q)
            assert expand(C,q)==expand(product_error(a,b,q),q)
        for T in (2,3,5):
            if T>=q:continue
            C=Counter()
            for _ in range(15):factor(C,[rng.randrange(q) for _ in range(T)],rng.randrange(-5,6),q)
            f=expand(C,q)
            E=decompose(f,T,q)
            assert expand(E,q)==f
        print('differences',q,'OK')
    for d in range(2,7):
        V=normals(d)
        for v in V:
            a=isolator(v)
            assert len(a)==2*d-1 and all(dot(v,h) for h in a)
            assert all(any(dot(w,h)==0 for h in a) for w in V if w!=v)
        print('isolators',d,len(V),'OK')
    for m,d,q in [(1,2,7),(3,2,7),(1,3,11),(7,3,11)]:
        E=Counter();w=Counter()
        for _ in range(6):
            u=tuple(rng.randrange(m) for _ in range(d));a=tuple(rng.randrange(q) for _ in range(d));c=rng.choice((-1,1))
            add(E,(u,a),c);add(w,u,c)
        f=project(E,m,d,q)
        F=fill(f,m,d,q,w)
        print('filling',m,d,q,'demand mass',sum(map(abs,f.values())),'constructed mass',sum(map(abs,F.values())),'OK')
if __name__=='__main__':main()
