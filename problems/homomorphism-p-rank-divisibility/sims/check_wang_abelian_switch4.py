#!/usr/bin/env python3
"""Exact diagnostics for abelian-quotient zero-cross-cost construction.

The profile tests are abstract finite abelian profiles, not exhaustive group
homomorphism counts. The extraspecial example's symplectic count is exact.
"""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import gcd, lcm, isqrt
from random import Random
import sympy as sp


def eval_poly(P, xs, modulus):
    z = 0
    for mask, a in P.items():
        if a % modulus == 0:
            continue
        for i in range(len(xs)):
            if mask >> i & 1:
                a = a * xs[i] % modulus
        z += a
    return z % modulus


def restrict(P, i, v, modulus):
    out = defaultdict(int)
    bit = 1 << i
    for mask, a in P.items():
        out[mask & ~bit] += a * (v if mask & bit else 1)
    return {mask: a % modulus for mask, a in out.items() if a % modulus}


def nonzero_grid(P, active, p, n):
    assert any(a % p for a in P.values())
    x = [0] * n
    P = dict(P)
    for i in active:
        Q = restrict(P, i, 1, p)
        if Q:
            x[i] = 1
        else:
            x[i] = 2
            Q = restrict(P, i, 2, p)
            assert Q
        P = Q
    assert set(P) == {0}
    return x


def profile_polynomial(mods, W, f, p):
    m = lcm(*mods)
    n = 1 << ((m - 2).bit_length())
    assert n >= m - 1 and n % 2 == 0
    singles = [tuple(int(i == j) for j in range(n)) for i in range(n)]
    intervals = [tuple(int((j - i) % n < m - 1) for j in range(n))
                 for i in range(n)]
    forms = list(dict.fromkeys(singles + intervals))
    s0 = sum(v[0] for v in forms)
    rep = (1 - s0) % (p - 1)
    J = len(forms) + rep
    c = len(mods)
    nx = len(forms) * c
    nv = nx + c
    zero = (0,) * c
    index = {x:i for i,x in enumerate(W)}
    a = f[index[zero]]
    P = defaultdict(int)
    for xx in product(W, repeat=n):
        weight = f[index[xx[0]]] ** rep
        mask = 0
        for i, form in enumerate(forms):
            v = tuple(sum(form[j] * xx[j][h] for j in range(n)) % mods[h]
                      for h in range(c))
            weight *= f[index[v]]
            if not weight:
                break
            for h in range(c):
                if v[h]:
                    mask |= 1 << (i*c+h)
        if not weight:
            continue
        beta = tuple(sum((-1)**j * xx[j][h] for j in range(n)) % mods[h]
                     for h in range(c))
        for h in range(c):
            if beta[h]:
                mask |= 1 << (nx+h)
        P[mask] += weight
    assert P[0] == a**J
    xaxis = [v[0] for v in forms for _ in range(c)]
    axis0 = xaxis + [0]*c
    axis1 = xaxis + [1]*c
    assert (eval_poly(P,axis1,p)-eval_poly(P,axis0,p)) % p == (
        pow(a,J-s0-rep,p)*(sum(f)-a)) % p
    for yy in product([0,1], repeat=c):
        assert eval_poly(P,[1]*nx+list(yy),2) == 1
    return dict(P),nx,nv


def find_root(P,nx,nv,p,k):
    B = {mask:a for mask,a in P.items() if mask >> nx}
    z = nonzero_grid(B,range(nv),p,nv)
    x = z[:nx] + [0]*(nv-nx)
    old = eval_poly(P,x,p)
    for i in range(nx,nv):
        x[i] = z[i]
        new = eval_poly(P,x,p)
        if new != old:
            break
        old = new
    else:
        raise AssertionError('no activation edge')
    mod = p**(k+1)
    if old:
        x[i] = 0; a = eval_poly(P,x,mod)
        x[i] = 1; b = (eval_poly(P,x,mod)-a) % mod
        x[i] = (p**k-a)*pow(b,-1,mod) % mod
        assert x[i] % p
        assert eval_poly(P,x,mod) == p**k
        return 'activation',x,list(range(i+1))
    x[i] = 0
    active = list(range(i))
    A = {mask:a for mask,a in P.items() if mask < (1<<i)}
    y = nonzero_grid(A,active,p,nv)
    assert eval_poly(P,x,p)==0
    for j in active:
        if x[j] == y[j]:
            continue
        v = x[j]; x[j] = y[j]
        if eval_poly(P,x,p):
            x[j] = 0; a=eval_poly(P,x,mod)
            x[j] = 1; b=(eval_poly(P,x,mod)-a)%mod
            x[j] = (p**k-a)*pow(b,-1,mod)%mod
            assert x[j]%p == v%p
            assert eval_poly(P,x,mod)==p**k
            return 'grid',x,active
    raise AssertionError('no grid edge')


def CRT(a,m,b,n):
    return a+m*((b-a)*pow(m,-1,n)%n),m*n


def test_profiles(rng):
    counter=Counter()
    specs=[((3,),None,50),((3,3),None,50),((3,3,3),None,15),
           ((5,),None,40),((9,),[(0,),(3,),(6,)],8),
           ((3,9),[(0,0),(0,3),(0,6)],8)]
    for mods,sub,reps in specs:
        W=list(product(*(range(d) for d in mods))) if sub is None else sub
        zero=(0,)*len(mods)
        primes=[p for p in (3,5,7,11,13) if lcm(*mods)%p]
        for j in range(reps):
            p=rng.choice(primes); k=rng.randrange(1,5)
            while True:
                f=[rng.randrange(0,20) for _ in W]
                a=f[W.index(zero)]=rng.choice((1,5,7,11,13,17,19))
                if not a%p or sum(f)%2 or not (sum(f)-a)%p:
                    continue
                break
            P,nx,nv=profile_polynomial(mods,W,f,p)
            branch,x,active=find_root(P,nx,nv,p,k)
            mask_all=sum(1<<i for i in active)
            T={mask:c for mask,c in P.items() if not (mask & ~mask_all)}
            mod=p**(k+1)
            cross=[r for r in (3,5,7,11,13) if r!=p and a%r and lcm(*mods)%r]
            for r in cross:
                y=nonzero_grid(T,active,r,nv)
                for i in active:
                    x[i],newmod=CRT(x[i],mod,y[i],r)
                mod=newmod
                assert eval_poly(P,x,r)
            for i in active:
                x[i],newmod=CRT(x[i],mod,1,2)
            assert eval_poly(P,x,2)==1
            assert eval_poly(P,x,p**(k+1))==p**k
            assert all(eval_poly(P,x,r) for r in cross)
            counter[(mods,branch)]+=1
    return counter


class Cyclotomic:
    def __init__(self,m):
        self.m=m
        x=sp.Symbol('x')
        coeff=list(reversed([int(a) for a in sp.Poly(sp.cyclotomic_poly(m,x),x).all_coeffs()]))
        self.n=len(coeff)-1; self.coeff=coeff
    def mul(self,a,b):
        c=[0]*(2*self.n-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b): c[i+j]+=u*v
        for i in range(len(c)-1,self.n-1,-1):
            u=c[i]
            for j in range(self.n):c[i-self.n+j]-=u*self.coeff[j]
        return c[:self.n]
    def basis(self,i):return [int(j==i) for j in range(self.n)]
    def matrix(self,a):return [self.mul(a,self.basis(i)) for i in range(self.n)] # transpose okay
    def norm(self,a):return bareiss(self.matrix(a))
    def trace(self,a):return sum(row[i] for i,row in enumerate(self.matrix(a)))
    def root(self):return self.basis(1) if self.n>1 else [-self.coeff[0]]


def bareiss(A):
    A=[row[:] for row in A]; n=len(A); s=1; last=1
    for k in range(n-1):
        if not A[k][k]:
            r=next((i for i in range(k+1,n) if A[i][k]),None)
            if r is None:return 0
            A[k],A[r]=A[r],A[k]; s=-s
        pivot=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=A[i][j]*pivot-A[i][k]*A[k][j]
                assert num%last==0
                A[i][j]=num//last
            A[i][k]=0
        last=pivot
    return s*A[-1][-1]


def norm_lift(R,p,k,u,rng):
    while True:
        a=[rng.randrange(p) for _ in range(R.n)]
        if R.norm(a)%p==u%p: break
    i=next(i for i in range(R.n) if R.trace(R.basis(i))%p)
    tr=R.trace(R.basis(i))
    for j in range(1,k):
        N=R.norm(a)
        assert (u-N)%p**j==0
        t=((u-N)//p**j)*pow(N*tr,-1,p)%p
        b=R.basis(0); b[i]+=p**j*t
        a=R.mul(a,b)
        assert R.norm(a)%p**(j+1)==u%p**(j+1)
    return [v%p**k for v in a]


def test_norms(rng):
    count=0
    for m in (3,4,5,6,8,9,10,12,15,16,18):
        R=Cyclotomic(m)
        pp=[p for p in (2,3,5,7,11,13) if m%p][:3]
        for _ in range(4):
            alpha=[0]*R.n; D=1; u_total=0
            for p in pp:
                k=rng.randrange(1,4); pk=p**k
                u=rng.randrange(1,pk)
                while u%p==0:u=rng.randrange(1,pk)
                a=norm_lift(R,p,k,u,rng)
                for i in range(R.n):alpha[i],newD=CRT(alpha[i],D,a[i],pk)
                u_total,_=CRT(u_total,D,u,pk)
                D=newD
            # Impose avoidance of primes dividing the cyclotomic index.
            for p in sp.factorint(m):
                for i in range(R.n):alpha[i],newD=CRT(alpha[i],D,int(i==0),int(p))
                u_total,_=CRT(u_total,D,1,int(p));D=newD
            alpha[0]+=R.n*D
            N=R.norm(alpha)
            assert 1<N<(2*R.n*D)**R.n and N%D==u_total%D and gcd(N,D)==1
            root=R.root(); z=R.basis(0)
            for j in range(1,m):
                z=R.mul(z,root); w=z[:];w[0]-=1
                assert gcd(N,R.norm(w))==1
            count+=1
    return count


def symp(v,w):
    n=len(v)//2
    return sum(v[i]*w[n+i]-v[n+i]*w[i] for i in range(n))%3


def projective(d):
    for v in product(range(3),repeat=d):
        if any(v) and next(x for x in v if x)==1:yield v


def test_example():
    lines=list(projective(4));planes=set()
    for v,w in combinations(lines,2):
        if symp(v,w)==0:
            planes.add(frozenset(tuple((a*x+b*y)%3 for x,y in zip(v,w))
                for a,b in product(range(3),repeat=2)))
    assert len(lines)==len(planes)==40
    F2=1+len(lines)*728+len(planes)*728*726
    F1=1+len(list(projective(2)))*728
    assert F1==2913 and F2==21170241
    assert F1%971==0 and F2%31==0
    assert all(all(p%d for d in range(2,isqrt(p)+1)) for p in (7,31,971))
    assert (3**6-1)%7==0 and (2*3**9*(3**2-1)*(3**4-1)*3**6)%7
    u0=(0,0,0,1,0,0)
    types=Counter()
    for u in projective(6):
        types['parallel' if u==u0 else 'orthogonal' if symp(u,u0)==0 else 'nonorthogonal']+=1
    assert types=={'parallel':1,'orthogonal':120,'nonorthogonal':243}
    return types,F1,F2


if __name__=='__main__':
    rng=Random(4273202612094)
    profiles=test_profiles(rng)
    print('profiles',sum(profiles.values()),dict(profiles))
    print('cyclotomic norm CRT',test_norms(rng))
    print('extraspecial example',test_example())
