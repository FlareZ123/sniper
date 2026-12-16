#!/usr/bin/env python3
"""Exact all-target omega via finite standard-monomial cells and signed DAGs.
Input: reduced finitely generated cancellative monoid in group coordinates,
with distinct atoms, positive integer grading, and full free rank.
No external libraries. See accompanying proof for preprocessing and bounds.
"""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations, product
from math import gcd, lcm


def det(A):
    n=len(A)
    if n==0:return 1
    B=[list(map(Fraction,row)) for row in A]
    out=Fraction(1)
    for i in range(n):
        p=next((j for j in range(i,n) if B[j][i]),None)
        if p is None:return 0
        if p!=i:B[i],B[p]=B[p],B[i];out=-out
        a=B[i][i];out*=a
        for j in range(i+1,n):
            c=B[j][i]/a
            if c:
                for h in range(i+1,n):B[j][h]-=c*B[i][h]
    assert out.denominator==1
    return int(out)


def comps(k,n):
    """All nonnegative k-vectors of total exactly n."""
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in comps(k-1,n-a):yield (a,)+b


def below(a,b):return all(x<=y for x,y in zip(a,b))


def add_count(a,b):return tuple(x+y for x,y in zip(a,b))


class SignedCellOmega:
    def __init__(self,atoms,grading,torsion=()):
        self.r=len(grading);self.k=len(atoms);self.tor=tuple(torsion)
        self.dim=self.r+len(self.tor);self.zero=(0,)*self.dim
        self.grade0=tuple(grading)
        self.a=tuple(self.normalize(a) for a in atoms)
        assert self.k>=self.r>=1
        assert all(len(a)==self.dim for a in self.a)
        assert all(m>=2 for m in self.tor)
        assert len(set(self.a))==self.k
        assert all(self.grade(a,self.grade0)>0 for a in self.a)
        # Full free rank is a premise of the circuit cap.
        assert any(det([[self.a[j][i] for j in I] for i in range(self.r)])
                   for I in combinations(range(self.k),self.r))
        self.K=self.circuit_cap()
        self.bullets=self.atom_ideals()
        self.C=tuple(max(a[j] for B in self.bullets for a in B) for j in range(self.k))
        assert min(self.C)>=1
        self.cells=self.build_cells()
        self.grades={key:self.separating_grade(self.generators(key)) for key in self.cells}

    def normalize(self,z):
        return tuple(z[:self.r])+tuple(x%m for x,m in zip(z[self.r:],self.tor))

    def add(self,x,y):return self.normalize(tuple(a+b for a,b in zip(x,y)))
    def neg(self,x):return self.normalize(tuple(-a for a in x))
    def sub(self,x,y):return self.add(x,self.neg(y))
    def phi(self,u):return self.normalize(tuple(sum(v*a[j] for v,a in zip(u,self.a)) for j in range(self.dim)))
    def grade(self,z,h):return sum(a*b for a,b in zip(z[:self.r],h))

    def circuit_cap(self):
        """Disjoint-support orthant cone cap using actual torsion-scaled circuits."""
        if self.k==self.r:return 1
        largest=0
        for s in range(2,min(self.k,self.r+1)+1):
            for I in combinations(range(self.k),s):
                for rows in combinations(range(self.r),s-1):
                    # Cofactors of (s-1)-by-s submatrix.
                    v=tuple((-1)**j*det([[self.a[I[l]][i] for l in range(s) if l!=j] for i in rows]) for j in range(s))
                    if not any(v):continue
                    if all(v) and all(sum(v[j]*self.a[I[j]][i] for j in range(s))==0 for i in range(self.r)):
                        g=gcd(*v);v=tuple(x//g for x in v)
                        assert min(v)<0<max(v)
                        order=1
                        for i,m in enumerate(self.tor):
                            delta=sum(v[j]*self.a[I[j]][self.r+i] for j in range(s))
                            order=lcm(order,m//gcd(m,delta))
                        largest=max(largest,order*sum(x for x in v if x>0),order*sum(-x for x in v if x<0))
                    # Any nonzero cofactor vector spans the submatrix kernel.
                    # If not a circuit of the whole matrix, no other row choice can make it one.
                    break
        assert largest>=1
        return max(1,(self.k-self.r)*largest)

    def dag(self,gens,h,U):
        """Longest path weight to each state of a positively graded signed monoid."""
        if U<0:return {}
        weights=[self.grade(a,h) for a,w in gens]
        assert all(g>0 for g in weights)
        buckets=[[] for _ in range(U+1)];buckets[0]=[self.zero]
        F={self.zero:0}
        for d in range(U+1):
            for z in buckets[d]:
                for (a,w),g in zip(gens,weights):
                    if d+g>U:continue
                    zz=self.add(z,a);val=F[z]+w
                    if zz not in F:
                        buckets[d+g].append(zz);F[zz]=val
                    elif val>F[zz]:F[zz]=val
        return F

    def atom_ideals(self):
        """Minimal factor vectors of g_i+M, enumerated with a proved finite cap."""
        W=max(self.grade(a,self.grade0) for a in self.a)
        mem=self.dag([(a,0) for a in self.a],self.grade0,W*self.K)
        B=[[] for _ in self.a]
        for n in range(1,self.K+1):
            for u in comps(self.k,n):
                z=self.phi(u)
                for i,a in enumerate(self.a):
                    if any(below(b,u) for b in B[i]):continue
                    if self.sub(z,a) in mem:B[i].append(u)
        for i in range(self.k):
            assert tuple(int(j==i) for j in range(self.k)) in B[i]
        return tuple(tuple(b) for b in B)

    def allowed(self,v):
        return tuple(i for i,B in enumerate(self.bullets) if not any(below(b,v) for b in B))

    def build_cells(self):
        """Group all disjoint clamped cells by (allowed + atoms, free - atoms).
        Equal offsets are interchangeable because the objective counts only + atoms.
        """
        out=defaultdict(set)
        for b in product(*(range(c+1) for c in self.C)):
            J=self.allowed(b);I=tuple(j for j,c in enumerate(self.C) if b[j]==c)
            assert not set(I)&set(J)
            out[(J,I)].add(self.phi(b))
        return dict(out)

    def generators(self,key):
        J,I=key
        return [(self.a[j],1) for j in J]+[(self.neg(self.a[i]),0) for i in I]

    def separating_grade(self,gens):
        if not gens:return (0,)*self.r
        # Existence follows from no nonzero nonnegative relation; no arbitrary cutoff.
        R=1
        while True:
            for h in product(range(-R,R+1),repeat=self.r):
                if max(map(abs,h))!=R:continue
                if all(self.grade(a,h)>0 for a,w in gens):return h
            R+=1

    def omega_batch(self,targets):
        """All query coordinates; None iff no bullet exists (e.g. outside q(M))."""
        X=[self.normalize(x) for x in targets];out=[None]*len(X)
        for key,offsets in self.cells.items():
            h=self.grades[key]
            U=max((self.grade(self.add(x,b),h) for x in X for b in offsets),default=-1)
            F=self.dag(self.generators(key),h,U)
            for i,x in enumerate(X):
                for b in offsets:
                    v=F.get(self.add(x,b))
                    if v is not None and (out[i] is None or v>out[i]):out[i]=v
        return out

    def brute(self,p,q):
        """Independent bounded count-vector bullet oracle, using grade membership.
        Explore every possible minimal vector (a divisible vector's descendants
        cannot be minimal). No cells, negative signed grades or weighted DAG.
        """
        x=self.sub(self.phi(p),self.phi(q));B=self.K*sum(p)
        W=max(self.grade(a,self.grade0) for a in self.a)
        mem=self.dag([(a,0) for a in self.a],self.grade0,max(0,B*W-self.grade(x,self.grade0)))
        root=(0,)*self.k;todo=deque([root]);seen={root};best=-1
        while todo:
            u=todo.popleft();y=self.sub(self.phi(u),x)
            if y in mem:
                if all(not u[i] or self.sub(y,a) not in mem for i,a in enumerate(self.a)):
                    best=max(best,sum(u))
                continue
            if sum(u)==B:continue
            for i in range(self.k):
                v=u[:i]+(u[i]+1,)+u[i+1:]
                if v not in seen:seen.add(v);todo.append(v)
        assert best>=0
        return best

    def check_cells(self):
        """Check local ideal membership and clamping for finite test vectors."""
        V=list(product(*(range(min(c+3,4)) for c in self.C)))
        V+=list(product(*((0,c,c+2) for c in self.C)))
        U=max(self.grade(self.phi(v),self.grade0) for v in V)
        mem=self.dag([(a,0) for a in self.a],self.grade0,U)
        for v in V:
            b=tuple(min(x,c) for x,c in zip(v,self.C))
            I=tuple(j for j,c in enumerate(self.C) if b[j]==c)
            J=tuple(j for j,a in enumerate(self.a) if self.sub(self.phi(v),a) not in mem)
            assert J==self.allowed(b)
            assert self.phi(b) in self.cells[(J,I)]
        return len(V)


def main():
    cases=[
        ([(1,)],(1,),()),
        ([(2,),(3,)],(1,),()),
        ([(3,),(5,)],(1,),()),
        ([(1,0),(2,1)],(1,1),()),
        ([(2,0),(1,1),(0,2)],(1,1),()),
        ([(1,0),(1,1),(1,2),(1,3)],(1,0),()),
        ([(1,-1),(1,0),(1,1)],(1,0),()),
        ([(1,0),(1,1)],(1,),(2,)),
        ([(1,0),(1,1)],(1,),(3,)),
        ([(1,0,0),(1,0,1),(0,1,1)],(1,1),(2,)),
        ([(1,0,0),(0,1,0),(1,1,1)],(1,1),(2,)),
        ([(2,0,0),(1,1,0),(0,2,0),(0,0,1)],(1,1,1),()),
        ([(1,0,0),(0,1,0),(0,0,1),(1,1,1)],(1,1,1),()),
        ([(1,-1,0),(1,0,1),(1,1,0),(1,0,-1)],(1,0,0),()),
        ([(4,),(6,),(9,)],(1,),()),
    ]
    count=0;cells=0
    for atoms,grading,torsion in cases:
        M=SignedCellOmega(atoms,grading,torsion)
        # The K=3 rank-three example includes a redundant generator; it tests
        # the generator-list invariant, not the original atomic omega.
        words=[u for n in range(3) for u in comps(M.k,n)]
        Q={}
        for p,q in product(words,repeat=2):
            x=M.sub(M.phi(p),M.phi(q))
            if x not in Q or sum(p)<sum(Q[x][0]):Q[x]=p,q
        xs=sorted(Q);actual=M.omega_batch(xs)
        expected=[M.brute(*Q[x]) for x in xs]
        assert actual==expected,(atoms,torsion,[(x,a,b) for x,a,b in zip(xs,actual,expected) if a!=b])
        n=M.check_cells();count+=len(xs);cells+=n
        print('PASS',atoms,'tor',torsion,'K',M.K,'C',M.C,'patterns',len(M.cells),'offsets',sum(map(len,M.cells.values())),'queries',len(xs),'cell checks',n,flush=True)
    # Exhaustive small coordinate boxes with explicit signed representations.
    box_cases=[
        (SignedCellOmega([(1,0),(2,1)],(1,1)),2,lambda x:(x[0]-2*x[1],x[1])),
        (SignedCellOmega([(1,-1),(1,0),(1,1)],(1,0)),2,lambda x:(0,x[0]-x[1],x[1])),
        (SignedCellOmega([(1,0,0),(0,1,0),(1,1,1)],(1,1),(2,)),2,lambda x:(x[0]-x[2],x[1]-x[2],x[2])),
    ]
    for M,N,rep in box_cases:
        X=list(product(*( [range(-N,N+1)]*M.r+[range(m) for m in M.tor])))
        expected=[]
        for x in X:
            v=rep(x);assert M.phi(v)==x
            expected.append(M.brute(tuple(max(0,a) for a in v),tuple(max(0,-a) for a in v)))
        assert M.omega_batch(X)==expected
        count+=len(X)
        print('PASS full coordinate box',M.a,'N',N,'queries',len(X))
    M=SignedCellOmega([(1,0),(2,1)],(1,1))
    xs=[M.phi((1,-j)) for j in range(201)]
    assert M.omega_batch(xs)==[1]*201;count+=len(xs)
    print('PASS infinite backward chain; total query comparisons',count,'total cell checks',cells)

if __name__=='__main__':main()
