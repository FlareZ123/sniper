"""Exact replay of the low-coefficient theorem, both vincular classes."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import factorial

def mul(a,b):
    return (a[0]*b[0], a[0]*b[1]+a[1]*b[0],
            a[0]*b[2]+a[1]*b[1]+a[2]*b[0])
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def moments(nmax,C):
    out=[]
    for n in range(nmax+1):
        f=factorial(n)
        a=Q(f*(n-1)*(n-2),12) if n>=3 else Q(0)
        b=Q(f*(n-3)*(n-2)*(5*n*n+7*n+(12 if C==1 else -18)),1440) if n>=4 else Q(0)
        assert a.denominator==b.denominator==1
        out.append((f,int(a),int(b)))
    return out

def check_abstract(C):
    weights=defaultdict(Q)
    for v in range(3,7):
        triples=[(i,j,j+1) for j in range(1,v-1) for i in range(j)]
        for T in combinations(triples,2):
            if len(set(sum(T,())))!=v: continue
            e=len({t[1] for t in T})
            z=sum(all((p[i]<p[j]<p[k] if C==1 else p[i]<p[k]<p[j])
                      for i,j,k in T) for p in permutations(range(v)))
            weights[e,v-e]+=Q(z,factorial(v))
    assert {k:v for k,v in weights.items() if v}=={
        (2,2):Q(1,12 if C==1 else 24), (1,3):Q(1,12),
        (2,3):Q(2,15),(2,4):Q(1,12)}
    # Independent rank recurrence truncated at degree two.
    P=moments(40,C)
    v=[(1,0,0)]
    for n in range(2,41):
        w=[]
        for k in range(n):
            t=(0,0,0)
            for j,a in enumerate(v):
                e=j if C==1 and j<k else k if C==2 and j>=k else 0
                t=add(t,mul(a,(1,e,e*(e-1)//2)))
            w.append(t)
        v=w
        assert tuple(map(sum,zip(*v)))==P[n]

def ell(C,m,N):
    return 8*(N-m*m+2*m)+20*m+(30 if C==2 else 0)
def lower(C,m,N,A):
    return (5*(A-6*N+6*m)**2-ell(C,m,N)*A-8*N*(N+1)
            +(160*N-60*m-48*m*m if C==1 else 400*N-420*m))
def derivative(C,m,N,A):
    return 10*(A-6*N+6*m)-ell(C,m,N)
def positive_differences(fun,first,degree):
    # Newton forward expansion holds at all integer arguments >=first.
    row=[fun(first+i) for i in range(degree+2)]
    for _ in range(degree+1):
        assert row[0]>0
        row=[b-a for a,b in zip(row,row[1:])]
    assert row==[0]
def check_bounds(C):
    c2=lambda m:20*m*m-136*m+172
    c1=lambda m:16*m**3+48*m*m+(-360 if C==1 else -420)*m+(152 if C==1 else 392)
    c0=lambda m:132*m*m-60*m if C==1 else 180*m*m-420*m
    for f,d in [(c2,2),(c1,3),(c0,2)]:
        positive_differences(f,6,d)
    # Check the displayed identity in the two variables by polynomial interpolation:
    # degree <=3 in m, <=2 in N.
    for m in range(6,10):
        for N in range(3):
            assert lower(C,m,N,2*m*N)==c2(m)*N*N+c1(m)*N+c0(m)
            assert derivative(C,m,N,2*m*N)==(20*m-68)*N+8*m*m+24*m-(30 if C==2 else 0)
    for m,cut in [(2,19),(3,29),(4,38),(5,50)]:
        positive_differences(lambda N:lower(C,m,N,Q(N*(N+1),m)),cut,4)
        positive_differences(lambda N:derivative(C,m,N,Q(N*(N+1),m)),cut,2)
    for N in range(25,50):
        assert lower(C,5,N,10*N)>0 and derivative(C,5,N,10*N)>0

def check_small(m,Nmax,C):
    P=moments(Nmax,C)
    perms=[(pi,(-1)**sum(pi[i]>pi[j] for i in range(m) for j in range(i+1,m)))
           for pi in permutations(range(m))]
    by_sum=defaultdict(list)
    # Largest row index <=Nmax-m-minimal column sum-minimal sum of other row indices.
    largest=Nmax-m-m*(m-1)//2-(m-1)*(m-2)//2
    for r in combinations(range(largest+1),m):
        sr=sum(r)
        if sr<=Nmax-m-m*(m-1)//2:by_sum[sr].append(r)
    count=0; zero=Counter()
    for sr,R in by_sum.items():
        for sc,S in by_sum.items():
            if m+sr+sc>Nmax or sr>sc:continue
            for r in R:
                for c in S:
                    if sr==sc and r>c:continue
                    z=[0,0,0]
                    for pi,sign in perms:
                        a=(1,0,0)
                        for i in range(m):a=mul(a,P[r[i]+c[pi[i]]])
                        for j in range(3):z[j]+=sign*a[j]
                    assert z[0]>0 and min(z[1:])>=0,(C,r,c,z)
                    zero.update(j for j in (1,2) if z[j]==0)
                    count+=1
    assert count=={2:490,3:5038,4:18044}[m]
    assert zero==(Counter({1:1,2:3}) if m==2 else Counter())
    print('class',C,'order',m,'N<=',Nmax,'minors',count,'zero',dict(zero))

if __name__=='__main__':
    for C in (1,2):
        check_abstract(C)
        check_bounds(C)
        for m,N in [(2,18),(3,28),(4,37)]:check_small(m,N,C)
    print('PASS: all-degree marked-position identity checked at k=2, exact bounds and all exceptional minors')
