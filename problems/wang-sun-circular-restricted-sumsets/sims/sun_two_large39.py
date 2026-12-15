"""Exact regressions for the two-larger-list and flexible-edge theorems.
The universal proof is analytic; these tests are deliberately finite.
"""
from itertools import product, combinations
from math import factorial, prod
import random

I = (1, 0, 0, 1)

def mat(d):
    return (d, -1, d*(d-1), -d)

def mul(A, B):
    a,b,c,d=A; e,f,g,h=B
    return (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)

def word(ds):
    z=I
    for d in ds:
        z=mul(z,mat(d))
    return z

def trace(ds):
    a,b,c,d=word(ds)
    return a+d

def F(x,y):
    return (x*x-x-1)*y*y-(x*x+x-1)*y-x*x+x+2

def rotations(ds):
    return (ds[i:]+ds[:i] for i in range(len(ds)))

def literal_coeff(ds, forced=False):
    # normalized integer coefficient after dividing by E!/prod(d_i!).
    # Fix the final edge bit to zero in the flexible-edge polynomial.
    ans=0
    for bits in product((0,1), repeat=len(ds)):
        if forced and bits[-1]:
            continue
        w=(-1)**sum(bits)
        for i,d in enumerate(ds):
            a=1-bits[i]+bits[i-1]
            for k in range(a):
                w*=d-k
        ans+=w
    return ans

def image(A):
    return {sum(x) for x in product(*A)
            if all(x[i]!=x[i-1] for i in range(len(x)))}

def verify(A):
    bound=sum(map(len,A))-2*len(A)+1
    assert len(image(A))>=bound,(A,bound,image(A))

def main():
    cases=0; zeros=[0,0]
    for a in range(2,151):
        for b in range(2,151):
            for parity in (0,1):
                ds=(a,)+(1,)*parity+(b,)+(1,)*parity
                t=trace(ds)
                if parity:
                    assert t==F(a-1,b-1)
                    assert (t==0)==((a,b) in {(2,2),(3,6),(6,3)})
                else:
                    assert t==a+b-(a-b)**2
                if t==0:
                    zeros[parity]+=1
                    assert all(word(r)[0]!=0 for r in rotations(ds))
                cases+=1
    print('two-large compressed matrix cases',cases,'zero traces',zeros,flush=True)
    coeff=0; adjacent=0
    for n in (2,4,6):
        for ds in product(range(1,5),repeat=n):
            B=word(ds)
            assert literal_coeff(ds)==B[0]+B[3]
            assert literal_coeff(ds,True)==B[0]
            if B[0]+B[3]==B[0]==0:
                assert word(ds[1:]+ds[:1])[0]!=0
                adjacent+=1
            coeff+=1
    # Explicit general-degree off-diagonal example (not a two-large profile).
    ds=(2,1,2,3,6,5)
    assert word(ds)==(0,-6,60,0) and word(ds[1:]+ds[:1])[0]!=0
    print('literal closed/forced edge coefficient profiles',coeff,'adjacent zero-cut checks',adjacent+1,flush=True)
    X=list(combinations(range(6),2)); A3=list(combinations(range(6),3))
    count=0
    for a,b,x,y in product(A3,A3,X,X):
        verify((a,x,b,y)); count+=1
    print('all literal (3,2,3,2) lists on six symbols',count,flush=True)
    rng=random.Random(393901)
    random_count=0; rigid_count=0
    for n in (4,6,8,10):
        for g in range(n-1):
            h=n-2-g
            sizes=((3,3),(4,7),(7,4)) if g%2 else ((4,7),(7,4),(7,11),(11,7))
            for m,k in sizes:
                for rep in range(10):
                    # Generic binary segments (including flexible edges).
                    a=tuple(rng.sample(range(21),m)); b=tuple(rng.sample(range(21),k))
                    L=[a]+[tuple(rng.sample(range(21),2)) for _ in range(g)]+[b]+[tuple(rng.sample(range(21),2)) for _ in range(h)]
                    verify(L); random_count+=1
                    # No-flexible-edge inputs: both binary segments constant,
                    # with their full palettes contained in both larger lists.
                    if g and h and min(m,k)>=4:
                        X0=tuple(rng.sample(range(21),2)); Y0=tuple(rng.sample([x for x in range(21) if x not in X0],2))
                    else:
                        X0=tuple(rng.sample(range(21),2)); Y0=(X0[0],rng.choice([x for x in range(21) if x not in X0])) if g and h else X0
                    required=set((X0 if g else ())+(Y0 if h else ()))
                    if len(required)<=min(m,k):
                        rest=[x for x in range(21) if x not in required]
                        a=tuple(sorted(required|set(rng.sample(rest,m-len(required)))))
                        b=tuple(sorted(required|set(rng.sample(rest,k-len(required)))))
                        verify([a]+[X0]*g+[b]+[Y0]*h); rigid_count+=1
    print('generic degenerate profiles',random_count,'constant binary runs',rigid_count,flush=True)
    print('PASS: finite regressions; no unbounded conclusion from sampling')

if __name__=='__main__':
    main()
