#!/usr/bin/env python3
"""Finite dynamic algorithms for omega in a fixed reduced affine monoid.

Input coordinates: Z^r x product of cyclic groups; atoms must generate the
monoid and span the free rational space. A positive integer grading is supplied.
A signed factorization (p,q) is supplied for each group-completion target.
No external libraries. See accompanying manuscript for reduction by units,
proof of the relation cap, and fixed-monoid complexity.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import gcd, lcm, factorial


def null_ray(columns, r):
    """Unique positive primitive integral dependence, if there is one."""
    s = len(columns)
    a = [[Fraction(columns[j][i]) for j in range(s)] for i in range(r)]
    pivots = []
    for j in range(s):
        u = next((i for i in range(len(pivots), r) if a[i][j]), None)
        if u is None:
            continue
        p = len(pivots)
        a[p], a[u] = a[u], a[p]
        v = a[p][j]
        a[p] = [x / v for x in a[p]]
        for i in range(r):
            if i != p and a[i][j]:
                c = a[i][j]
                a[i] = [x-c*y for x,y in zip(a[i], a[p])]
        pivots.append(j)
    if len(pivots) != s-1:
        return None
    t = next(j for j in range(s) if j not in pivots)
    v = [Fraction(0)]*s
    v[t] = 1
    for i,j in enumerate(pivots):
        v[j] = -a[i][t]
    if any(x <= 0 for x in v):
        return None
    d = lcm(*(x.denominator for x in v))
    vals = [int(x*d) for x in v]
    g = gcd(*vals)
    return tuple(x//g for x in vals)


class Monoid:
    def __init__(self, atoms, grading, torsion=()):
        self.a = tuple(tuple(a) for a in atoms)
        self.r = len(grading)
        self.torsion = tuple(torsion)
        self.k = len(self.a)
        self.zero = (0,)*(self.r+len(torsion))
        self.grading = tuple(grading)
        assert self.k >= self.r >= 1
        assert all(m >= 2 for m in torsion)
        assert all(len(a)==len(self.zero) for a in self.a)
        assert len(set(self.a)) == self.k
        self.weights = tuple(self.grade(a) for a in self.a)
        assert min(self.weights)>0
        self.W = max(self.weights)

    def grade(self, x):
        return sum(a*b for a,b in zip(self.grading,x[:self.r]))

    def normalize(self, x):
        return tuple(x[:self.r])+tuple(a%m for a,m in zip(x[self.r:],self.torsion))

    def add(self,x,y):
        return self.normalize(tuple(a+b for a,b in zip(x,y)))

    def sub(self,x,y):
        return self.normalize(tuple(a-b for a,b in zip(x,y)))

    def phi(self,v):
        assert len(v)==self.k
        return self.normalize(tuple(sum(c*a[i] for c,a in zip(v,self.a)) for i in range(len(self.zero))))

    def target(self,p,q):
        return self.sub(self.phi(p),self.phi(q))

    def relation_cap(self):
        """Explicit determinant bound; smaller extreme-ray bound is optional."""
        H = max(1,max(abs(x) for a in self.a for x in a[:self.r]))
        e = lcm(*self.torsion) if self.torsion else 1
        return (2*self.k-self.r)*(self.r+1)*e*factorial(self.r)*H**self.r

    def ray_cap(self):
        """Maximum left norm of torsion-scaled rays times cone dimension."""
        cols = [a[:self.r] for a in self.a]+[tuple(-x for x in a[:self.r]) for a in self.a]
        largest=0
        for s in range(1,min(self.r+1,2*self.k)+1):
            for I in combinations(range(2*self.k),s):
                v = null_ray([cols[i] for i in I],self.r)
                if v is None:
                    continue
                a,b=[0]*self.k,[0]*self.k
                for i,n in zip(I,v):
                    if i<self.k:a[i]=n
                    else:b[i-self.k]=n
                dif=self.sub(self.phi(a),self.phi(b))
                assert not any(dif[:self.r])
                order=lcm(*(m//gcd(m,c) for m,c in zip(self.torsion,dif[self.r:]))) if self.torsion else 1
                largest=max(largest,order*sum(a))
        assert largest>=1
        return (2*self.k-self.r)*largest

    def rank_one_kernel_cap(self):
        """Exact relation-generator cap for free or one free-relation monoids.

        Common coordinates split into diagonal relations. With one free
        relation, disjoint residuals are multiples of one primitive relation;
        torsion imposes exactly a multiple of its finite order.
        """
        if self.k==self.r:
            return 1
        if self.k!=self.r+1:
            raise ValueError('not a rank-zero/one free kernel')
        for s in range(2,self.k+1):
            for I in combinations(range(self.k),s):
                for signs in product((1,-1),repeat=s-1):
                    signs=(1,)+signs
                    cols=[tuple(sgn*x for x in self.a[i][:self.r]) for i,sgn in zip(I,signs)]
                    v=null_ray(cols,self.r)
                    if v is None:continue
                    a,b=[0]*self.k,[0]*self.k
                    for i,n,sgn in zip(I,v,signs):
                        (a if sgn==1 else b)[i]=n
                    dif=self.sub(self.phi(a),self.phi(b))
                    order=lcm(*(m//gcd(m,c) for m,c in zip(self.torsion,dif[self.r:]))) if self.torsion else 1
                    return max(1,order*sum(a),order*sum(b))
        raise ValueError('expected a one-dimensional free kernel')

    def membership_table(self,V):
        """Reachable monoid elements in 0 <= grade <= V, ordered by grade."""
        assert V>=0
        buckets=[set() for _ in range(V+1)]
        buckets[0].add(self.zero)
        for g in range(V+1):
            for z in buckets[g]:
                for a,w in zip(self.a,self.weights):
                    if g+w<=V:
                        buckets[g+w].add(self.add(z,a))
        ordered=[z for B in buckets for z in sorted(B)]
        return ordered,set(ordered)

    def support_classes(self,V):
        ordered,mem=self.membership_table(V)
        Y=defaultdict(list)
        for y in ordered:
            J=tuple(i for i,a in enumerate(self.a) if self.sub(y,a) not in mem)
            Y[J].append(y)
        return ordered,mem,Y

    def length_table(self,ordered,J,U):
        F={self.zero:0}
        for z in ordered:
            if self.grade(z)>U:break
            if z==self.zero:continue
            best=max((1+F[w] for i in J if (w:=self.sub(z,self.a[i])) in F),default=-1)
            if best>=0:F[z]=best
        return F

    def omega_batch(self,queries,K=None):
        """All queries are (p,q); K must be a certified relation cap if given.
        Group targets of many signs, with repeated targets allowed.
        """
        if not queries:return []
        K=self.relation_cap() if K is None else K
        targets=[self.target(p,q) for p,q in queries]
        B=[K*sum(p) for p,q in queries]
        U=self.W*max(B)
        V=max([0,U]+[self.W*b-self.grade(x) for b,x in zip(B,targets)])
        ordered,mem,Y=self.support_classes(V)
        out=[0]*len(queries)
        for J,ys in Y.items():
            F=self.length_table(ordered,J,U)
            for i,(x,b) in enumerate(zip(targets,B)):
                for y in ys:
                    z=self.add(x,y)
                    if self.grade(z)<=self.W*b:
                        v=F.get(z,-1)
                        # Each valid candidate is a genuine bullet. Thus v<=b
                        # by the theorem even though F itself need not track b.
                        if v>=0:
                            assert v<=b,('uncertified relation cap',x,v,b)
                            out[i]=max(out[i],v)
        return out

    def membership_oracle(self):
        """Independent backwards-recursive membership, no reachability table."""
        @lru_cache(None)
        def member(x):
            h=self.grade(x)
            if h<0:return False
            if h==0:return x==self.zero
            return any(member(self.sub(x,a)) for a,w in zip(self.a,self.weights) if h>=w)
        return member

    def depth_recursion(self,p,q,K):
        """Depth-truncated version of the source's bullet-map recurrence."""
        mem=self.membership_oracle()
        @lru_cache(None)
        def D(x,h):
            y=self.sub(self.zero,x)
            if mem(y):return {y:0}
            if not h:return {}
            out={}
            for a in self.a:
                for y,v in D(self.sub(x,a),h-1).items():
                    if not mem(self.sub(y,a)):
                        out[y]=max(out.get(y,-1),1+v)
            return out
        return max(D(self.target(p,q),K*sum(p)).values(),default=-1)

    def brute(self,p,q,K):
        """Independent enumeration of all vectors within the proved cap."""
        x=self.target(p,q);B=K*sum(p)
        mem=self.membership_oracle()
        if mem(self.sub(self.zero,x)):return 0
        def comps(n,left):
            if n==0:
                yield ()
            else:
                for h in range(left+1):
                    for v in comps(n-1,left-h):yield (h,)+v
        best=-1
        for u in comps(self.k,B):
            if sum(u)<=best:continue
            y=self.sub(self.phi(u),x)
            if mem(y) and all(not c or not mem(self.sub(y,a)) for c,a in zip(u,self.a)):
                best=sum(u)
        assert best>=0
        return best


def selftest():
    cases=[
        Monoid([(1,)],(1,)),
        Monoid([(2,),(3,)],(1,)),
        Monoid([(3,),(5,)],(1,)),
        Monoid([(1,0),(2,1)],(1,1)),
        Monoid([(2,0),(1,1),(0,2)],(1,1)),
        Monoid([(1,0),(0,1),(1,1)],(1,1)), # generator list test: redundant generator
        Monoid([(1,0),(1,1)],(1,),(2,)),
        Monoid([(1,0),(1,1)],(1,),(3,)),
        Monoid([(1,0,0),(0,1,0),(1,1,1)],(1,1),(2,)),
        Monoid([(2,0,0),(1,1,0),(0,2,0),(0,0,1)],(1,1,1)),
    ]
    count=0
    for M in cases:
        K=M.rank_one_kernel_cap()
        assert K<=M.ray_cap()<=M.relation_cap()
        words=[u for u in product(range(3),repeat=M.k) if sum(u)<=2]
        queries=list(product(words,repeat=2))
        fast=M.omega_batch(queries,K)
        for (p,q),f in zip(queries,fast):
            assert f==M.brute(p,q,K),(M.a,p,q,f)
            assert f==M.depth_recursion(p,q,K),(M.a,p,q,f)
        print('PASS',M.a,'torsion',M.torsion,'K',K,'queries',len(queries))
        count+=len(queries)
    # Genuine larger kernel rank, independent brute checked for tiny demands.
    M=Monoid([(1,0),(1,1),(1,2),(1,3)],(1,0))
    K=M.ray_cap()
    queries=[((0,0,0,1),(0,0,0,0)),((0,1,0,0),(1,0,0,0)),((0,0,0,1),(1,0,0,0)),((0,0,0,0),(0,0,0,1))]
    vals=M.omega_batch(queries,K)
    for (p,q),v in zip(queries,vals):assert v==M.brute(p,q,K)
    count+=len(queries)
    print('PASS higher-dimensional relation cone',K,vals)
    # Free monoid source example: an infinite backwards divisor chain has
    # nonzero omega throughout. The finite cap is independent of its depth.
    M=Monoid([(1,0),(2,1)],(1,1))
    assert M.omega_batch([((1,0),(0,n)) for n in range(201)],1)==[1]*201
    count+=201
    print('PASS infinite backward chain; finite samples=201, uniform proof in manuscript')
    print('TOTAL exact query checks',count)

if __name__=='__main__':selftest()
