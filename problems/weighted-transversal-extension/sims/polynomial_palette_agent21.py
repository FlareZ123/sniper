from fractions import Fraction as F
from itertools import combinations, product
from math import comb, gcd

def ratio(s,d,q):
    assert q>=s and gcd(q,s)==1
    r=s-1
    assert comb(q,s)%q==0
    m=comb(q,s)//q*d**r
    N=comb(q*d,r)
    B=N-s*m
    assert B>=0
    R=(d*m+F(d*B,s))/((r+d)*m+B)
    rho=F(d,r+d)
    assert 0<=R-rho<=(F(d,s)-rho)*F(r*(r+1),2*(q-r+1))
    return R,F(B,N)

def replay_templates(s,d,q):
    X=list(product(range(q),range(d)))
    blocks=[B for B in combinations(range(q),s) if sum(B)%q==0]
    assert len(blocks)==comb(q,s)//q
    owners={}
    marked={}
    facets={}
    for B in blocks:
        b0=B[0]
        for j in range(s):
            R0=B[:j]+B[j+1:]
            for labels in product(range(d),repeat=s-1):
                R=frozenset(zip(R0,labels))
                assert R not in owners
                owners[R]=B
                if j==0:
                    marked[R]=sum(labels)%d
        for labels in product(range(d),repeat=s):
            Q=frozenset(zip(B,labels))
            assert Q not in facets
            facets[Q]=sum(labels[1:])%d
    coverage={}
    for Q,z in facets.items():
        ridges=[Q-{x} for x in Q]
        assert sum(R in marked for R in ridges)==1
        assert next(marked[R] for R in ridges if R in marked)==z
        for R in ridges:
            if R not in marked:
                assert (R,z) not in coverage
                coverage[R,z]=Q
    for R in owners:
        if R not in marked:
            assert all((R,z) in coverage for z in range(d))
    m=len(blocks)*d**(s-1)
    assert len(marked)==m and len(facets)==d*m and len(owners)==s*m
    # Any s+1 group subset cannot have two distinct s-subsets both blocks.
    assert all(sum(set(B)<=set(U) for B in blocks)<=1 for U in combinations(range(q),s+1))

def main():
    count=0
    for s in range(3,81):
        for d in range(3,s+1):
            q=10*s*(s-1)+1
            R,bad=ratio(s,d,q)
            t=F(d,s)
            E=1+t+t*t/2+t*t*t/6
            assert R<1-1/E
            assert bad<F(1,18)
            count+=1
    assert count==3081
    cases=[(s,d,q) for s in range(3,6) for d in range(1,s+1)
           for q in range(s+1,s+5) if gcd(s,q)==1]
    for s,d,q in cases:
        replay_templates(s,d,q)
    print("PASS",count,"exact parameter pairs;",len(cases),"literal small template systems")
if __name__=="__main__":
    main()
