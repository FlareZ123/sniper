"""Finite checks for the weighted-plane and difference-cardinality arguments."""
from itertools import combinations, product
from math import gcd, comb
from random import Random
from differences import directions, zero_dirs

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def minors(u,v): return [(abs(u[i]*v[j]-u[j]*v[i]),i,j) for i,j in combinations(range(len(u)),2)]

def check_projected_index():
    rng=Random(105); tests=0
    for n in (3,4,5):
        for _ in range(600):
            u=tuple(rng.randint(-3,3) for _ in range(n));v=tuple(rng.randint(-3,3) for _ in range(n))
            M=minors(u,v);m,i,j=max(M)
            if not (1<=m<=15 and gcd(*(x[0] for x in M))==1): continue
            J=[p for p in range(n) if p not in (i,j)]
            count=0
            for x in product(range(m),repeat=n-2):
                b=-sum(u[p]*a for p,a in zip(J,x)); c=-sum(v[p]*a for p,a in zip(J,x))
                # Integral Cramer coordinates iff both numerators are multiples of determinant.
                if (b*v[j]-c*u[j])%m==0 and (u[i]*c-v[i]*b)%m==0: count+=1
            assert count*m==m**(n-2),(u,v,m,count)
            tests+=1
    print('primitive-plane projection indices',tests)

def check_family():
    tests=0
    for s in range(2,31):
        for q in (max(8,16*(s-1)),max(8,16*(s-1))+3):
            lo=(3*q+7)//8; hi=5*q//8
            for j in range(1,s):
                # Count admissible a2 values without enumerating them individually.
                count=0
                for b in range(lo,hi+1):
                    for c in range(lo,hi+1):
                        T=j*b+(s-j)*c; first=lo+(T-lo)%(s-1)
                        if first>hi: continue
                        last=first+(hi-first)//(s-1)*(s-1)
                        assert 1<=(T-last)//(s-1)<=(T-first)//(s-1)<=q
                        count+=(last-first)//(s-1)+1
                assert count*1024*(s-1)>=q**3,(s,j,q,count)
                tests+=1
    print('central-box family count checks',tests)

def check_difference_cardinality():
    checks=zero=one=0
    for h,k,q in [(2,3,14),(3,3,15),(2,4,15),(3,4,12),(2,5,11)]:
        D={tuple([0]*k)}|{d for d,*_ in directions(h,k)}
        R=[r for r,*_ in zero_dirs(2*h,k)]
        J={r:sum(tuple(x+y for x,y in zip(d,r)) in D for d in D) for r in R}
        assert min(J.values())>0
        formula=1+sum(comb(k,p)*comb(k-p,n)*comb(w-1,p-1)*comb(w-1,n-1) for w in range(1,h+1) for p in range(1,k) for n in range(1,k-p+1))
        assert formula==len(D)
        for a in combinations(range(1,q+1),k):
            active=[r for r in R if dot(r,a)==0]
            if len(active)>1: continue
            vals={dot(d,a) for d in D}
            assert len(vals)==len(D)-(J[active[0]] if active else 0),(h,k,a,active)
            checks+=1;zero+=not active;one+=bool(active)
    print('rank-zero/one difference cardinality checks',checks,'zero',zero,'one',one)

if __name__=='__main__':
    check_projected_index();check_family();check_difference_cardinality();print('all checks passed')
