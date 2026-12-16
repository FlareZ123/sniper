#!/usr/bin/env python3
"""Exact small-field regression of the projection-spectrum theorem (Agent78).
No external dependencies. All vectors are enumerated, including zero in weights.
"""
from collections import Counter, defaultdict
from itertools import product
import random


class Field:
    def __init__(self, p, mod):
        self.p, self.n, self.mod = p, len(mod), tuple(mod)
        self.R = p ** self.n
        self.ds = [self.digits(x) for x in range(self.R)]
        self.add = [[self.code([(a+b) % p for a,b in zip(x,y)])
                     for y in self.ds] for x in self.ds]
        self.neg = [self.code([(-a) % p for a in x]) for x in self.ds]
        self.mul = [[self.mult(x,y) for y in range(self.R)] for x in range(self.R)]
        self.inv = [0] + [self.power(x,self.R-2) for x in range(1,self.R)]
        assert all(self.mul[x][self.inv[x]] == 1 for x in range(1,self.R))

    def digits(self, x):
        ds=[]
        for _ in range(self.n):
            ds.append(x % self.p); x //= self.p
        return ds

    def code(self, ds):
        r=0
        for x in reversed(ds): r=r*self.p+x
        return r

    def mult(self, x, y):
        p,n=self.p,self.n
        v=[0]*(2*n-1)
        for i,a in enumerate(self.ds[x]):
            for j,b in enumerate(self.ds[y]): v[i+j]=(v[i+j]+a*b)%p
        for i in range(2*n-2,n-1,-1):
            a=v[i]
            for j,b in enumerate(self.mod): v[i-n+j]=(v[i-n+j]-a*b)%p
        return self.code(v[:n])

    def power(self, x, e):
        r=1
        while e:
            if e&1:r=self.mul[r][x]
            x=self.mul[x][x];e//=2
        return r

    def sum(self, xs):
        r=0
        for x in xs:r=self.add[r][x]
        return r

    def lin(self, x, coeff, Q):
        return self.sum(self.mul[a][self.power(x,Q**j)] for j,a in enumerate(coeff))

    def key(self, v):
        a=next(x for x in v if x)
        return tuple(self.mul[self.inv[a]][x] for x in v)


def log_exact(n,b):
    e=0
    while n>1:
        assert n%b==0,(n,b)
        n//=b;e+=1
    return e


def projection_data(F,q,m,b,k,coeff,ell):
    Q=q**m;R=F.R
    E=[x for x in range(R) if F.power(x,Q)==x]
    assert len(E)==Q
    T=[F.sum(F.power(x,Q**j) for j in range(b)) for x in range(R)]
    assert set(T)==set(E)
    L=[[F.lin(x,a,Q) for x in range(R)] for a in coeff]
    # V={(x,Lx+y):x in K^k,y in E}; pi=(Tr(ell*x),y).
    data=defaultdict(Counter)
    core=Counter()
    vert=tuple([0]*k+[1])
    cache=[]
    for x in product(range(R),repeat=k):
        t=T[F.sum(F.mul[a][v] for a,v in zip(ell,x))]
        l=F.sum(a[v] for a,v in zip(L,x))
        cache.append((x,t,l))
        for y in E:
            v=x+(F.add[l][y],)
            if not any(v):continue
            P=F.key(v)
            if t==y==0:core[P]+=1
            else:
                r=F.mul[y][F.inv[t]] if t else -1
                data[P][r]+=1
    points=set(data)|set(core)
    assert len(points)==sum(R**i for i in range(k+1))
    c={P:log_exact(core[P]+1,Q) for P in points}
    for P in points:
        ds=data[P]
        assert len(ds) in (0,1,Q+1)
        assert all(v==(Q-1)*Q**c[P] for v in ds.values())
    D=sum(Q**c[P] for P in points if len(data[P])==Q+1)
    for r in [-1]+E:
        assert sum(Q**c[P] for P in points if set(data[P])=={r})+D==Q**(b*k-1)
    assert c[vert]==0 and set(data[vert])=={-1}
    return E,cache,data,c,D


def check_h(F,q,m,b,k,E,cache,data,c,D,h):
    Q=q**m;R=F.R
    hval={z:F.lin(z,h,q) for z in E}
    weights=Counter(F.mul[hval[z]][F.inv[z]] for z in E if z)
    weights={r:log_exact(v+1,q) for r,v in weights.items()}
    actual=Counter()
    for x,t,l in cache:
        v=x+(F.add[l][hval[t]],)
        if any(v):actual[F.key(v)]+=1
    pred={}
    for P,a in c.items():
        ds=data[P]
        w=m*a
        if len(ds)==Q+1:w+=m
        elif len(ds)==1:w+=weights.get(next(iter(ds)),0)
        if w:pred[P]=q**w-1
    assert actual==pred
    s=len(weights)
    extra=sum(Q**a for P,a in c.items() if a and len(data[P])==1 and next(iter(data[P])) not in weights)
    bound=sum(R**i for i in range(k))+(s-1)*Q**(b*k-1)
    assert len(actual)==bound+(Q+1-s)*D+extra
    return int(len(actual)==bound)


def adjoint(F,Q,b,a):
    return tuple(F.power(a[(-i)%b],Q**i) for i in range(b))


def core_weights(F,Q,b,a):
    out=Counter()
    for x in range(1,F.R):
        if F.sum(F.power(x,Q**j) for j in range(b))==0:
            out[F.mul[F.lin(x,a,Q)][F.inv[x]]]+=1
    return out


def run(p,mod,q,m,b,k,count,nh,seed,exhaustive=False):
    F=Field(p,mod);Q=q**m;R=F.R;rng=random.Random(seed)
    assert R==Q**b
    E=[x for x in range(R) if F.power(x,Q)==x]
    allh=list(product(E,repeat=m))
    if exhaustive:
        assert k==1
        maps=((a,) for a in product(range(R),repeat=b))
    else:
        maps=(tuple(tuple(rng.randrange(R) for _ in range(b)) for _ in range(k)) for _ in range(count))
    cases=eq=zeroD=nonself_zeroD=maps_done=0
    for coeff in maps:
        ell=(1,)+tuple(rng.randrange(R) for _ in range(k-1))
        E2,cache,data,c,D=projection_data(F,q,m,b,k,coeff,ell)
        assert E2==E
        maps_done+=1;zeroD+=D==0
        if k==1:
            a=coeff[0];ad=adjoint(F,Q,b,a)
            left=core_weights(F,Q,b,a);right=core_weights(F,Q,b,ad)
            assert sum(abs(left[u]-right[u]) for u in set(left)|set(right))==2*(Q-1)*D
            nonself_zeroD+=D==0 and a!=ad
        for h in (allh if nh>=len(allh) else rng.sample(allh,nh)):
            eq+=check_h(F,q,m,b,k,E,cache,data,c,D,h);cases+=1
    print(f'p={p} q={q} m={m} b={b} k={k}: maps={maps_done} h-cases={cases} D=0:{zeroD} nonsymmetric-D=0:{nonself_zeroD} equality:{eq} PASS')
    return maps_done,cases


if __name__=='__main__':
    configs=[
        (2,[1,1,0,0],2,2,2,1,0,16,781,True),
        (2,[1,1,0,0,0,0],2,2,3,1,256,16,782),
        (3,[2,1,0,0],3,2,2,1,128,24,783),
        (2,[1,1,0,1,1,0,0,0],4,2,2,1,80,24,784),
        (2,[1,1,0,0],2,2,2,2,24,16,785),
        (2,[1,1,0,0],2,2,2,3,6,16,786),
    ]
    totals=[run(*config) for config in configs]
    print('TOTAL',sum(a for a,b in totals),'internal maps,',sum(b for a,b in totals),'upper graph checks PASS')
