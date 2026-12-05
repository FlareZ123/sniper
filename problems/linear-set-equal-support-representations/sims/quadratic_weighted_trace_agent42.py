#!/usr/bin/env python3
"""Exact diagnostics for weighted quadratic trace example, q=p^h, n=2d.
No external dependencies. Field arithmetic by polynomial reduction, then logs.
Degree six: all binary a and deterministic samples q=3,4,5.
Also tests projective/fibre formulas, permanent identity and exhaustive GF(64) products.
"""
from collections import Counter
import random
from math import gcd as igcd
from functools import lru_cache


def prime_factors(n):
    out=[]; d=2
    while d*d<=n:
        if n%d==0:
            out.append(d)
            while n%d==0: n//=d
        d+=1
    if n>1:out.append(n)
    return out


def trim(a):
    while a and not a[-1]: a.pop()
    return a


def rem(a,b,p):
    a=trim(a[:]); bi=pow(b[-1],-1,p)
    while len(a)>=len(b):
        c=a[-1]*bi%p; j=len(a)-len(b)
        for i,v in enumerate(b): a[i+j]=(a[i+j]-c*v)%p
        trim(a)
    return a


def gcd(a,b,p):
    while b:a,b=b,rem(a,b,p)
    return a


class Field:
    def __init__(self,p,m):
        self.p=p;self.m=m;self.s=p**m
        self.digits=[tuple(x//p**i%p for i in range(m)) for x in range(self.s)]
        self.powers=[p**i for i in range(m)]
        for k in range(1,self.s):
            if k%p==0: continue
            self.pol=list(self.digits[k])+[1]
            # Rabin irreducibility criterion, x^(p^m)=x and gcd conditions.
            if self.poly_pow(p,p**m)!=p: continue
            if any(len(gcd(self.pol,trim(list(self.digits[self.sub(self.poly_pow(p,p**(m//r)),p)])),p))!=1 for r in prime_factors(m)):continue
            break
        else:raise AssertionError('no irreducible polynomial')
        for g in range(2,self.s):
            if all(self.poly_pow(g,(self.s-1)//r)!=1 for r in prime_factors(self.s-1)):
                self.generator=g;break
        else:raise AssertionError('no generator')
        self.exp=[];self.log=[-1]*self.s;x=1
        for i in range(self.s-1):
            assert self.log[x]<0
            self.log[x]=i;self.exp.append(x);x=self.poly_mul(x,g)
        assert x==1
        self.exp*=2
        self.neg=[sum((-v%p)*w for v,w in zip(d,self.powers)) for d in self.digits]
    def add(self,a,b):
        if self.p==2:return a^b
        return sum(((x+y)%self.p)*w for x,y,w in zip(self.digits[a],self.digits[b],self.powers))
    def sub(self,a,b):
        if self.p==2:return a^b
        return sum(((x-y)%self.p)*w for x,y,w in zip(self.digits[a],self.digits[b],self.powers))
    def poly_mul(self,a,b):
        p,m=self.p,self.m
        c=[0]*(2*m-1)
        for i,x in enumerate(self.digits[a]):
            if x:
                for j,y in enumerate(self.digits[b]): c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*m-2,m-1,-1):
            x=c[i]
            if x:
                for j in range(m):c[i-m+j]=(c[i-m+j]-x*self.pol[j])%p
        return sum(c[i]*self.powers[i] for i in range(m))
    def poly_pow(self,a,e):
        b=1
        while e:
            if e&1:b=self.poly_mul(a,b)
            a=self.poly_mul(a,a);e>>=1
        return b
    def mul(self,a,b):
        return self.exp[self.log[a]+self.log[b]] if a and b else 0
    def pow(self,a,e):
        if e==0:return 1
        return self.exp[(self.log[a]*e)%(self.s-1)] if a else 0
    def div(self,a,b):
        assert b
        return self.exp[(self.log[a]-self.log[b])%(self.s-1)] if a else 0


def check(p,h):
    q=p**h;Q=q**3;F=Field(p,6*h);N=F.s
    E=[x for x in range(N) if F.pow(x,Q)==x]
    E2=[x for x in range(N) if F.pow(x,q*q)==x]
    sigma=[F.pow(x,Q) for x in range(N)]
    T=[F.add(x,sigma[x]) for x in range(N)]
    H=[x for x in range(N) if T[x]==0]
    Tq=[F.pow(t,q) for t in T];Tq2=[F.pow(t,q*q) for t in T]
    assert len(E)==Q==len(H) and len(E2)==q*q
    e_set=set(E)
    aa=[x for x in range(N) if x not in e_set]
    if q!=2: aa=random.Random(4206+q).sample(aa,12)
    expected={q-1:(Q-1)**2//(q-1),Q-1:2}
    core2sizes=Counter()
    for a in aa:
        ap=sigma[a]
        fs=[F.add(F.mul(a,x),t) for x,t in zip(sigma,Tq)]
        gs=[F.add(F.mul(ap,x),t) for x,t in zip(sigma,Tq)]
        adj=[F.add(F.mul(ap,x),t) for x,t in zip(sigma,Tq2)]
        slopes=[Counter(F.div(v[x],x) for x in range(1,N)) for v in (fs,gs)]
        assert slopes[0]==slopes[1]
        assert Counter(slopes[0].values())==expected
        assert {u for u,c in slopes[0].items() if c==Q-1}=={F.neg[a],F.neg[ap]}
        # Scalar comparisons on an F_p-basis.
        basis=[p**i for i in range(6*h)]
        for v in (fs,adj):
            assert all(any(F.mul(lam,v[x])!=gs[F.mul(lam,x)] for x in basis) for lam in range(1,N))
        e2=next(x for x in E2 if F.pow(x,q)!=x)
        for v in (fs,gs):
            C2=[x for x in range(N) if v[F.mul(e2,x)]==F.mul(e2,v[x])]
            assert len(C2) in (1,q*q)
            core2sizes[len(C2)]+=1
        # All scalar matching for the common-projection F_(q^3)-cores reduces to lambda in E.
        e3=next(x for x in E if F.pow(x,q)!=x)
        for v in (fs,gs):
            assert [x for x in range(N) if v[F.mul(e3,x)]==F.mul(e3,v[x])]==H
        assert all(any(F.mul(lam,fs[x])!=gs[F.mul(lam,x)] for x in H if x) for lam in E if lam)
    print(f'q={q}; field modulus coefficients {F.pol}; primitive={F.generator}; a cases={len(aa)}; supports={sum(expected.values())}; nonzero fiber counts={expected}; d2-core sizes={dict(core2sizes)}; PASS')


def scalar_signature(F,M):
    return min(tuple(sorted(F.div(x,y) for x in M)) for y in M if y)


def semilinear_signature(F,M):
    return min(scalar_signature(F,[F.pow(x,F.p**j) for x in M]) for j in range(F.m))


def rotations_signature(A,L):
    # Translation orbits of a finite cyclic subset: cyclic gap word.
    v=sorted(A); gap=[b-a for a,b in zip(v,v[1:])]+[v[0]+L-v[-1]]
    return min(tuple(gap[i:]+gap[:i]) for i in range(len(gap)))


def projective_signature(A,L):
    return min(rotations_signature(A,L),rotations_signature({-x%L for x in A},L))


def semiprojective_signature(A,L,p,degree):
    return min(projective_signature({x*pow(p,j,L)%L for x in A},L) for j in range(degree))


def check_family_and_projective(p,h,d):
    q=p**h;Q=q**d;F=Field(p,2*d*h);N=F.s
    E=[x for x in range(N) if F.pow(x,Q)==x];Es=set(E)
    normone=[x for x in E if x and F.pow(x,(Q-1)//(q-1))==1]
    L=2*d*h;M=(Q+1)*(q-1);m=len(normone);units=[s for s in range(1,d) if igcd(s,d)==1]
    params=[j for j in range(M) if j%(Q+1)!=0]
    PG={};PS={};n_stab=0
    for j in params:
        a=F.exp[j];assert a not in Es
        A={F.log[F.add(a,t)]%(Q+1) for t in normone}
        assert len(A)==m
        key=min(j*k%M for k in (1,-1,Q,-Q));sig=projective_signature(A,Q+1)
        PG.setdefault(key,set()).add(sig)
        key2=min(j*sgn*pow(p,i,M)%M for i in range(L) for sgn in (1,-1));sig2=semiprojective_signature(A,Q+1,p,L)
        PS.setdefault(key2,set()).add(sig2)
        # All actual support stabilizers, reduced by E^*.
        o=M//igcd(M,j);ell=next(i for i in range(1,L+1) if pow(p,i,o)==1)
        delta=any(pow(p,i,o)==o-1 for i in range(L))
        n_pgl=sum({(sgn*x+c)%(Q+1) for x in A}==A for sgn in (1,-1) for c in range(Q+1))
        assert n_pgl==1+int(Q%o in (1,o-1))
        n_pgammal=sum({(sgn*pow(p,i,Q+1)*x+c)%(Q+1) for x in A}==A for i in range(L) for sgn in (1,-1) for c in range(Q+1))
        assert n_pgammal==2*(L//ell)*(1+delta);n_stab+=1
    assert all(len(s)==1 for s in PG.values()) and len({next(iter(s)) for s in PG.values()})==len(PG)
    assert all(len(s)==1 for s in PS.values()) and len({next(iter(s)) for s in PS.values()})==len(PS)
    pgcount=q*Q//4 if q%2==0 else (q*Q-1)//4 if d%2 else (q*Q+q-2)//4
    pscount=sum(igcd(M,p**j-1)-igcd(q-1,p**j-1)+igcd(M,p**j+1)-igcd(q-1,p**j+1) for j in range(L))//(2*L)
    assert len(PG)==pgcount and len(PS)==pscount
    # Verify all external steps and two internal orientations directly.
    testj=params if len(params)<=16 else random.Random(4200+q+d).sample(params,16)
    T=[F.add(x,F.pow(x,Q)) for x in range(N)];sigma=[F.pow(x,Q) for x in range(N)]
    expected={q-1:(Q-1)**2//(q-1),Q-1:2}
    for j in testj:
        a=F.exp[j];ap=F.pow(a,Q);o=M//igcd(M,j)
        S=None;GL=set();Gamma=set()
        for s in units:
            for b in (a,ap):
                V=[F.add(F.mul(b,sigma[x]),F.pow(T[x],q**s)) for x in range(N)]
                W=Counter(F.div(V[x],x) for x in range(1,N))
                assert Counter(W.values())==expected
                assert {u for u,c in W.items() if c==Q-1}=={F.neg[a],F.neg[ap]}
                if S is None:S=W
                else:assert W==S
                scatter=[F.add(F.mul(b,t),F.pow(t,q**s)) for t in E]
                GL.add(scalar_signature(F,scatter))
                Gamma.add(semilinear_signature(F,scatter))
        assert len(GL)==len(units)*(1 if Q%o in (1,o-1) else 2)
        assert len(Gamma)==len(units)//(2 if any(pow(p,i,o)==o-1 for i in range(L)) else 1)
    print(f'q={q},d={d}: PGL support orbits={pgcount}; PΓL support orbits={pscount}; {n_stab} parameter/stabilizer tests; {len(testj)*2*len(units)} full slope and factor signatures PASS')


def permanent(F,A):
    k=len(A)
    @lru_cache(None)
    def dp(mask):
        i=mask.bit_count()
        if i==k:return 1
        v=0
        for j in range(k):
            if not (mask>>j&1):v=F.add(v,F.mul(A[i][j],dp(mask|(1<<j))))
        return v
    return dp(0)


def check_permanent_identity(p,h):
    q=p**h;n=6;F=Field(p,n*h);rng=random.Random(420042+q);count=0
    for _ in range(4):
        c=[rng.randrange(F.s) for i in range(n)]
        S=set()
        for x in range(1,F.s):
            v=0
            for i,b in enumerate(c):v=F.add(v,F.mul(b,F.pow(x,q**i-1)))
            S.add(v)
        D=[[F.pow(c[(j-i)%n],q**i) for j in range(n)] for i in range(n)]
        for mask in range(1,1<<n):
            I=[i for i in range(n) if mask>>i&1];k=sum(q**i for i in I)
            v=0
            for x in S:v=F.add(v,F.pow(x,k))
            assert permanent(F,[[D[i][j] for j in I] for i in I])==v
            count+=1
    print(f'q={q}: {count} literal support-power-sum/principal-permanent identities PASS')


def binary_spaces(n,k):
    # All reduced row-echelon binary k-spaces, no duplicate generation.
    from itertools import combinations
    for piv in combinations(range(n),k):
        free=[(i,j) for i,r in enumerate(piv) for j in range(r+1,n) if j not in piv]
        for mask in range(1<<len(free)):
            basis=[1<<r for r in piv]
            for t,(i,j) in enumerate(free):
                if mask>>t&1:basis[i]^=1<<j
            span=[0]
            for v in basis:span += [x^v for x in span]
            yield span


def exhaustive_binary_d3():
    # Every rank-6 defining space with two weight-3 axes is a product of
    # 3-spaces. Enumerate products modulo common scalar using log bitsets.
    F=Field(2,6);L=F.s-1;mask=(1<<L)-1
    def rot(x,k):
        k%=L;return ((x<<k)|(x>>(L-k)))&mask if k else x
    def bitset(V):return sum(1<<F.log[x] for x in V if x)
    allV={bitset(V) for V in binary_spaces(6,3)};assert len(allV)==1395
    reps={min(rot(x,k) for k in range(L)) for x in allV}
    groups=Counter();both_scattered=Counter();prod_count=0
    E=bitset([x for x in range(F.s) if F.pow(x,8)==x])
    Eclass=min(rot(E,k) for k in range(L))
    for u in reps:
        stab=[k for k in range(L) if rot(u,k)==u]
        for v in allV:
            if v!=min(rot(v,k) for k in stab):continue
            ratio=0
            for i in range(L):
                if v>>i&1:ratio|=rot(u,-i)
            if ratio.bit_count()!=49:continue
            groups[ratio]+=1;prod_count+=1
            if u!=Eclass and min(rot(v,k) for k in range(L))!=Eclass:
                both_scattered[ratio]+=1
    targets=set()
    for a in range(1,F.s):
        if F.pow(a,8)==a:continue
        R=bitset([F.mul(F.add(a,t),e) for t in range(1,F.s) if F.pow(t,8)==t for e in range(1,F.s) if F.pow(e,8)==e])
        # bitset expects unique entries; the list above has no duplicates since a outside E.
        targets.add(R);assert groups[R]==4 and not both_scattered[R]
    print(f'GF(64): {len(allV)} 3-spaces, {len(reps)} scalar orbits, {prod_count} two-heavy product scalar classes, {len(groups)} ratio supports, fibre histogram={dict(sorted(Counter(groups.values()).items()))}; {len(targets)} weighted targets all exactly 4 scalar classes PASS; both-nonfield product supports={len(both_scattered)}')


if __name__=='__main__':
    for p,h in ((2,1),(3,1),(2,2),(5,1)):
        check(p,h)
    for p,h,d in ((2,1,3),(2,1,4),(2,1,5),(2,1,6),(3,1,3),(3,1,4),(2,2,3)):
        check_family_and_projective(p,h,d)
    for p,h in ((2,1),(3,1),(2,2)):
        check_permanent_identity(p,h)
    exhaustive_binary_d3()
