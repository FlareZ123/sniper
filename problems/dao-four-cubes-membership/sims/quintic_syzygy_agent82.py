"""Exact finite replays of the elementary parts of A82's quintic argument.

The proof is analytic; these are not an exhaustive enumeration of quintics.
The valuation test exhausts all multiplicities that can occur in degrees <=5
after the geometric exclusion of cross factors outside the common gcd.
"""
from itertools import product
from sympy import Poly, symbols

PARTITIONS = (((0,1),(2,3)), ((0,2),(1,3)), ((0,3),(1,2)))

def pair_orders(u,v,n=17):
    return {min(u,v)} if u != v else set(range(u,n+1))

def pattern_checks():
    checks = skipped = gcd_cases = shared_cases = 0
    a_patterns = [(0,0,0,0)]
    for i in range(4):
        for a in range(1,6):
            a_patterns.append(tuple(a if j==i else 0 for j in range(4)))
    for e in range(3):
        for ell in product(range(e+1), repeat=4):
            if min(ell)!=0:  # primitive coefficient tuple at this prime
                continue
            for a in a_patterns:
                f=tuple(3*a[i]+ell[i] for i in range(4))
                k=min(f)
                if f.count(k)<2:  # relation sum F_i=0
                    continue
                shared=sum(x>0 for x in f)>=2
                if k==0 and shared and any(a):
                    # impossible by the degree argument on the curve A_i=0
                    skipped+=1
                    continue
                vals=tuple(x-k for x in f)
                options=[]
                for (i,j),(u,v) in PARTITIONS:
                    possible=pair_orders(vals[i],vals[j]) & pair_orders(vals[u],vals[v])
                    assert possible
                    options.append(possible)
                if k>0:
                    gcd_cases+=1
                    i=next(i for i in range(4) if a[i])
                    assert ell[i]==0 and 1<=k<=2 and f[i]-k>=1
                    assert sum(x!={0} for x in options)<=1
                    assert all(x in ({0},{1}) for x in options)
                    assert 3*a[i]-k-1 >= 2*a[i]-k >=0
                elif shared:
                    shared_cases+=1
                    assert sum(x>0 for x in f)==2
                    assert sum(x!={0} for x in options)<=1
                    assert sum(x>0 for x in ell)>=2
                checks+=1
    print(f"PASS valuation patterns {checks}; gcd cases {gcd_cases}; shared cases {shared_cases}; geometric cross exclusions {skipped}")

def arithmetic_checks():
    for q in range(3,6):
        for e in range(q-2):  # 0 <= e <= q-3
            assert 3*q+3>7*e
            assert e<3*q
            for g in range(2*e+1):
                assert 5*e<7*q+g+6
            m=[m for m in range(1,e+1) if (3*q+e)%m==0]
            assert m==([] if e==0 else [1])
            assert 8*q>2*(3*q+e)-2
    print("PASS all low-degree inequality, divisor and Riemann-Hurwitz cases")

def mons(d):
    return [(i,j,d-i-j) for i in range(d+1) for j in range(d-i+1)]

def rank_mod(columns,p=1009):
    piv={}
    for col in columns:
        a=[int(x)%p for x in col]
        for j in sorted(piv):
            if a[j]:
                c=a[j]
                a=[(x-c*y)%p for x,y in zip(a,piv[j])]
        j=next((i for i,x in enumerate(a) if x),None)
        if j is not None:
            inv=pow(a[j],-1,p)
            piv[j]=[(x*inv)%p for x in a]
    return len(piv)

def syzygy_rank(forms,q,e):
    x,y,z=symbols('x y z')
    basis=mons(3*q+e)
    ix={m:i for i,m in enumerate(basis)}
    cols=[]
    for A in forms:
        cube=Poly(A**3,x,y,z)
        for u in mons(e):
            col=[0]*len(basis)
            for v,c in cube.terms():
                col[ix[tuple(a+b for a,b in zip(u,v))]]=c
            cols.append(col)
    return rank_mod(cols)

def samples():
    x,y,z=symbols('x y z')
    cases=[
        (x**5,y**5,z**5,(x+y+z)**5),
        (x**5+y**5,y**5+z**5,z**5+x**5,(x+y+z)**5),
        ((x+y)**5,(y+z)**5,(z+x)**5,x*x*y*y*z+x**5+y**5+z**5),
        (x**5,y**5,z**5,x**2*y**2*z+x*y*z**3+x**4*y+y**4*z+z**4*x),
        (x**5,y**5,z**5,(x+2*y-z)**5+3*x*y*z**3),
    ]
    for i,forms in enumerate(cases,1):
        r=syzygy_rank(forms,5,2)
        assert r==24, (i,r) # full column rank mod p implies full rank over Q
        print(f"PASS sample {i}: exact modular rank 24/24 proves rational syzygy absence")
    r=syzygy_rank((x**5,x**5,y**5,z**5),5,2)
    assert r==18,r
    print("PASS sparse sample: rank 18, six coefficient multiples of the duplicate-row relation")

if __name__=="__main__":
    pattern_checks()
    arithmetic_checks()
    samples()
    print("PASS all finite replays; universal proof is analytic")
