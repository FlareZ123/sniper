"""Independent exact ideal-chain check for the signed rational transfer."""
from fractions import Fraction
from random import Random
from forest_rational_flat_agent32 import rational_terms
from forest_profiles_agent32 import mincap, witness_profiles
from forest_tropical_flat_agent32 import hull_sum


def eval_terms(K,arcs,w,n,f,X):
    ts,r=rational_terms(K,arcs,n,f)
    def ex(a):return sum(i*j for i,j in zip(a,w))
    s=Fraction(0)
    for a,c,den in ts:
        t=c*X**ex(a)
        for b in den:
            assert ex(b)>0
            t/=1-X**ex(b)
        s+=t
    return s


def eval_chains(K,arcs,w,n,f,X):
    d=[1]*K
    for u,v in arcs:d[u]-=1
    M=sum(w); z=[X**(-f*(a+M*(n-1)*b)) for a,b in zip(w,d)]
    terms={}
    for m in range(1,1<<K):
        if any(m>>v&1 and not m>>u&1 for u,v in arcs):continue
        Z=Fraction(1)
        for j in range(K):
            if m>>j&1:Z*=z[j]
        a=1+sum(v for b,v in terms.items() if b&m==b)
        terms[m]=a*Z/(1-Z)
    return 1+sum(terms.values())


def check():
    rng=Random(32071206);count=0
    for K in range(1,8):
        for trial in range(32):
            arcs=[]
            for i in range(1,K):
                j=rng.randrange(i);arcs.append((i,j) if rng.randrange(2) else (j,i))
            w=[rng.randint(1,4) for _ in range(K)]
            n=rng.randrange(2,5);f=rng.randrange(1,3)
            X=Fraction(rng.choice((2,3)),rng.choice((5,7)))
            a=eval_terms(K,arcs,w,n,f,X); b=eval_chains(K,arcs,w,n,f,X)
            assert a==b,(K,arcs,w,n,f,X,a,b)
            count+=1
    print('PASS literal ideal-chain vs transfer',count,'independent exact rational instances')
    count=0
    for l in (2,3,5,7,11):
        for T in (Fraction(i,12) for i in range(1,61)):
            c=mincap(l,T)
            assert hull_sum(l,c)>=T and hull_sum(l,c-1)<T
            if T.denominator==1:assert c==2*l**int(T)-2
            count+=1
    print('PASS exact minimum cap',count,'rational valuation targets')
    count=0
    # Exhaust finite budget vectors, checking minimal-profile coverage.
    from itertools import product
    for l in (2,3,5):
        for C in range(1,13):
            B=hull_sum(l,C)
            for T in (Fraction(1,2),Fraction(1),Fraction(3,2),Fraction(2)):
                if T>B:continue
                P=witness_profiles(C,l,1,T)
                u=1
                while sum((Fraction(min(C,l**j-2),l**j) for j in range(1,u)),Fraction(0))+Fraction(min(C,l**u-2), (l-1)*l**(u-1))<T:u+=1
                A=[min(C,l**j-2) for j in range(1,u+1)]
                budget=T-B+sum((Fraction(a,l**j) for j,a in enumerate(A,1)),Fraction(0))
                for ds in product(*(range(a+1) for a in A)):
                    passes=sum((Fraction(a,l**j) for j,a in enumerate(ds,1)),Fraction(0))>=budget
                    covers=any(all(ds[next(j for j in range(u) if l**(j+1)==L)]>=d for L,k,d in pr) for pr in P)
                    assert passes==covers,(l,C,T,ds,P)
                    count+=1
    print('PASS minimal profile coverage',count,'finite prefix vectors')

if __name__=='__main__':check()
