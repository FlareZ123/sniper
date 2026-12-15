"""Exact checks of rare-high-digit carries and all-offset envelope.
Tests include arbitrary high subsets, not just a parity-pattern construction.
"""
from fractions import Fraction as F
from random import Random
from itertools import product
from bisect import bisect_right

rng=Random(142506593)

def count_digits(i,B,H,d):
    n=0
    for _ in range(d):
        n+=(i%B in H);i//=B
    return n

def check_product(m,B,R,H,D,all_offsets):
    high=frozenset(H);q=R*R;n=B**D
    assert 0 not in high and B-1 not in high
    Z=B-len(high)+len(high)*q
    U=B-len(high)+len(high)*R
    cnt=[count_digits(i,B,high,D) for i in range(n)]
    w=[q**c for c in cnt]
    pref=[0]
    for x in w:pref.append(pref[-1]+x)
    assert pref[-1]==Z**D
    assert sum(R**c for c in cnt)==U**D
    assert all(abs(cnt[i+1]-cnt[i])<=1 for i in range(n-1))
    # Exact aligned cell identities at all scales, including the root.
    cells=0
    for d in range(D+1):
        l=B**d
        for j in range(n//l):
            assert pref[(j+1)*l]-pref[j*l]==Z**d*q**count_digits(j,B,high,D-d)
            cells+=1
    # Verify nearby count on every pair at very small scale, otherwise
    # use endpoints, radix carries, and seeded pairs at all offsets.
    pairs=0
    if n<=200:
        cand=((i,j) for i in range(n) for j in range(i,min(n,i+B*B)))
    else:
        arr=[]
        for i in range(n):
            for gap in (0,1,B-1,B,B*B-1,rng.randrange(B*B)):
                if i+gap<n:arr.append((i,i+gap))
        cand=iter(arr)
    for i,j in cand:
        assert abs(cnt[i]-cnt[j])<=3;pairs+=1
    # All literal widths, every offset for small products. For larger
    # products sample across each possible width (including near powers).
    groups=0
    for k in range(1,n//m+1):
        maxh=n-m*k
        hs=range(maxh+1) if all_offsets else sorted({0,maxh,maxh//2,rng.randrange(maxh+1)})
        if k>=4:
            l=1
            while 4*l*B<=k:l*=B
            assert 4*l<=k<4*l*B
            assert m*k+2*l<B*B*l
        else:l=1
        for h in hs:
            vals=[pref[h+(j+1)*k]-pref[h+j*k] for j in range(m)]
            assert max(vals)<=3*R**6*min(vals)
            if k<4:assert max(vals)<=R**6*min(vals)
            j0=h//l;j1=(h+m*k-1)//l
            assert j1-j0<B*B
            groups+=1
    return cells,pairs,groups

def main():
    cp=pp=gp=cases=0
    for m in range(2,7):
        B=4*m+3
        for R in (2,3,5):
            Hn=(B+R-1)//R
            for pattern in (range(1,Hn+1),rng.sample(range(1,B-1),Hn)):
                for D in (1,2):
                    c,p,g=check_product(m,B,R,pattern,D,True)
                    cp+=c;pp+=p;gp+=g;cases+=1
    # Explicit high-radix carry with depth three, non-parity high set.
    for m in (2,3,4):
        B=4*m+3; R=3; Hn=(B+R-1)//R
        c,p,g=check_product(m,B,R,rng.sample(range(1,B-1),Hn),3,False)
        cp+=c;pp+=p;gp+=g;cases+=1
    params=0
    for m in [2,3,4,10,100,10**6,10**12,10**24,10**48]:
        B=4*m+3
        for R in [2,3,5,9,10,100,10**3,10**6]:
            if R>B:continue
            Hn=(B+R-1)//R; f=F(Hn,B)
            assert 1<=Hn<=B-2
            assert F(1,R)<=f<=F(2,R)
            rho=F((B-Hn+Hn*R)**2,B*(B-Hn+Hn*R**2))
            assert 0<rho<1 and rho<=F(9,R)
            eps=F(1,6*R**6)
            assert 3*R**6*eps<1
            params+=1
    # Exact depth condition and heavy count on feasible small examples.
    depthchecks=0
    B=11;R=10;Hn=2;H=set(range(1,Hn+1));D=4
    n=B**D;Z=B-Hn+Hn*R**2;U=B-Hn+Hn*R
    w=[R**(2*count_digits(i,B,H,D)) for i in range(n)]
    for delta in [F(1,2),F(1,3),F(1,4),F(1,8)]:
        K=sum(delta*Z**D<=n*x for x in w)
        rho=F(U*U,B*Z)
        assert F(K*K,n*n)<=rho**D/delta
        if rho**D<=delta**3:assert K<=delta*n
        depthchecks+=1
    print(f'RARE_DIGIT_142_PASS products={cases} cells={cp} pairs={pp} groupings={gp} params={params} depth_checks={depthchecks}')

if __name__=='__main__':main()
