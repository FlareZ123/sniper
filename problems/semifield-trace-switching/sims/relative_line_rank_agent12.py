#!/usr/bin/env python3
"""Deterministic spot checks of the relative-line rank theorem (not proof).
Python 3, no dependencies. All arithmetic is exact except comparison to
explicit square-root error bounds, which uses squared integers.
"""
from random import Random
from math import isqrt

class Field:
    def __init__(self,n,mod):
        self.n=n; self.N=(1<<n)-1
        self.exp=[]; self.log=[-1]*(self.N+1)
        x=1
        for i in range(self.N):
            assert self.log[x]==-1
            self.log[x]=i; self.exp.append(x)
            x <<= 1
            if x>>n: x ^= mod
        assert x==1 and all(v>=0 for v in self.log[1:])
        self.exp *= 2
        # Trace as an F2-linear functional, then table.
        mask=0
        for j in range(n):
            a=1<<j; t=0
            for _ in range(n):
                t^=a; a=self.mul(a,a)
            assert t in (0,1)
            mask |= t<<j
        self.trace=[(mask&x).bit_count()%2 for x in range(self.N+1)]
    def mul(self,a,b):
        return self.exp[self.log[a]+self.log[b]] if a and b else 0
    def inv(self,a):
        assert a
        return self.exp[self.N-self.log[a]]

def span_table(basis):
    out=[0]
    for b in basis: out += [x^b for x in out]
    return out

def run(n,mod,cases):
    F=Field(n,mod); m=n//2; Q=1<<m; rng=Random(n*2197)
    h=F.exp[Q+1]; basis=[1]
    for _ in range(1,m): basis.append(F.mul(basis[-1],h))
    H=span_table(basis); assert len(set(H))==Q
    assert all(x==0 or F.exp[(F.log[x]*Q)%F.N]==x for x in H)
    W=[F.mul(2,x) for x in H]
    assert 2 not in H and len({x^z for x in H for z in W})==Q*Q
    for s,r,slope in cases:
        assert 0<=s<=r<=n and r-s<=m
        B=[]; Bspan={0}
        while len(B)<r:
            x=rng.randrange(1,Q*Q)
            if x not in Bspan:
                B.append(x); Bspan|={v^x for v in Bspan}
        # Images of the H basis span exactly s dimensions; adding the
        # other m basis vectors increases rank to r.
        small=span_table(B[:s]); large=span_table(B)
        left=span_table(B[:s]+[rng.choice(small) for _ in range(m-s)])
        right=span_table(B[s:]+[rng.choice(large) for _ in range(m-r+s)])
        assert len(set(left))==2**s
        assert len({x^y for x in set(left) for y in set(right)})==2**r
        gamma=rng.randrange(Q*Q)
        while int(any(F.trace[F.mul(gamma,x)] for x in basis))!=slope:
            gamma=rng.randrange(Q*Q)
        delta=rng.choice(large) if (s+r+slope)%2==0 else rng.randrange(Q*Q); c=rng.randrange(2)
        # For a fixed line z+H and each value of L|H, the numerator is fixed.
        total=0; good_cells=0; zero_line_sum=0
        for j,z in enumerate(W):
            sums={}; sizes={}
            for i,y in enumerate(H):
                x=y^z
                if not x: continue
                num=left[i]^right[j]^delta
                b=F.trace[F.mul(num,F.inv(x))^F.mul(gamma,x)]^c
                total+=b
                sums[num]=sums.get(num,0)+(1-2*b)
                sizes[num]=sizes.get(num,0)+1
            if j==0:
                zero_line_sum=sum(sums.values())
                continue
            assert all(v==Q//(2**s) for v in sizes.values())
            for num,ss in sums.items():
                if num:
                    good_cells+=1
                    assert ss*ss<=16*Q # 4 sqrt(Q)
                    if s==0 and not slope:
                        assert max(0,abs(ss)-1)**2<=4*Q
                elif s==0 and slope:
                    assert ss==0
        N=Q*Q-1; lesser=min(total,N-total)
        # Use the ceiling of 4 sqrt(Q) for an exact weaker generic bound.
        e=isqrt(16*Q); e+=e*e<16*Q
        good_points=max(0,Q*Q-Q-(Q*Q)//(2**r))
        assert lesser*2*Q>=good_points*max(0,Q-e*2**s)
        if s==0 and slope:
            assert zero_line_sum*zero_line_sum<=4*Q
            e2=isqrt(4*Q); e2+=e2*e2<4*Q
            assert 2*lesser>=(Q-1)*max(0,Q-e)+Q-1-e2
        if s==0 and not slope:
            e2=isqrt(4*Q); e2+=e2*e2<4*Q
            assert 2*lesser>=max(0,Q-1-Q//2**r)*max(0,Q-e2-1)
        if r>=2 and (m>=2*s+8 or r>=3 and m>=2*s+7 or s==0 and m>=6):
            assert lesser>Q*Q//4
        print(f'n={n} s={s} r={r} slope={slope} weight={total} lesser={lesser} good_cells={good_cells} PASS',flush=True)

if __name__=='__main__':
    run(12,0x1053,[(0,2,0),(0,2,1),(0,6,0),(0,6,1),(1,3,0),(1,4,1)])
    run(16,0x1100b,[(0,8,0),(0,8,1),(1,5,0),(1,5,1),(2,6,0)])
    run(20,0x100009,[(1,2,0),(1,3,1)])
