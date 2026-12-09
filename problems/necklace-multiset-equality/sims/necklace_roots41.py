"""Exact polynomial exception sets for Dougherty-Bliss--Elizalde P6.6.
No external dependency: positive integer roots are isolated by discrete
forward differences and exact binary search.
The literal DP and primitive-word count give independent validation.
"""
from functools import lru_cache
from itertools import product
from math import comb, factorial, gcd, isqrt

@lru_cache(None)
def divisors(n):
    ds=[]; rs=[]
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            ds.append(d)
            if d*d!=n:rs.append(n//d)
    return tuple(ds+rs[::-1])

@lru_cache(None)
def mobius(n):
    sign=1; p=2
    while p*p<=n:
        if n%p==0:
            n//=p; sign=-sign
            if n%p==0:return 0
        p+=1
    return -sign if n>1 else sign

@lru_cache(None)
def ramanujan(d,t):
    return sum(a*mobius(d//a) for a in divisors(gcd(d,t)))

def mul_linear(P,a,b):
    R=[0]*(len(P)+1)
    for j,c in enumerate(P):
        R[j]+=b*c; R[j+1]+=a*c
    return R

def binom_product_numerator(a,s,j,v):
    # binom(s*a*X,j) binom(a*X+v-1,v)
    P=[1]
    for i in range(j):P=mul_linear(P,s*a,-i)
    for i in range(v):P=mul_linear(P,a,i)
    return P

@lru_cache(None)
def exception_polynomial(k,q,g,t):
    """P(X)=k!*sum_{d|g} c_d(t)(B_d-M_d)/X, X=n/g."""
    assert k>0 and q>=2 and k%g==g%t==0
    F=[0]*(k+1); fac=factorial(k)
    for d in divisors(g):
        s=gcd(q,d)
        if s==1:continue
        c=ramanujan(d,t); l=k//d; a=g//d
        if not c:continue
        for ss,step,sgn in ((1,q,1),(s,q//s,-1)):
            for j in range(1,l//step+1):
                v=l-step*j
                P=binom_product_numerator(a,ss,j,v)
                den=factorial(j)*factorial(v)
                assert fac%den==0
                mul=c*sgn*(-1)**j*(fac//den)
                for i,x in enumerate(P):F[i]+=mul*x
    assert F[0]==0
    F=F[1:]
    while F and F[-1]==0:F.pop()
    return tuple(F)

def horner(P,x):
    a=0
    for c in reversed(P):a=a*x+c
    return a

def strip_zeros(P):
    i=0
    while i<len(P) and P[i]==0:i+=1
    return P[i:]

def sign(z): return (z>0)-(z<0)

def forward_diff(P):
    # P(X+1)-P(X); exact degree drop for nonconstant integer P.
    return tuple(sum(P[j]*comb(j,i) for j in range(i+1,len(P)))
                 for i in range(len(P)-1))

def sign_runs(P,L,U):
    """All maximal constant-sign intervals on the integer interval [L,U].
    Induction on degree: forward differences partition P into monotone
    integer segments, each treated by exact binary search. No real-root
    approximations, factorization or external dependencies.
    """
    if L>U:return []
    while len(P)>1 and P[-1]==0:P=P[:-1]
    if len(P)<=1 or L==U:return [(L,U,sign(horner(P,L)))]
    runs=sign_runs(forward_diff(P),L,U-1)
    out=[]
    def add(a,b,s):
        if a>b:return
        if out and out[-1][1]+1==a and out[-1][2]==s:
            out[-1]=(out[-1][0],b,s)
        else:out.append((a,b,s))
    for i,(a,b,s) in enumerate(runs):
        hi=b+1 if i==len(runs)-1 else b
        if not s or a==hi:
            add(a,hi,sign(horner(P,a)));continue
        # s*P is strictly increasing on [a,hi].
        lo=a; up=hi+1
        while lo<up:
            mid=(lo+up)//2
            if s*horner(P,mid)>=0:up=mid
            else:lo=mid+1
        z=lo
        add(a,z-1,-s)
        if z<=hi:
            if horner(P,z)==0:
                add(z,z,0);add(z+1,hi,s)
            else:add(z,hi,s)
    assert out[0][0]==L and out[-1][1]==U
    assert all(a[1]+1==b[0] and a[2]!=b[2] for a,b in zip(out,out[1:]))
    return out

def integer_roots(P):
    """All positive integer roots, by exact sign runs up to Cauchy's bound."""
    Q=strip_zeros(P)
    if not Q:raise ValueError('zero polynomial: every positive integer is a root')
    if len(Q)==1:return []
    a=abs(Q[-1]); B=1+max((abs(c)+a-1)//a for c in Q[:-1])
    return [x for l,r,s in sign_runs(Q,1,B) if s==0 for x in range(l,r+1)]

@lru_cache(None)
def exceptions(k,q,g,t):
    """Exceptional lengths n in the literal 1<=k<=n range."""
    assert q>=3 and k>q and gcd(q,g)>1
    P=exception_polynomial(k,q,g,t)
    return tuple(g*x for x in integer_roots(P) if g*x>=k and gcd(x,k//g)==1)

def v2(x):
    if x==0:return float('inf')
    return (x & -x).bit_length()-1

def predicted_equal(n,k,r,q):
    assert n>=1 and 0<=k<=n and 0<=r<n and q>=2
    if q==2:
        return (n%2==1 or k%2==1 or v2(n)<v2(k) or v2(r)+2<=v2(k) or
                (k==n and k%2==0 and r not in (0,n//2)))
    if k<q or gcd(q,gcd(n,k))==1:return True
    if k==q:return False
    g=gcd(n,k); t=gcd(g,r)
    return n in exceptions(k,q,g,t)

@lru_cache(None)
def coefficient(m,q,k):
    # Exact ordinary word counts via DP on length and weight, not Ramanujan.
    if k<0 or k>(q-1)*m:return 0
    dp=[1]+[0]*k
    for _ in range(m):
        new=[]; z=0
        for j in range(k+1):
            z+=dp[j]
            if j>=q:z-=dp[j-q]
            new.append(z)
        dp=new
    return dp[k]

@lru_cache(None)
def primitive(m,q,k):
    return sum(mobius(d)*coefficient(m//d,q,k//d) for d in divisors(gcd(m,k)))

def necklace_count(n,k,r,q):
    # Each primitive root word contributes a necklace of size n/s.
    z=0
    for s in divisors(gcd(gcd(n,k),r)):
        a=primitive(n//s,q,k//s)
        assert a%(n//s)==0
        z+=a//(n//s)
    return z

@lru_cache(None)
def multiset_counts(n,k,q):
    # Literal element-multiplicity convolution by size and residue.
    dp=[[0]*n for _ in range(k+1)];dp[0][0]=1
    for u in range(n):
        new=[[0]*n for _ in range(k+1)]
        for a in range(min(q-1,k)+1):
            shift=a*u%n
            for j in range(k-a+1):
                for r,z in enumerate(dp[j]):
                    new[j+a][(r+shift)%n]+=z
        dp=new
    return tuple(dp[k])

def check_literal():
    cases=profiles=primes=0
    for n in range(1,21):
        for q in range(2,11):
            for k in range(n+1):
                S=multiset_counts(n,k,q)
                for r in range(n):
                    N=necklace_count(n,k,r,q); D=N-S[r]; g=gcd(n,k);t=gcd(g,r)
                    if k>0:
                        P=exception_polynomial(k,q,g,t)
                        assert horner(P,n//g)==D*g*factorial(k),(n,k,r,q,P,D)
                    if q in (3,5,7):
                        p=q
                        eq=(p not in divisors(g) or k==0 or (p,n,k)==(3,6,6) and r%2==0)
                        assert (D==0)==eq,(n,k,r,q,D)
                        primes+=1
                    if q>=3 and k>q and gcd(g,q)>1:
                        p=next(d for d in divisors(gcd(g,q)) if d>1)
                        assert len(P)-1==(k-q)//p and P[-1]!=0
                        profiles+=1
                    assert predicted_equal(n,k,r,q)==(D==0),(n,k,r,q,D)
                    cases+=1
    return cases,profiles,primes

def check_prime_full():
    cases=0
    for p in (3,5,7,11):
        for n in range(1,11):
            for k in range((p-1)*n+1):
                S=multiset_counts(n,k,p)
                for r in range(n):
                    z=necklace_count(n,k,r,p)==S[r]
                    eq=(k==0 or k==(p-1)*n or gcd(gcd(n,k),p)==1 or
                        (p,n,k)==(3,6,6) and r%2==0)
                    assert z==eq,(p,n,k,r,z)
                    cases+=1
    return cases

def check_brute_necklaces():
    cases=0
    for q in range(2,5):
        for n in range(1,7):
            reps={}
            for w in product(range(q),repeat=n):
                orbit={w[j:]+w[:j] for j in range(n)}
                if w!=min(orbit):continue
                reps.setdefault(sum(w),[]).append(n//len(orbit))
            for k in range((q-1)*n+1):
                for r in range(n):
                    assert necklace_count(n,k,r,q)==sum(r%s==0 for s in reps.get(k,[]))
                    cases+=1
    return cases

if __name__=='__main__':
    print('PASS literal tests (cases,nonzero-degree profiles,prime cases):',check_literal())
    print('PASS brute necklace checks:',check_brute_necklaces())
    print('PASS full-capacity prime literal checks:',check_prime_full())
    for k,q,g,t in ((6,3,6,2),(15,6,15,1),(15,6,15,3),(15,6,15,15)):
        P=exception_polynomial(k,q,g,t)
        print('example',k,q,g,t,'degree',len(P)-1,'exception lengths',exceptions(k,q,g,t))
