#!/usr/bin/env python3
"""Independent exact enumeration of zero-excess matrices, modulo relabelling.
R0,R1=0,1; C0,C1=2,3; E00,E01,E10,E11=4..7.
Enumerate the source local tests directly, not the alternating-run normal form.
Then canonicalize by all guard permutations, private-pair flips and (when
allowed) reflection. Check each resulting graph by literal domination.
"""
from itertools import product, permutations, combinations
from math import comb
from functools import lru_cache


def F(a,b):
    return comb(a+b-1,b)+sum(comb(a+b-2*j,b) for j in range(1,a//2+1))


def H(a,c,d):
    if a==1:
        return ((c+1)*(d+1)+(c%2==0 and d%2==0))//2
    return 1+a//2+c+(c-1)*(a-1)


def J(a,b,reflect=False):
    if reflect:
        assert a==b
        return 1+a//2+a*(a-1)//2
    return 1+a//2+b//2+(a-1)*(b-1)


def zero_counts(a,b):
    reflect=a==b
    A=F(a,b)+(0 if reflect else F(b,a))
    B=sum(F(i,j)+(0 if reflect else F(j,i)) for i in range(1,a) for j in range(1,b))
    C=sum(H(a,c,b-c) for c in range(1,b))
    if not reflect:
        C+=sum(H(b,c,a-c) for c in range(1,a))
    return A,B,C,J(a,b,reflect)


def corner(t,a,b):
    for i,h in combinations(range(a),2):
        for j,l in combinations(range(b),2):
            x,y,z,w=(t[i*b+j],t[i*b+l],t[h*b+j],t[h*b+l])
            if not ((x==y<2) or (z==w<2) or (x==z and 2<=x<4) or (y==w and 2<=y<4)):
                return False
    return True


def swap(t):
    return (t+2 if t<2 else t-2) if t<4 else 4+2*((t-4)%2)+(t-4)//2


def transpose(t,a,b):
    return tuple(swap(t[i*b+j]) for j in range(b) for i in range(a))


def normalize(t,a,b):
    # First occurrence of each owner bit fixes its private-pair flip.
    r=[None]*a; c=[None]*b; out=[]
    for i in range(a):
        for j in range(b):
            x=t[i*b+j]
            if x<2 or x>=4:
                u=x if x<2 else (x-4)//2
                if r[i] is None: r[i]=u
                u^=r[i]
            if 2<=x<4 or x>=4:
                v=x-2 if x<4 else (x-4)%2
                if c[j] is None: c[j]=v
                v^=c[j]
            out.append(u if x<2 else 2+v if x<4 else 4+2*u+v)
    return tuple(out)


@lru_cache(None)
def canonical(t,a,b):
    candidates=[]
    for u in (t,transpose(t,a,b)) if a==b else (t,):
        for rp in permutations(range(a)):
            for cp in permutations(range(b)):
                candidates.append(normalize(tuple(u[i*b+j] for i in rp for j in cp),a,b))
    return min(candidates)


def full_side_ok(t,a,b,c):
    lam=lambda i,j: (t[i*b+j]-4)//2 if j<c else t[i*b+j]
    mu=lambda i,j: (t[i*b+j]-4)%2
    if any(sum(lam(i,j)!=lam(i,l) for i in range(a))>1 for j,l in combinations(range(b),2)): return False
    if any(sum(mu(i,j)!=mu(h,j) for j in range(c))>1 for i,h in combinations(range(a),2)): return False
    for j in range(c):
        if len({mu(i,j) for i in range(a)})>1:
            if any(lam(i,j)!=lam(i,l) for l in range(c,b) for i in range(a)): return False
    if a>=2 and any(lam(i,j)!=lam(i,l) for i in range(a) for j,l in combinations(range(c,b),2)): return False
    return True


def independent(a,b):
    for t in product(range(4),repeat=a*b):
        if corner(t,a,b): yield t


def both_inactive(a,b):
    # Fixed active indices suffice for isomorphism enumeration. Active labels
    # may all be normalized to zero by the source classification.
    for p in range(1,a):
        for q in range(1,b):
            for t in independent(a-p,b-q):
                yield tuple(4 if i<p and j<q else 0 if i<p else 2 if j<q else t[(i-p)*(b-q)+j-q] for i in range(a) for j in range(b))


def full_side(a,b,c):
    choices=[range(4,8) if j<c else range(2) for i in range(a) for j in range(b)]
    for t in product(*choices):
        if full_side_ok(t,a,b,c): yield t


def check_domination(t,a,b):
    k=a+b;n=3*k;N=[1<<i for i in range(n)]
    def edge(i,j): N[i]|=1<<j;N[j]|=1<<i
    for i in range(k): edge(3*i,3*i+1);edge(3*i,3*i+2)
    for i in range(a):
        for j in range(b):
            x=t[i*b+j];l=3*i;r=3*(a+j)
            if x<2:
                for v in (1,2): edge(l+2-x,r+v)
            elif x<4:
                for u in (1,2): edge(l+u,r+4-x)
            else:
                edge(l,r);edge(l+2-(x-4)//2,r+2-(x-4)%2)
    target=(1<<n)-1;D=tuple(range(0,n,3))
    assert all(v.bit_count()>1 for v in N)
    assert sum(v.bit_count()-1 for v in N)//2==2*k+2*a*b
    for S in combinations(range(n),k):
        if S==D: continue
        m=0
        for i in S:m|=N[i]
        if m==target: raise AssertionError((a,b,t,S))


def run(a,b):
    seen=[set() for _ in range(4)]
    for t in independent(a,b): seen[0].add(canonical(t,a,b))
    for t in both_inactive(a,b): seen[1].add(canonical(t,a,b))
    for c in range(1,b):
        for t in full_side(a,b,c): seen[2].add(canonical(t,a,b))
    if a!=b:
        for c in range(1,a):
            for t in full_side(b,a,c): seen[2].add(canonical(transpose(t,b,a),a,b))
    for t in full_side(a,b,b):seen[3].add(canonical(t,a,b))
    got=tuple(map(len,seen));want=zero_counts(a,b)
    assert got==want,(a,b,got,want)
    for s in seen:
        for t in s:check_domination(t,a,b)
    assert len(set.union(*seen))==sum(got)
    print(f'{a}x{b}: {got} total={sum(got)} PASS',flush=True)
    return sum(got)


if __name__=='__main__':
    count=sum(run(a,b) for a,b in [(1,1),(1,2),(1,3),(1,4),(2,2),(2,3),(2,4),(3,3)])
    print('Distinct canonical graphs checked:',count)
