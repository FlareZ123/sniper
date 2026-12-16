#!/usr/bin/env python3
"""Exact local checks of multi-quadratic fiber, restricted merge and rank-one support.
No external dependencies. Analytic proof, not empirical extrapolation.
"""
from collections import defaultdict
from itertools import combinations, product
from random import Random
from math import cos, pi

class Field:
    def __init__(self, p, modulus=()):
        self.p=p; self.mod=tuple(modulus); self.f=len(modulus) or 1; self.q=p**self.f
        self.digits=[tuple((x//p**i)%p for i in range(self.f)) for x in range(self.q)]
        self.add_table=[[self.encode((a+b)%p for a,b in zip(x,y)) for y in self.digits] for x in self.digits]
        self.mul_table=[[self._mul(x,y) for y in self.digits] for x in self.digits]
        self.neg_table=[self.encode((-a)%p for a in x) for x in self.digits]
        self.inv_table=[0]+[next(j for j in range(1,self.q) if self.mul_table[i][j]==1) for i in range(1,self.q)]
    def encode(self,x): return sum(a*self.p**i for i,a in enumerate(x))
    def _mul(self,a,b):
        p=self.p; f=self.f
        z=[0]*(2*f-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): z[i+j]=(z[i+j]+x*y)%p
        for k in range(2*f-2,f-1,-1):
            for j,c in enumerate(self.mod): z[k-f+j]=(z[k-f+j]-z[k]*c)%p
        return self.encode(z[:f])
    def add(self,a,b): return self.add_table[a][b]
    def neg(self,a): return self.neg_table[a]
    def sub(self,a,b): return self.add(a,self.neg(b))
    def mul(self,a,b): return self.mul_table[a][b]
    def inv(self,a): return self.inv_table[a]
    def prod(self, xs):
        x=1
        for a in xs:x=self.mul(x,a)
        return x
    def phi(self,a,weights): return sum(x*y for x,y in zip(self.digits[a],weights))%self.p


def rank(vectors,F):
    basis={}
    for v in vectors:
        v=list(v)
        for j,b in sorted(basis.items()):
            if v[j]:v=[F.sub(x,F.mul(v[j],y)) for x,y in zip(v,b)]
        for j,a in enumerate(v):
            if a:
                basis[j]=tuple(F.mul(x,F.inv(a)) for x in v);break
    return len(basis)


def paths(F,delta,k):
    out={1:()}
    for _ in range(k):
        out={F.mul(a,b):v+(b,) for a,v in out.items() for b in delta}
    return out


def merge(n,k,C,i,j,F,lam=1):
    # substitution x_j=-lam^{-1} x_i; represent by missing-column sets
    allvars=set(range(n)); rem=allvars-{j}; out=defaultdict(int)
    for J,c in C.items():
        A=allvars-set(J)
        if i in A and j in A:continue
        if j in A:
            A=(A-{j})|{i};c=F.neg(F.mul(F.inv(lam),c))
        H=tuple(sorted(rem-A));assert len(H)==k
        out[H]=F.add(out[H],c)
    return out


def uniform_fiber(n,d,C,F):
    k=d-1; J=next((J for J,c in C.items() if c),None)
    if J is None:return 0
    hs=list(combinations(range(n),k)); V=[]
    for i in range(n):V.append(tuple(0 if i in H else C.get(tuple(sorted(H+(i,))),0) for H in hs))
    c=C[J]; s=rank(V,F); assert s>=d
    groups=defaultdict(set)
    for i,v in enumerate(V):
        aa=[]
        for j in J:
            H=tuple(x for x in J if x!=j)
            aa.append(0 if i in H else F.mul(C.get(tuple(sorted(H+(i,))),0),F.inv(c)))
        z=list(v)
        for a,j in zip(aa,J): z=[F.sub(x,F.mul(a,y)) for x,y in zip(z,V[j])]
        groups[tuple(z)].add(tuple(aa))
    L=1+d*(F.q-1)
    for grp in groups.values():
        prodsets={tuple(F.mul(a[i],a[j]) for i,j in combinations(range(d),2)) for a in grp}
        assert len(prodsets)==1 and len(grp)<=L
    distinct=len(set(V)); assert distinct<=L*F.q**(s-d)
    # Scaled collisions, with a diagonal zero correction.
    Dcount=sum(1 for a in V for b in V for lam in range(1,F.q) if a==tuple(F.mul(lam,x) for x in b))
    assert F.q**d*n*n*(F.q-1) <= L*F.q**s*Dcount
    return distinct


def trace_case(n,d,C,S,F,P,delta,weights):
    k=d-1; S=tuple(sorted(S)); ph=lambda a:F.phi(a,weights)
    test=list(product(combinations(S,k),paths(F,delta,k)))
    allJ=list(combinations(S,d)); witness=None
    for J in allJ:
        for a,factors in paths(F,delta,d).items():
            if ph(F.mul(C.get(J,0),a)):
                witness=(J,list(factors));break
        if witness:break
    V={w:{i:tuple(0 if i in H else ph(F.prod((C.get(tuple(sorted(H+(i,))),0),w,a))) for H,a in test) for i in S} for w in delta}
    if witness is None:
        assert not any(any(v) for vs in V.values() for v in vs.values())
    else:
        J,ws=witness; target=max(2,(d+len(delta)-1)//len(delta));w=max(delta,key=ws.count)
        if ws.count(w)<target:
            assert target==2
            z=F.prod(ws[2:]); w=next(w for w in delta if ph(F.prod((C[J],z,w,w))))
            ws[:2]=[w,w]
        I=tuple(j for j,a in zip(J,ws) if a==w)[:target];assert len(I)==target
        scalar=F.prod(ws);a=ph(F.mul(C[J],scalar)); assert a
        inv=pow(a,-1,F.p);vs=V[w]; s=rank(list(vs.values()),P);assert s>=target
        groups=defaultdict(set)
        for i,v in vs.items():
            aa=[]
            for j in I:
                H=tuple(x for x in J if x!=j)
                aa.append(0 if i in H else ph(F.mul(C.get(tuple(sorted(H+(i,))),0),scalar))*inv%F.p)
            z=list(v)
            for x,j in zip(aa,I):z=[(u-x*t)%F.p for u,t in zip(z,vs[j])]
            groups[tuple(z)].add(tuple(aa))
        for grp in groups.values():
            assert len({tuple(a[i]*a[j]%F.p for i,j in combinations(range(target),2)) for a in grp})==1
            assert len(grp)<=1+target*(F.p-1)
        assert len(set(vs.values()))<=(1+target*(F.p-1))*F.p**(s-target)
    checked=0
    for i,j in combinations(S,2):
        for lam in range(1,F.p):
            Cp=merge(n,k,C,i,j,F,lam)
            Sp=tuple(x for x in S if x!=j)
            for w in delta:
                for H,b in product(combinations(Sp,k),paths(F,delta,k)):
                    old=(0 if i in H else ph(F.prod((C.get(tuple(sorted(H+(i,))),0),w,b))))
                    old-=(0 if j in H else lam*ph(F.prod((C.get(tuple(sorted(H+(j,))),0),w,b))))
                    new=ph(F.prod((Cp.get(H,0),w,b)))
                    assert (old+lam*new)%F.p==0
                    checked+=1
    return checked,bool(witness)


def permanent(A,F):
    n=len(A); D={0:1}
    for row in A:
        E=defaultdict(int)
        for mask,a in D.items():
            for j,b in enumerate(row):
                if mask>>j&1==0:E[mask|1<<j]=F.add(E[mask|1<<j],F.mul(a,b))
        D=E
    return D.get((1<<n)-1,0)


def robust_core_test(rng,p,s,m,L):
    P=Field(p); V=[tuple(rng.randrange(p) for _ in range(s)) for _ in range(m)]
    # Work in ambient vector coordinates, reducing to an independent basis by
    # enumerating the actual span; small dimensions only.
    def span(vs):
        B={(0,)*s}
        for v in vs:
            if v not in B:B={tuple((a+z*b)%p for a,b in zip(u,v)) for u in B for z in range(p)}
        return B
    Q=span(V); old_rank=rank(V,P); I=list(range(m))
    while True:
        U=span([V[i] for i in I]); rare=None
        for a in product(range(p),repeat=s):
            if not any(sum(x*y for x,y in zip(a,u))%p for u in U):continue
            hit=[i for i in I if sum(x*y for x,y in zip(a,V[i]))%p]
            if len(hit)<L:rare=set(hit);break
        if rare is None:break
        assert rare;I=[i for i in I if i not in rare]
    r=rank([V[i] for i in I],P);d0=old_rank-r
    assert m-len(I)<=d0*(L-1)
    # Exact rational probabilities for independent Bernoulli(0.3) inputs.
    D={(0,)*s:1}
    for v in V:
        E=defaultdict(int)
        for z,a in D.items():
            E[z]+=7*a;E[tuple((x+y)%p for x,y in zip(z,v))]+=3*a
        D=E
    eta=.4+.6*cos(pi/p)
    bound=.7**d0*p**(-r)*(1+(p**r-1)*eta**L)
    assert max(D.values())/10**m<=bound+1e-12


def main():
    rng=Random(151864); uniform=sharp=trace=visible=merges=support=core=0
    for F in [Field(3),Field(5),Field(7),Field(3,(1,0)),Field(3,(2,2,0))]:
        for _ in range(65):
            n=rng.randrange(3,10);d=rng.randrange(2,n+1)
            C={J:rng.randrange(F.q) for J in combinations(range(n),d)}
            uniform_fiber(n,d,C,F);uniform+=1
        for d in (2,3,4):
            # Extremal homogeneous tensor with all axis multiples and zero.
            n=d*(F.q-1)+1; C={}
            # Use explicit quotient columns instead of large complement table.
            V=[tuple(a if j==i else 0 for j in range(d)) for i in range(d) for a in range(1,F.q)]+[(0,)*d]
            assert len(set(V))==1+d*(F.q-1) and rank(V,F)==d;sharp+=1
    for F in [Field(3),Field(5),Field(3,(1,0)),Field(3,(2,2,0))]:
        P=Field(F.p)
        for _ in range(55):
            n=rng.randrange(3,8);d=rng.randrange(2,n+1);m=rng.randrange(d,n+1)
            S=rng.sample(range(n),m);C={J:rng.randrange(F.q) if rng.random()<.8 else 0 for J in combinations(range(n),d)}
            supp={0,1}
            if F.f>1 and rng.randrange(2):supp.add(rng.randrange(1,F.q))
            delta=sorted({F.sub(a,b) for a in supp for b in supp if a!=b})
            weights=tuple(rng.randrange(F.p) for _ in range(F.f))
            if not any(weights):weights=(1,)+(0,)*(F.f-1)
            z,v=trace_case(n,d,C,S,F,P,delta,weights);merges+=z;visible+=v;trace+=1
    F=Field(3,(2,1,0,0));t=3
    for _ in range(300):
        n=rng.randrange(1,8);a=[rng.randrange(3) for _ in range(n)];b=[rng.randrange(3) for _ in range(n)]
        A=[[F.add(rng.randrange(3),F.prod((t,i,j))) for j in b] for i in a]
        ell=min(2,sum(x!=0 for x in a),sum(x!=0 for x in b));powt=[1]
        for i in range(ell):powt.append(F.mul(powt[-1],t))
        V={0}
        for u in powt:V={F.add(v,F.mul(x,u)) for v in V for x in range(3)}
        assert permanent(A,F) in V;support+=1
    for _ in range(160):
        p=rng.choice((3,5));s=rng.randrange(1,5);m=rng.randrange(4,45);L=rng.randrange(1,9)
        robust_core_test(rng,p,s,m,L);core+=1
    print(f'PASS uniform fibers={uniform}; sharp axis configurations={sharp}; trace tensors={trace} ({visible} visible); scaled merge identities={merges}; rank-one support={support}; robust-core exact laws={core}')
if __name__=='__main__':main()
