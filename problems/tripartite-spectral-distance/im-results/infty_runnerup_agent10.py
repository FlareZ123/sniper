#!/usr/bin/env python3
"""Exact infinity-distance runner-up certificate. Standard library only."""
from fractions import Fraction as F
from itertools import combinations, product, permutations
from math import comb

def above(p,t,D=1):
    """Number of real roots strictly >t/D, with multiplicity."""
    d=len(p)-1
    # descending monic p. coefficients of D^d p((X+t)/D)
    c=[sum(p[d-i]*D**(d-i)*comb(i,j)*t**(i-j)
           for i in range(j,d+1)) for j in range(d,-1,-1)]
    s=[v>0 for v in c if v]
    return sum(a!=b for a,b in zip(s,s[1:]))

def charpoly(A):
    n=len(A)
    B=[[int(i==j) for j in range(n)] for i in range(n)]
    p=[1]
    for k in range(1,n+1):
        C=[[sum(A[i][l]*B[l][j] for l in range(n))
             for j in range(n)] for i in range(n)]
        a,r=divmod(-sum(C[i][i] for i in range(n)),k)
        assert r==0
        p.append(a)
        for i in range(n): C[i][i]+=a
        B=C
    return p

def rank_cert():
    for m in (5,6):
        E=list(combinations(range(m),2))
        examined=nonsingular=0
        for mask in range(1<<len(E)):
            A=[[0]*m for _ in range(m)]
            for j,(u,v) in enumerate(E):
                if mask>>j&1: A[u][v]=A[v][u]=1
            deg=list(map(sum,A))
            if deg!=sorted(deg): continue
            examined+=1
            p=charpoly(A)
            if p[-1]==0: continue
            nonsingular+=1
            assert above(p,0)>=1 and m-above(p,0)>=2
            neg=[(-1)**i*v for i,v in enumerate(p)] # roots -lambda
            assert above(p,37,60)>=2 or above(neg,37,60)>=3
        print("rank",m,"degree-ordered",examined,"nonsingular",nonsingular)

def poly(kind,w):
    a,b,c=w[:3]
    M=a*b+a*c+b*c
    T=a*b*c
    if kind==0: return [1,0,-M,-2*T]
    d=w[3]
    M+=a*d
    if kind==1: R=T*d
    else:
        e=w[4]
        M+=c*e
        if kind==2: R=a*c*(b*d+b*e+d*e)
        else:
            M+=d*e
            R=b*(a*c*d+a*c*e+a*d*e+c*d*e)
    return [1,0,-M,-2*T,R]

def roots(p,D,N):
    """Closed grid intervals around roots, in descending order."""
    d=len(p)-1
    out=[]
    for j in range(1,d+1):
        lo,hi=-N*D,N*D
        assert above(p,lo,D)>=j and above(p,hi,D)<j
        while hi-lo>1:
            mid=(lo+hi)//2
            if above(p,mid,D)>=j: lo=mid
            else: hi=mid
        out.append((lo,hi))
    return out

def devbounds(p,D,n):
    r=roots(p,D,3*n)
    target=[2*n*D]+[0]*(len(r)-3)+[-n*D,-n*D]
    lower=max(max(0,l-t,t-u) for (l,u),t in zip(r,target))
    upper=max(max(abs(l-t),abs(u-t)) for (l,u),t in zip(r,target))
    return lower,upper

def finite_cert():
    D=10**6
    for n in range(3,13):
        K=poly(1,(n,n-1,n,1))
        lo,hi=devbounds(K,D,n)
        U=hi+1
        assert (100*U<63*D if n==3 else 60*U<37*D)
        counts=[0]*4
        survivors=[[] for _ in range(4)]
        margins=[]
        for kind,m in enumerate((3,4,5,5)):
            for cut in combinations(range(1,3*n),m-1):
                w=tuple(b-a for a,b in zip((0,)+cut,cut+(3*n,)))
                a,b,c=w[:3]
                if kind==0 and not a<=b<=c: continue
                if kind==1 and not b<=c: continue
                if (kind,w) in ((0,(n,n,n)),(1,(n-1,n,n,1)),
                                (1,(n,n-1,n,1))): continue
                counts[kind]+=1
                if 6*a*b*c*D**3 <= (2*n*D-U)**3-2*(n*D+U)**3:
                    continue
                p=poly(kind,w)
                d=len(p)-1
                if above(p,2*n*D-U,D)!=1: continue
                if above(p,2*n*D+U,D)!=0: continue
                if above(p,U,D)!=1: continue
                if above(p,-n*D+U,D)!=d-2: continue
                if above(p,-n*D-U,D)!=d: continue
                # These conservative tests may admit equality at some endpoints.
                # Any survivor must still have a rigorously larger maximum.
                low,_=devbounds(p,D,n)
                survivors[kind].append(w)
                assert low>hi,(n,kind,w,low,hi)
                margins.append(low-hi)
        print("finite",n,"counts",counts,"K enclosure",lo,hi,
              "survivors",survivors,"margin",min(margins,default=None))

def bernstein2(p,lo=F(4,7),hi=F(37,60)):
    c,b,a=p
    v=c+b*lo+a*lo*lo
    q=(hi-lo)*(b+2*a*lo)
    r=a*(hi-lo)**2
    return [v,v+q/2,v+q+r]

def infinite_cert():
    # Middle roots in all three weighted obstruction bases.
    for k,w in [(1,(5,5,5,2)),(2,(5,5,5,1,1)),(3,(5,5,5,1,1))]:
        assert above(poly(k,w),37,60)>=2
    count=0
    for r,s in product(range(-10,12),repeat=2):
        t=-1-r-s
        if not -10<=t<=11: continue
        if (r,s,t) in [(-1,0,0),(0,-1,0),(0,0,-1)]: continue
        # q(-n+h)-g(-n+h)=A*n^2+B(h)*n+C(h).
        A=-r*r-r*s-2*r-s*s-s
        B=[-2*r*r*s-r*r-2*r*s*s-3*r*s-r-s*s-s,2*r,0]
        C=[-r*r*s-r*s*s-r*s,2*r*r*s+2*r*s*s+2*r*s,
           r*r+r*s+s*s+s]
        # Expand in N=n-13; coefficients are quadratic polynomials in h.
        polys=[[169*A+13*B[0]+C[0],13*B[1]+C[1],C[2]],
               [26*A+B[0],B[1],0],[A,0,0]]
        assert max(bernstein2(polys[0]))<0
        assert all(max(bernstein2(p))<=0 for p in polys[1:])
        count+=1
    print("infinite strict offset differences",count)


def neg_inertia_shift(A,t,D=100):
    """Negative inertia of D*A-t*I, at a noninteger rational shift."""
    assert t%D
    n=len(A)
    B=[[D*A[i][j]-(t if i==j else 0) for j in range(n)] for i in range(n)]
    prev=1
    neg=0
    for k in range(n):
        piv=B[k][k]
        assert piv
        neg+=(piv<0)!=(prev<0)
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=piv*B[i][j]-B[i][k]*B[k][j]
                assert num%prev==0
                B[i][j]=num//prev
        prev=piv
    return neg

def canon(A):
    """Isomorphism key by sorting degrees, permuting within equal-degree blocks."""
    n=len(A)
    groups={}
    for i,d in enumerate(map(sum,A)):
        groups.setdefault(d,[]).append(i)
    gp=[list(permutations(groups[d])) for d in sorted(groups)]
    return min(tuple(A[pp[i]][pp[j]] for i in range(n) for j in range(i+1,n))
               for ls in product(*gp) for pp in [sum(ls,())])

def middle_ok(A):
    n=len(A)
    return n-neg_inertia_shift(A,63)<=1 and neg_inertia_shift(A,-63)<=2

def initial_near(m):
    E=list(combinations(range(m),2))
    out=[]
    for mask in range(1<<len(E)):
        A=[[0]*m for _ in range(m)]
        for j,(u,v) in enumerate(E):
            if mask>>j&1: A[u][v]=A[v][u]=1
        deg=list(map(sum,A))
        if deg!=sorted(deg): continue
        p=charpoly(A)
        if p[-1] and middle_ok(A): out.append(A)
    return out

def small_rank_cert():
    all_near={}
    for start in (5,6):
        seeds=initial_near(start)
        S={canon(A):A for A in seeds}
        print("n=3 seeds",start,len(seeds),len(S))
        for m in range(start,9):
            T={}
            exam=good=0
            for A in S.values():
                for mask in range(1<<m):
                    v=[(mask>>j)&1 for j in range(m)]
                    B=[a+[v[i]] for i,a in enumerate(A)]+[v+[0]]
                    exam+=1
                    if not middle_ok(B): continue
                    if neg_inertia_shift(B,663)!=m+1: continue
                    if neg_inertia_shift(B,-363)!=0: continue
                    good+=1
                    T[canon(B)]=B
            print("n=3 extend",m+1,exam,good,len(T))
            S=T
        all_near.update(S)
    for A in all_near.values():
        assert (9-neg_inertia_shift(A,537)!=1
                or neg_inertia_shift(A,-237)!=2)
    print("n=3 final rank>=5 near candidates",len(all_near),"surviving",0)

if __name__=="__main__":
    rank_cert()
    small_rank_cert()
    finite_cert()
    infinite_cert()
