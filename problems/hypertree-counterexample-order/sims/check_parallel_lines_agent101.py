#!/usr/bin/env python3
"""Literal exact endpoint constructions: no external packages."""
from itertools import combinations

class Field:
    def __init__(self, p, f):
        # f is lower coefficients of a monic irreducible polynomial.
        self.p, self.f, self.d, self.q = p, tuple(f), len(f), p**len(f)
        self.digits = [self.decode(x) for x in range(self.q)]
        self.add = [[self.encode([(a+b)%p for a,b in zip(u,v)]) for v in self.digits] for u in self.digits]
        self.mul = [[self.product(u,v) for v in self.digits] for u in self.digits]
        # Validate all nonzero multiplication rows are permutations (hence field).
        assert all(len(set(row)) == self.q for row in self.mul[1:])
    def decode(self, x):
        return [(x//self.p**i)%self.p for i in range(self.d)]
    def encode(self, a):
        return sum(x*self.p**i for i,x in enumerate(a))
    def product(self,u,v):
        p,d=self.p,self.d
        a=[0]*(2*d-1)
        for i,x in enumerate(u):
            for j,y in enumerate(v): a[i+j]=(a[i+j]+x*y)%p
        for i in range(2*d-2,d-1,-1):
            for j,c in enumerate(self.f): a[i-d+j]=(a[i-d+j]-a[i]*c)%p
        return self.encode(a[:d])

def check(p,f):
    F=Field(p,f); q=F.q; k=q+3; v=q*q+q+1
    assert q==9 or q>=11
    # Original affine points x*q+y, then slope points q*q+s,
    # then vertical direction q*q+q. Horizontal slope point is q*q.
    mult=[2 if x%q in (0,1) else 1 for x in range(q*q)]+[3]+[1]*q
    copies=[]; n=0
    for a in mult:
        copies.append(list(range(n,n+a))); n+=a
    assert len(copies)==v and n==q*q+3*q+3
    D=copies[q*q]
    filler=copies[q+2][0]  # affine (1,2), outside both exceptional lines
    def expand(origins): return [u for x in origins for u in copies[x]]
    E=[]
    for s in range(q):
        for c in range(q):
            points=[x*q+F.add[F.mul[s][x]][c] for x in range(q)]
            A=expand(points)
            if s!=0 or c not in (0,1): E.append(A+copies[q*q+s]); continue
            if q==9:
                L=A+D; patterns=[(0,1),(0,2,3),(0,2,4),(0,3,4),(1,2,3),(1,2,4),(1,3,4)]
                E.extend([u for i,pat in enumerate(patterns) if j in pat for u in L[3*i:3*i+3]] for j in range(5))
            else:
                a=(q+1)//2; b=q//2
                G=[A[:a],A[a:2*a],A[2*a:2*a+b],A[2*a+b:]]
                for i,j in combinations(range(4),2):
                    T=G[i]+G[j]
                    if len(T)==q+1: E.append(T+D[:2])
                    elif len(T)==q-1: E.append(T+D+[filler])
                    else: E.append(T+D)
    E.extend(expand([x*q+y for y in range(q)]+[q*q+q]) for x in range(q))
    E.append(expand(list(range(q*q,v))))
    assert len(E)==v+(8 if q==9 else 10)
    assert len(E)+k<=n
    cov=[0]*n; masks=[]
    for e in E:
        assert len(e)==len(set(e))==k and all(0<=u<n for u in e)
        mask=sum(1<<u for u in e); masks.append(mask)
        for u in e: cov[u] |= mask
    assert all(c==(1<<n)-1 for c in cov)
    max_overlap=max((a&b).bit_count() for a,b in combinations(masks,2))
    assert max_overlap<=k-2
    print(f'q={q} k={k} n={n} m={len(E)} deficit={n-k-len(E)} max_overlap={max_overlap} pair_checks={n*(n-1)//2} edge_pair_checks={len(E)*(len(E)-1)//2} PASS')

if __name__=='__main__':
    for p,f in [(3,[1,0]),(11,[0]),(13,[0]),(2,[1,1,0,0]),(17,[0]),(19,[0]),(5,[2,0]),(3,[1,2,0]),(31,[0])]: check(p,f)
