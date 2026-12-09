#!/usr/bin/env python3
"""Exact replay of chain/hub identities and cyclotomic multiplicity witnesses.
Standard library only. Coefficients in ascending order; no numerical roots.
"""
from functools import lru_cache
from itertools import product
from math import comb


def trim(a):
    a = list(a)
    while len(a) > 1 and not a[-1]:
        a.pop()
    return a


def conv(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            c[i+j] += u*v
    return trim(c)


def divmonic(a, b):
    a, b = trim(a), trim(b)
    assert b[-1] == 1
    q = [0] * max(1, len(a)-len(b)+1)
    while len(a) >= len(b) and a != [0]:
        i, v = len(a)-len(b), a[-1]
        q[i] = v
        for j, u in enumerate(b):
            a[i+j] -= v*u
        a = trim(a)
    return trim(q), a


def F(k):
    return [comb(k, i+1) for i in range(k)]


@lru_cache(None)
def cyclo(d):
    a = F(d)
    for c in range(2, d):
        if d % c == 0:
            a, rem = divmonic(a, cyclo(c))
            assert rem == [0]
    assert all(v > 0 for v in a)
    return tuple(a)


class Ring:
    def __init__(self, mod, p=0):
        self.mod, self.p = tuple(mod), p
        assert self.mod[-1] == 1
        self.one, self.zero = (1,), (0,)

    def red(self, a):
        a = list(a)
        if self.p:
            a = [v % self.p for v in a]
        m = self.mod
        while len(a) >= len(m):
            c = a.pop()
            if c:
                i = len(a)-len(m)+1
                for j, v in enumerate(m[:-1]):
                    a[i+j] -= c*v
                    if self.p:
                        a[i+j] %= self.p
        return tuple(trim(a or [0]))

    def add(self, *args):
        a = [0]*max(map(len,args))
        for b in args:
            for i,v in enumerate(b):
                a[i] += v
        return self.red(a)

    def neg(self, a):
        return self.red([-v for v in a])

    def mul(self, *args):
        a = self.one
        for b in args:
            a = self.red(conv(a,b))
        return a

    @lru_cache(None)
    def pow(self, base, n):
        assert n >= 0
        if not n:
            return self.one
        half = self.pow(base,n//2)
        return self.mul(half,half,base) if n%2 else self.mul(half,half)

    def X(self,n):
        return self.pow((0,1),n)

    def Y(self,n):
        return self.pow((1,1),n)

    def U(self,n):
        return self.add(self.Y(n),(-1,))


def chain(R, p, q, h):
    """D, T, E for a chain and marks B[h:] (zero-indexed)."""
    t = len(p)
    assert len(q)==t and 0 <= h <= t
    sx = [0]*(t+1)
    for j in range(t-1,-1,-1):
        sx[j] = sx[j+1]+p[j]
    cuts = [R.X(sx[0])]
    qb = 0
    mixed = R.zero
    E = None
    L = R.zero
    extra = R.zero
    if h == 0:
        E = cuts[0]
    for j in range(t):
        # L sums contributions with minimum selected A-index <= j.
        if j == 0:
            L = R.U(p[j])
        else:
            L = R.add(R.mul(R.Y(p[j]+q[j-1]),L), R.mul(R.X(qb),R.U(p[j])))
        mixed = R.add(mixed,R.mul(R.X(sx[j+1]),R.U(q[j]),L))
        qb += q[j]
        cuts.append(R.X(sx[j+1]+qb))
        if j+1 == h:
            E = R.add(*cuts,mixed)
    D = R.add(*cuts,mixed)
    if h == t:
        return D,D,D
    # Reconstruct the minimum-A prefix at the marked boundary independently.
    L = R.zero
    qb = 0
    for j in range(h):
        L = R.add(R.mul(R.Y(p[j]+(q[j-1] if j else 0)),L),R.mul(R.X(qb),R.U(p[j])))
        qb += q[j]
    W = R.add(R.mul(R.Y(q[h-1] if h else 0),L),R.X(qb))
    for j in range(h,t):
        W = R.mul(W,R.Y(p[j]+(q[j-1] if j>h else 0)))
        extra = R.add(extra,R.mul(R.X(sx[j+1]),R.U(q[j]),W))
    return D,R.add(E,extra),E


def host(R, triples, r, s):
    pd,pt,pe = (R.mul(*(z[i] for z in triples)) for i in range(3))
    return R.add(R.mul(R.X(s),pd), R.mul(R.U(r),R.Y(s),pt),R.neg(R.mul(R.add(R.U(r),R.neg(R.X(r))),pe)))


def explicit_graph(p,q,h):
    n = sum(p)+sum(q)
    A=[];B=[];i=0
    for z in p:
        A.append(list(range(i,i+z)));i+=z
    for z in q:
        B.append(list(range(i,i+z)));i+=z
    edges=[(u,v) for j,a in enumerate(A) for k,b in enumerate(B) if j<=k for u in a for v in b]
    marks=sum(B[h:],[])
    return n,edges,marks


def brute(n,edges,marks=(),delete=()):
    allowed=((1<<n)-1)^sum(1<<j for j in delete)
    need=allowed^sum(1<<j for j in marks)
    N=[1<<i for i in range(n)]
    for u,v in edges:
        N[u]|=1<<v;N[v]|=1<<u
    out=[0]*(n+1)
    S=allowed
    while True:
        covered=0
        for i in range(n):
            if S>>i&1:covered|=N[i]
        if covered&need==need:out[S.bit_count()]+=1
        if not S:break
        S=(S-1)&allowed
    return tuple(trim(out))


def check_small():
    cases=0
    for t in (1,2,3):
        for v in product((1,2),repeat=2*t):
            p,q=v[:t],v[t:]
            if sum(v)>10:continue
            for h in range(t+1):
                n,edges,marks=explicit_graph(p,q,h)
                R=Ring([0]*(n+1)+[1])
                d,z,e=chain(R,p,q,h)
                assert d==brute(n,edges)
                assert z==brute(n,edges,marks)
                assert e==brute(n,edges,delete=marks)
                cases+=1
    print('direct chain D,T,E identities:',cases)
    n,edges,marks=explicit_graph((1,2),(2,1),1)
    for r,s in product((1,2),repeat=2):
        hubv=list(range(n,n+r));leaf=list(range(n+r,n+r+s))
        ed=edges+[(u,v) for u in hubv for v in marks+leaf]
        R=Ring([0]*(n+r+s+1)+[1])
        assert host(R,[chain(R,(1,2),(2,1),1)],r,s)==brute(n+r+s,ed)
    print('direct hub identities: 4')


def make_branch(H,k,prime,r,b):
    exps=[i for i,c in enumerate(H) for _ in range(c)]
    seq=exps*b
    h=len(exps)-1
    Q=k*prime*((r+len(H)+k*prime-1)//(k*prime))
    q=[Q]*(len(seq)-1)
    p=[Q-(v-u) for u,v in zip(seq,seq[1:])]
    assert min(p+q)>=r
    return p,q,h


def check_witness(k, multiplicities, r, prime=7,b=6):
    fs=F(k)
    levels=max(1,max(multiplicities.values(),default=0))
    Hs=[];target=[1]
    for j in range(1,levels+1):
        H=[1]
        for d,e in multiplicities.items():
            assert k%d==0 and d>1 and e>=0
            if e>=j:H=conv(H,cyclo(d))
        Hs.append(H);target=conv(target,H)
    # Modulus target*F(k) retains one further order at every tested factor.
    modulus=conv(target,fs)
    R=Ring(modulus,prime)
    triples=[];total=r
    for H in Hs:
        p,q,h=make_branch(H,k,prime,r,b)
        d,t,e=chain(R,p,q,h)
        total+=sum(p)+sum(q)
        for val,coef in ((d,b),(t,1),(e,1)):
            quotient,rem=divmonic(val,H)
            # Integer monic division of residues can leave multiples of prime.
            assert all(x%prime==0 for x in rem)
            S=Ring(fs,prime)
            assert S.red(quotient)==S.mul((coef,),S.X(sum(p)))
        triples.append((d,t,e))
    passes=[]
    for s in range(r,r+18*k):
        value=host(R,triples,r,s)
        quotient,rem=divmonic(value,target)
        assert all(x%prime==0 for x in rem)
        # Test gcd over F_p via all shifted irreducibles using exact Euclid.
        def gcd_mod(a,b):
            a=trim([x%prime for x in a]);b=trim([x%prime for x in b])
            while b!=[0]:
                inv=pow(b[-1],-1,prime)
                monic=[x*inv%prime for x in b]
                _,rem=divmonic(a,monic)
                a,b=b,trim([x%prime for x in rem])
            return len(a)-1
        if gcd_mod(quotient,fs)==0:
            passes.append(s)
    assert passes
    print('k, multiplicities, kappa, prime, first passing order, passing sizes:',k,multiplicities,r,prime,total+passes[0],len(passes))


if __name__=='__main__':
    check_small()
    check_witness(2,{2:3},4)
    check_witness(3,{3:2},5)
    check_witness(4,{2:0,4:2},3)
    check_witness(6,{2:2,3:0,6:1},2,11)
    check_witness(6,{2:0,3:0,6:0},7,11)
