#!/usr/bin/env python3
"""Exact combinatorial/phase-count checks for the four-vertex construction.
The trigonometric Fourier identity and radical diagonal Gram are analytic.
Small full-matrix floating diagnostics are explicitly non-certifying.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import isqrt, sqrt, cos, sin, tau
import cmath


class Field:
    def __init__(self, p, modulus=None):
        self.p = p
        self.mod = modulus
        self.d = 1 if modulus is None else len(modulus)-1
        self.q = p**self.d
        assert all(p % k for k in range(2, isqrt(p)+1))
        if modulus is not None:
            assert modulus[-1] == 1 and self.d == 5
            # A reducible degree-five polynomial has a factor of degree <=2.
            for k in (1,2):
                for coeffs in product(range(p), repeat=k):
                    f = list(modulus); g = list(coeffs)+[1]
                    for i in range(self.d,k-1,-1):
                        t=f[i]
                        for j in range(k+1):
                            f[i-k+j]=(f[i-k+j]-t*g[j])%p
                    assert any(f[:k]), (modulus,g)
        self.chi_table = [0]+[-1]*(self.q-1)
        for x in range(1,self.q):
            self.chi_table[self.mul(x,x)] = 1
        assert self.chi_table.count(1)==(self.q-1)//2

    def digits(self,x):
        return [(x//self.p**k)%self.p for k in range(self.d)]

    def encode(self,x):
        return sum((t%self.p)*self.p**k for k,t in enumerate(x))

    def add(self,x,y):
        if self.d==1:return (x+y)%self.p
        return self.encode([a+b for a,b in zip(self.digits(x),self.digits(y))])

    def neg(self,x):
        if self.d==1:return (-x)%self.p
        return self.encode([-a for a in self.digits(x)])

    def sub(self,x,y):
        return self.add(x,self.neg(y))

    def mul(self,x,y):
        if self.d==1:return x*y%self.p
        a,b=self.digits(x),self.digits(y)
        f=[0]*(2*self.d-1)
        for i,j in product(range(self.d),repeat=2):f[i+j]+=a[i]*b[j]
        for i in range(2*self.d-2,self.d-1,-1):
            t=f[i]%self.p
            for j in range(self.d+1):f[i-self.d+j]-=t*self.mod[j]
        return self.encode(f[:self.d])

    def chi(self,x):
        return self.chi_table[x]


def one_factorization(nodes, prescribed):
    """All perfect matchings of K_h partition edges; prescribed is factor zero."""
    h=len(nodes); z=h-1
    assert h%2==0 and set(sum((list(e) for e in prescribed),[]))==set(nodes)
    factors=[[(z,k)]+[((k-t)%z,(k+t)%z) for t in range(1,h//2)] for k in range(z)]
    relabel={u:v for e,f in zip(factors[0],prescribed) for u,v in zip(e,f)}
    assert len(relabel)==h and len(set(relabel.values()))==h
    out=[[(relabel[a],relabel[b]) for a,b in f] for f in factors]
    seen=Counter(tuple(sorted((a,b))) for f in out for a,b in f)
    assert len(seen)==h*(h-1)//2 and set(seen.values())=={1}
    return out


def edge(a,b):return tuple(sorted((a,b)))


def signed(e1,e2,parity):return {edge(*e1):1,edge(*e2):parity}


def signed_perm(mat,vertices):
    out={}
    for (a,b),s in mat.items():
        assert a not in out and b not in out
        out[a]=(b,s);out[b]=(a,s)
    assert set(out)==set(vertices)
    return out


def check_anti(P,Q,vertices):
    p,q=signed_perm(P,vertices),signed_perm(Q,vertices)
    assert set(P).isdisjoint(Q)
    for v in vertices:
        a,sa=q[v]; b,sb=p[a]
        c,sc=p[v]; d,sd=q[c]
        assert b==d and sa*sb==-sc*sd


def build(F):
    q=F.q; h=(q+1)//2
    assert q%16==3 and F.chi(F.neg(1))==-1 and F.chi(F.add(1,1))==-1
    reps=[x for x in range(1,q) if x<F.neg(x)]
    assert len(reps)==h-1 and reps[0]==1
    def cat(x):
        u,s,t=F.chi(x),F.chi(F.sub(x,1)),F.chi(F.add(x,1))
        return (t-s,abs(2*u-s-t))
    categories=defaultdict(list)
    for x in reps[1:]:categories[cat(x)].append(x)
    assert set(categories)<= {(-2,2),(2,2),(0,0),(0,4)}
    assert all(len(categories[k])==(q-3)//8 for k in [(-2,2),(2,2),(0,0),(0,4)])
    prescribed=[(0,1)]
    for c,ls in sorted(categories.items()):
        assert len(ls)%2==0
        prescribed.extend(zip(ls[::2],ls[1::2]))
    factors=one_factorization([0]+reps,prescribed)
    # labels -> (path edge, [(P,Q),...])
    groups={}
    for index,factor in enumerate(factors):
        a,b=next((a,b) for a,b in factor if 0 in (a,b))
        k=b if a==0 else a; nk=F.neg(k)
        labels=[k,nk] if index else [0,k,nk]
        assert k==1 if index==0 else k!=1
        for label in labels:
            assert label not in groups
            path=edge(*[v for v in [0,k,nk] if v!=label])
            groups[label]=[path,[]]
        for x,y in factor:
            if 0 in (x,y):continue
            if index==0:
                assert cat(x)==cat(y)
                B=lambda v:2*F.chi(v)-F.chi(F.sub(v,1))-F.chi(F.add(v,1))
                if B(x)!=B(y):y=F.neg(y)
                assert B(x)==B(y)
            nx,ny=F.neg(x),F.neg(y)
            V=(x,nx,y,ny)
            M0=((x,nx),(y,ny)); M1=((x,y),(nx,ny)); M2=((x,ny),(nx,y))
            if index:
                plans=[(k,M1,M2),(nk,M2,M1)]
            else:
                plans=[(0,M0,M2),(k,M1,M0),(nk,M2,M1)]
            for label,M,N in plans:
                P,Q=signed(*M,1),signed(*N,-1)
                check_anti(P,Q,V)
                groups[label][1].append((P,Q))
    assert set(groups)==set(range(q))
    # Every edge must belong to exactly one path column or two signed columns
    # (one per family). Distinct families have exact phase-count cancellation.
    support=defaultdict(list)
    for k,(path,blocks) in groups.items():
        assert len(blocks)==(h-2)//2
        used={k,*path};assert len(used)==3
        support[path].append((k,-1,0,1))
        for i,(P,Q) in enumerate(blocks):
            verts={v for e in P for v in e}
            assert len(verts)==4 and used.isdisjoint(verts)
            used|=verts
            for j,R in enumerate((P,Q)):
                for e,s in R.items():support[e].append((k,i,j,s))
        assert len(used)==q
    assert len(support)==q*(q-1)//2
    shared=defaultdict(list)
    for e,ls in support.items():
        if len(ls)==1:
            assert ls[0][1]==-1
        else:
            assert len(ls)==2
            a,b=sorted(ls);k,i,j,s=a;l,I,J,t=b
            assert k!=l and i>=0 and I>=0
            # e_i^k/e_i^l uses one of two fixed roots; exponent determined by
            # number of + signs in the two products. Equality is exact.
            diff=sum(F.chi(F.sub(v,k))-F.chi(F.sub(v,l)) for v in e)
            assert all(v not in (k,l) for v in e)
            shared[(k,i,j,l,I,J)].append((diff,s*t))
    assert all(len(ls)==2 and ls[0][0]==ls[1][0] and ls[0][1]==-ls[1][1]
               for ls in shared.values())
    return groups


def diagonal(F):
    q=F.q
    return [[complex(sqrt(q*(q+2)) if v==k else sqrt(q)*F.chi(F.sub(v,k)),1)/(q+1)
             for k in range(q)] for v in range(q)]


def diagnostic(F,groups):
    q=F.q;h=(q+1)//2
    if q>19:return
    a,b=1/sqrt(q+1),sqrt(q/(q+1));D=diagonal(F)
    matrices=[]
    for k,(path,blocks) in groups.items():
        roots=[cmath.sqrt(D[v][k]/(1 if v==k else a)) for v in range(q)]
        for r in range(h):
            U={(v,v):D[v][k] for v in range(q)}
            def put(R,c):
                for (u,v),s in R.items(): U[u,v]=U[v,u]=1j*b*c*s*roots[u]*roots[v]
            put({path:1},(-1)**r)
            for j,(P,Q) in enumerate(blocks,1):
                put(P,cos(tau*j*r/h));put(Q,sin(tau*j*r/h))
            for u in range(q):
                for v in range(q):
                    assert abs(sum(U.get((u,w),0)*U.get((v,w),0).conjugate() for w in range(q))-(u==v))<1e-10
            for V in matrices:
                assert abs(sum(x*V.get(e,0).conjugate() for e,x in U.items()))<1e-10
            matrices.append(U)
    assert len(matrices)==q*h


def main():
    fields=[Field(p) for p in (3,19,67,83,131,163,179,211,227,307)]
    fields.append(Field(3,[1,2,0,0,0,1])) # x^5-x+1 irreducibility checked above
    for F in fields:
        G=build(F);diagnostic(F,G)
        print('PASS q=',F.q,'basis size=',F.q*(F.q+1)//2,flush=True)
    print('Exact structure and phase-count checks; full numeric diagnostics only q<=19.')

if __name__=='__main__':main()
