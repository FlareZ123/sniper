#!/usr/bin/env python3
"""Independent exact checks of nonabelian-chart formulas (standard library)."""
from collections import Counter
from itertools import product, combinations


def rank(rows, p, width):
    a = [list(r) for r in rows]
    k = 0
    for j in range(width):
        pivot = next((i for i in range(k, len(a)) if a[i][j] % p), None)
        if pivot is None:
            continue
        a[k], a[pivot] = a[pivot], a[k]
        v = pow(a[k][j] % p, -1, p)
        a[k] = [v*x % p for x in a[k]]
        for i in range(k+1, len(a)):
            v = a[i][j] % p
            if v:
                a[i] = [(x-v*y) % p for x,y in zip(a[i], a[k])]
        k += 1
    return k


def linear_intertwiner_nullity(p, blocks):
    """Independent literal matrix equations M*N = shift*M."""
    L, k = p-1, sum(blocks)
    prev = {}
    start = 0
    for b in blocks:
        for j in range(start+1, start+b):
            prev[j] = j-1
        start += b
    rows = []
    for i in range(L):
        for j in range(k):
            row = [0]*(L*k)
            if j in prev:
                row[i*k+prev[j]] += 1
            if i+1 < L:
                row[(i+1)*k+j] -= 1
            rows.append(row)
    return L*k-rank(rows,p,L*k)


def partitions(n, top):
    if n == 0:
        yield ()
    else:
        for j in range(min(n, top),1-1,-1):
            for tail in partitions(n-j,j):
                yield (j,)+tail


def verify_modules():
    checks = 0
    for p in (2,3,5,7):
        for k in range(10):
            for blocks in partitions(k,p-1):
                assert linear_intertwiner_nullity(p,blocks) == k
                checks += 1
    print('nilpotent module types:', checks)


def character_profile(p, a, forms):
    """Class-two exponent-p source with alternating commutator forms.
    forms list coordinates, each a list of (i,j) pairs with coefficient +1.
    Every such form family below is linearly independent.
    """
    w = len(forms)
    def bracket(u,v):
        return tuple(sum(u[i]*v[j]-u[j]*v[i] for i,j in pairs)%p for pairs in forms)
    profile = Counter()
    signatures = set()
    for f in product(range(p),repeat=a):
        if not any(f):
            continue
        j = next(i for i,x in enumerate(f) if x)
        # One representative per projective character line; scale later.
        if f[j] != 1:
            continue
        s = tuple(int(i==j) for i in range(a))
        U = []
        for i in range(a):
            if i != j:
                U.append(tuple((int(t==i)-f[i]*s[t])%p for t in range(a)))
        comm = [bracket(u,v) for u,v in combinations(U,2)]
        r = rank(comm,p,w)
        k = a-1+w-r
        nr = rank(comm+[bracket(s,u) for u in U],p,w)-r
        assert 0 <= 2*nr <= k <= (p-1)*(a-1)
        signatures.add((k,nr))
        profile[k] += p-1
    assert sum(profile.values()) == p**a-1
    for k,nr in signatures:
        assert linear_intertwiner_nullity(p,(2,)*nr+(1,)*(k-2*nr)) == k
    return profile


def verify_sources():
    for p in (3,5,7):
        cases = [
          ('Heisenberg',2,[[(0,1)]],{2:p**2-1}),
          ('extraspecial rank 4',4,[[(0,1),(2,3)]],{3:p**4-1}),
          ('free class 2 rank 3',3,[[(i,j)] for i,j in combinations(range(3),2)],{4:p**3-1}),
          ('free class 2 rank 4',4,[[(i,j)] for i,j in combinations(range(4),2)],{6:p**4-1}),
          ('Heisenberg x Cp',3,[[(0,1)]],{2:(p-1)*p**2,3:p**2-1}),
        ]
        for name,a,forms,wanted in cases:
            got = character_profile(p,a,forms)
            assert got == wanted, (p,name,got,wanted)
            print('source',p,name,dict(sorted(got.items())))
    forms = [[(0,1),(2,3)],[(4,5),(6,7)]]
    got = character_profile(3,8,forms)
    assert got == {7:3**8-1}
    print('source 3 extraspecial rank4 x rank4',dict(got))


class Local3:
    """Actual O/(pi^n) = (Z/3^(n/2))[zeta], zeta^2+zeta+1=0, n even."""
    def __init__(self,n):
        assert n >= 4 and n%2==0
        self.n, self.q = n, 3**(n//2)
        w=(1,0)
        for _ in range(n-2):
            w=self.mul(w,(-1,1))
        self.w=w
        self.shear=[(0,0),w,self.add(w,self.zeta(w))]
        self.elts=list(product(range(3),range(self.q),range(self.q),range(3)))
    def add(self,x,y):
        return ((x[0]+y[0])%self.q,(x[1]+y[1])%self.q)
    def mul(self,x,y):
        a,b=x;c,d=y;q=self.q
        return ((a*c-b*d)%q,(a*d+b*c-b*d)%q)
    def zeta(self,x):
        a,b=x;return (-b%self.q,(a-b)%self.q)
    def act(self,t,c,m):
        for _ in range(t):m=self.zeta(m)
        return self.add(m,(c*self.shear[t][0],c*self.shear[t][1]))
    def gp(self,x,y):
        c,a,b,t=x;d,e,f,s=y
        u,v=self.act(t,d,(e,f))
        return ((c+d)%3,(a+u)%self.q,(b+v)%self.q,(t+s)%3)
    def power(self,x,k):
        r=(0,0,0,0)
        for _ in range(k):r=self.gp(r,x)
        return r
    def verify_heisenberg(self):
        roots=[x for x in self.elts if self.power(x,3)==(0,0,0,0)]
        q=self.q
        # All pairs of literal roots, using xy=z*yx with z in the long
        # additive coordinate. Thus z is obtained by the coordinate difference
        # and centrality is tested with actual multiplication (not module counts).
        out=Counter(); checks=0
        for x in roots:
            for y in roots:
                xy=self.gp(x,y);yx=self.gp(y,x)
                z=(0,(xy[1]-yx[1])%q,(xy[2]-yx[2])%q,0)
                if (3*z[1])%q or (3*z[2])%q:
                    continue
                if self.gp(x,z)!=self.gp(z,x) or self.gp(y,z)!=self.gp(z,y):
                    continue
                f=((x[3]-x[0])%3,(y[3]-y[0])%3)
                t=(x[3],y[3]);out[(f,t)]+=1;checks+=1
        expected={((0,0),(0,0)):3**4}
        for f in product(range(3),repeat=2):
            if any(f):
                expected[(f,(0,0))]=3**4
                expected[(f,f)]=3**(self.n+2)
        assert out==expected,(self.n,out,expected)
        print('literal W',self.n,'order',len(self.elts),'roots',len(roots),
              'pairs',len(roots)**2,'homomorphisms',checks)
        return out


def verify_carry():
    for p in (2,3,5,7):
        for a in range(1,6):
            for d in range(7):
                q=p**a
                B=(p-1)*a
                for k in range((p-1)*(a-1)+1):
                    ns=[B-k+a*2**i for i in range(d)]
                    assert all(n>=p for n in ns)
                    from math import prod
                    direct=p**(B*d)+(q-1)*prod(p**B+p**(n+k) for n in ns)
                    assert direct==p**(B*d+a*2**d)
    print('uniform fiber/carry grid: PASS')


if __name__=='__main__':
    verify_modules();verify_sources();verify_carry()
    profiles=[Local3(n).verify_heisenberg() for n in (4,6)]
    # Full d=2 count from independently enumerated local fibers.
    v=profiles[0][((0,0),(0,0))]*profiles[1][((0,0),(0,0))]
    for f in product(range(3),repeat=2):
        if any(f):
            v+=(profiles[0][(f,(0,0))]+profiles[0][(f,f)])*(profiles[1][(f,(0,0))]+profiles[1][(f,f)])
    assert v==3**16
    print('two-coordinate exact count from literal local profiles:',v)
