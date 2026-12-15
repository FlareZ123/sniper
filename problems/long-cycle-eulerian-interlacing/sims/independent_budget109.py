"""Independent exact scalar and literal permutation checks for A85 Theorem A / A109 extension.
No floating point arithmetic, external modules, or imported author checker.
Finite checks support, but do not replace, the analytic proof.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations
from math import comb, factorial

def exp_lower(x, terms=24):
    return sum((x**k / factorial(k) for k in range(terms+1)), F(0))

def odd_lattice_majorant(D):
    return sum((F(l) * (1+F(l*l-1,D))**(-6) for l in (1,3,5)),F(0)) + D**6*(F(1,7**11)+F(1,20*7**10))

def scalar_checks():
    assert odd_lattice_majorant(11)<F(9,8)
    assert odd_lattice_majorant(6)-1<F(1,50)
    assert exp_lower(F(324,121))>F(100,7)
    assert exp_lower(F(81,25))>25
    r=F(7,100)
    assert 2*F(1,25)/(1-r*r)<F(1,10)
    assert F(9,10)-F(22,100)-F(22,10)*r*(3-2*r)/(1-r)**2-F(1,10)>0
    assert (F(99,100))**2+(F(1,150))**2<1
    # New quadratic N(B) bound, n >= 40000(B+1)^2.
    R=F(21,10)
    assert 8*R/200==F(21,250)
    assert F(9,8)*F(21,229)<F(1,8)
    assert 12*R/200==F(63,500)
    assert 1/(1-F(63,500))<2
    assert F(2*100**2, 2**49)<F(1,8)
    assert F(102,100)**2<2
    assert F(1,2)*(1/(1-F(1,10))-1)<F(1,10)
    assert 44+13<=60
    assert F(39999-40*60,2*60**2)>5
    rr=F(1,32)
    assert 2*rr/(1-rr)<1
    assert 2*rr*(2-rr)/(1-rr)**2<1
    assert 2*r<F(1,7) and 2/(1-2*r)<3
    assert F(15,7**14)<F(1,10)
    print("PASS exact pole, mode, central and growing-budget scalar margins")

@lru_cache(None)
def primitive_words(j,q):
    # Divisor inversion via direct recursion, also a polynomial identity for negative q.
    return q**j-sum(primitive_words(d,q) for d in range(1,j) if j%d==0)

def necklace(j,q):
    a=primitive_words(j,q)
    assert a%j==0
    return a//j

def polybinom(a,b):
    v=1
    for i in range(b): v*=a-i
    d=factorial(b)
    assert v%d==0
    return v//d

def alphabet(lam,q):
    ans=1
    for j,m in Counter(lam).items():
        ans*=polybinom(necklace(j,q)+m-1,m)
    return ans

def ctype(p):
    seen=set()
    out=[]
    for i in range(len(p)):
        if i in seen: continue
        j=i; k=0
        while j not in seen:
            seen.add(j); j=p[j]; k+=1
        out.append(k)
    return tuple(sorted(out))

def literal_check():
    np=nt=na=0
    for n in range(1,9):
        hist=defaultdict(Counter)
        for p in permutations(range(n)):
            np+=1
            d=sum(a>b for a,b in zip(p,p[1:]))
            hist[ctype(p)][d]+=1
        for lam,H in hist.items():
            nt+=1
            for q in range(1,n+2):
                direct=sum(v*polybinom(q+n-1-d,n) for d,v in H.items())
                rev=sum(v*polybinom(q+d,n) for d,v in H.items())
                assert alphabet(lam,q)==direct,(lam,q)
                assert (-1)**n*alphabet(lam,-q)==rev,(lam,q)
                na+=2
            if max(lam)>=3:
                qstar=2
                while any(j%2 and necklace(j,qstar)<m for j,m in Counter(lam).items()):
                    qstar+=1
                assert min(H)==1 and max(H)==n-qstar,(lam,qstar,H)
                assert alphabet(lam,1)==alphabet(lam,-1)==0
                for q in range(2,n+2):
                    assert alphabet(lam,q)>0
                    assert ((-1)**n*alphabet(lam,-q)>0)==(q>=qstar)
    # Independent factor signs and primitive lower bound at all sampled lengths.
    for j in range(1,101):
        for q in range(2,13):
            M=necklace(j,q)
            assert 2*j*M>=q**j
            if j%2: assert necklace(j,-q)==-M
            else: assert necklace(j,-q)>=M
    print("PASS literal permutations",np,"types",nt,"alphabet equalities",na,"primitive signs/lower bounds",1100)

if __name__=="__main__":
    scalar_checks()
    literal_check()
