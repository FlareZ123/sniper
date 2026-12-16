#!/usr/bin/env python3
"""Exact finite-field diagnostics for the Hermitian dual-line matching theorem.
No external dependencies. The all-parameter proof is analytic; these tests
check the actual polar-space coordinate maps, not abstract matching matrices.
Field encodings are base-p coefficient tuples modulo explicit irreducibles.
"""
from itertools import product
import random


class Field:
    def __init__(self, p, modulus, q):
        self.p, self.modulus, self.q = p, modulus, q
        self.k = len(modulus) - 1
        self.n = p ** self.k
        assert self.n == q*q and modulus[-1] == 1
        self.vals = tuple(range(self.n))
        self.digits = [tuple((a//p**i)%p for i in range(self.k)) for a in self.vals]
        self.add_table = [[self.enc([(x+y)%p for x,y in zip(self.digits[a], self.digits[b])])
                           for b in self.vals] for a in self.vals]
        self.neg_table = [self.enc([(-x)%p for x in self.digits[a]]) for a in self.vals]
        self.mul_table = [[self.mul0(a,b) for b in self.vals] for a in self.vals]
        self.inv_table = [0] + [next(b for b in self.vals if self.mul(a,b)==1)
                                for a in self.vals[1:]]
        self.bar_table = [self.pow(a,q) for a in self.vals]
        assert all(self.bar(self.bar(a)) == a for a in self.vals)
        assert sum(self.bar(a)==a for a in self.vals)==q

    def enc(self, a): return sum(x*self.p**i for i,x in enumerate(a))
    def add(self,a,b): return self.add_table[a][b]
    def neg(self,a): return self.neg_table[a]
    def sub(self,a,b): return self.add(a,self.neg(b))
    def mul(self,a,b): return self.mul_table[a][b]
    def div(self,a,b): assert b; return self.mul(a,self.inv_table[b])
    def bar(self,a): return self.bar_table[a]
    def norm(self,a): return self.mul(a,self.bar(a))
    def trace(self,a): return self.add(a,self.bar(a))
    def pow(self,a,k):
        r=1
        while k:
            if k&1: r=self.mul(r,a)
            a=self.mul(a,a); k//=2
        return r
    def mul0(self,a,b):
        p,k=self.p,self.k
        c=[0]*(2*k-1)
        for i,x in enumerate(self.digits[a]):
            for j,y in enumerate(self.digits[b]): c[i+j]=(c[i+j]+x*y)%p
        for i in range(2*k-2,k-1,-1):
            for j in range(k): c[i-k+j]=(c[i-k+j]-c[i]*self.modulus[j])%p
        return self.enc(c[:k])
    def vadd(self,a,b): return tuple(self.add(x,y) for x,y in zip(a,b))
    def vscale(self,c,a): return tuple(self.mul(c,x) for x in a)
    def h(self,a,b):
        out=0
        for i,j in [(0,2),(1,3),(2,0),(3,1),(4,4)]: out=self.add(out,self.mul(a[i],self.bar(b[j])))
        return out
    def iso(self,a,b): return self.h(a,a)==self.h(b,b)==self.h(a,b)==0
    def line(self,a,b):
        # Projective points; convenient for exact small-instance spot checks.
        def norm(v):
            return self.vscale(self.inv_table[next(x for x in v if x)],v)
        return frozenset([norm(b)]+[norm(self.vadd(a,self.vscale(t,b))) for t in self.vals])


def check(F, max_cases):
    q=F.q; add,sub,mul,div,bar,norm,tr,neg=F.add,F.sub,F.mul,F.div,F.bar,F.norm,F.trace,F.neg
    e1=(1,0,0,0,0); f2=(0,0,0,1,0)
    p0=(1,0,0,1,0)
    free=[(u,v) for u,v in product(F.vals,repeat=2) if v and add(tr(v),norm(u))==0]
    assert len(free)==q**3-1
    configs=[(B,D) for B in F.vals[1:] for D in F.vals if add(tr(mul(B,bar(D))),1)==0]
    assert len(configs)==(q*q-1)*q
    random.Random(1600+q).shuffle(configs)
    configs=configs[:max_cases]
    coord_checks=literal_edges=literal_line_checks=0
    for B,D in configs:
        p1=(0,B,neg(B),D,1)
        assert F.iso(p0,p1)
        db=div(D,B); assert tr(db)!=0
        perm={i:sub(bar(i),db) for i in F.vals}
        assert len(set(perm.values()))==q*q and all(i!=j for i,j in perm.items())
        ds={sub(i,j) for i,j in perm.items()}
        assert len(ds)==q and all(tr(d)==tr(db) for d in ds)
        invB=div(1,B)
        A=lambda d:(invB,bar(d)); C=lambda d:(neg(invB),d)
        def mapF(d,w):
            u,v=w
            return (div(neg(mul(bar(d),u)),v),div(norm(d),v))
        def invF(d,w):
            u,v=w
            return (div(neg(mul(d,u)),v),div(norm(d),v))
        # Every literal block detour, including the two removed vertices.
        for i,j in perm.items():
            d=sub(i,j); us=(i,1,0,0,0); vs=(0,0,1,neg(bar(j)),0)
            assert F.h(us,vs)==d
            px=F.vadd(p1,F.vscale(neg(sub(D,mul(bar(i),B))),p0))
            py=F.vadd(p1,F.vscale(mul(j,B),p0))
            assert px==py and F.iso(us,px) and F.iso(vs,py)
            for u,v in free:
                a=(0,1,0,v,u)
                ap=F.vadd(a,F.vscale(j,e1))
                lam=div(neg(v),bar(d))
                b=F.vadd(ap,F.vscale(lam,vs))
                bp=F.vadd(b,F.vscale(neg(1),us))
                U,V=mapF(d,(u,v)); y=(V,0,1,0,U)
                assert F.iso(e1,a) and F.iso(vs,ap) and F.iso(us,b) and F.iso(f2,y)
                assert bp==F.vadd(F.vscale(lam,y),F.vscale(bp[3],f2))
                assert invF(d,(U,V))==(u,v)
                assert (U,V) in free
                # The actual deletion condition: px=py lies on the middle
                # lines precisely when the input is the claimed hole.
                is_deleted = (py==F.vadd(F.vscale(B,ap),F.vscale(neg(B),vs)))
                assert is_deleted == ((u,v)==A(d))
                assert (mapF(d,(u,v))==C(d)) == is_deleted
                coord_checks+=1
                if not is_deleted: literal_edges+=3
                # Literal projective intersection for every small instance,
                # and a deterministic sample in the larger fields.
                if q<=3 or (i==0 and (u,v)==free[0]):
                    L0=F.line(e1,a); Rj=F.line(vs,ap)
                    Li=F.line(us,b); R0=F.line(f2,y); P=F.line(p0,p1)
                    assert all(len(X&Y)==1 for X,Y in [(L0,Rj),(Rj,Li),(Li,R0)])
                    assert not (L0&P) and not (R0&P)
                    assert bool(Rj&P)==bool(Li&P)==is_deleted
                    literal_line_checks+=1
        # Any two distinct differences have separating invariant sets.
        for d0,d1 in product(ds,repeat=2):
            if d0==d1: continue
            c=div(d0,d1)
            def selected(w):
                u,v=w
                return v==mul(bar(d0),norm(mul(B,u)))
            assert selected(A(d0)) and not selected(A(d1))
            targets=[]
            for w in free:
                T=invF(d0,mapF(d1,w))
                assert T==(mul(c,w[0]),mul(norm(c),w[1]))
                assert selected(T)==selected(w)
                d=d1 if selected(w) else d0
                assert w!=A(d)
                targets.append(mapF(d,w))
            assert set(targets)==set(free) and len(targets)==len(set(targets))
    print(f'q={q}: {len(configs)} configurations, {coord_checks} block detours, '
          f'{literal_edges} valid coordinate edges, {literal_line_checks} literal line tests PASS')
    return len(configs),coord_checks,literal_edges,literal_line_checks


if __name__=='__main__':
    # x^2+x+1, x^2+1, x^4+x+1, x^2+2, x^2+1, x^6+x+1.
    fields=[(2,[1,1,1],2,6),(3,[1,0,1],3,24),(2,[1,1,0,0,1],4,6),
            (5,[2,0,1],5,5),(7,[1,0,1],7,3),(2,[1,1,0,0,0,0,1],8,2)]
    sums=[0,0,0,0]
    for p,m,q,k in fields:
        for i,x in enumerate(check(Field(p,m,q),k)): sums[i]+=x
    print('TOTAL:',sums,'PASS')
