#!/usr/bin/env python3
"""Constructive at-most-two-branch census reconstruction.
Uses the pinned all-order residual identities (3),(7) of Agent38;
see constructive-census-agent26.md. Exact arithmetic throughout.
"""
from fractions import Fraction as F
from math import lcm,isqrt,prod,comb,factorial
import sympy as sp
import argparse
from central_census_agent26 import build,parts,dim,cm,down

def polynomial_evaluators(N,C,G):
    out={}
    for m,g in G.items():
        terms=sp.Poly(g,N,*C).terms()
        den=lcm(*(int(c.q) for _,c in terms))
        its=[(e[0],tuple((j,k) for j,k in enumerate(e[1:],1) if k),int(c*den)) for e,c in terms]
        def evaluate(n,A,its=its,den=den):
            v=0
            for a,es,c in its:
                x=c*n**a
                for i,j in es:
                    x*=A.get(i,0)**j
                    if not x:break
                v+=x
            return F(v,den)
        out[m]=evaluate
    return out

def sqrt_fraction(x):
    x=F(x)
    if x<0:return None
    a,b=isqrt(x.numerator),isqrt(x.denominator)
    return F(a,b) if a*a==x.numerator and b*b==x.denominator else None

def integral(x):return F(x).denominator==1

def moment_valid(n,i,x):
    return integral(x) and abs(x)<=n*(n-1)**i and (i%2 or x>=0)

def solve_quadratic(a,b,c):
    if not a:
        if not b:raise ArithmeticError('degenerate reconstruction')
        return [-c/b]
    d=sqrt_fraction(b*b-4*a*c)
    if d is None:return []
    return sorted({(-b-d)/(2*a),(-b+d)/(2*a)})

def moment_candidates(n,Q,g,E):
    """All oriented moment candidates through degree 2Q-1. Requires n>=4Q."""
    assert n>=4*Q
    A={};k=None
    def fill(A,last):
        for e in range(2,last+1,2):
            if e not in A:A[e]=g[e+1]-E[e+1](n,A)
        return all(moment_valid(n,i,x) for i,x in A.items())
    for i in range(1,2*Q,2):
        if not fill(A,2*i):return []
        c2=(g[2*i+2]-E[2*i+2](n,A))/F(i+1,2)
        c=sqrt_fraction(c2)
        if c is None or not moment_valid(n,i,c):return []
        A[i]=c
        if c:k=i;break
    if k is None or k==2*Q-1:return [A]
    if not fill(A,2*k+2):return []
    branches=[A]
    for j in range(k+2,2*Q,2):
        m=k+j+3;e=m-1;new=[]
        for B in branches:
            def attempt(x):
                Z=dict(B);Z[j]=F(x)
                Z[e]=g[m]-E[m](n,Z)
                return E[m+1](n,Z)-g[m+1],Z
            c,_=attempt(0);v,_=attempt(1);w,_=attempt(-1)
            b=(v-w)/2;a=(v+w)/2-c
            # The exact all-order coefficient identities, not interpolation assumptions.
            if j==k+2:
                assert a==F(j+1,2)
                assert b==-a*(2*(k+1)*n+(k+1)**2*(5*(k+1)+12)-F((k+1)*(k+2)**2*(k+3),12))*B[k]
            else:
                assert not a
                assert b==-F((k+1)**2*(j+1)*(k+1+4*(j+1)+4),2)*B[k]
            for x in solve_quadratic(a,b,c):
                r,Z=attempt(x);assert not r
                if moment_valid(n,j,x) and moment_valid(n,e,Z[e]):new.append(Z)
        branches=new
    return branches

def pade(R,p,q):
    """Normalized rational series numerator degree <=p, denominator <=q."""
    M=sp.Matrix([[R[i-j] if i>=j else 0 for j in range(1,q+1)] for i in range(p+1,p+q+1)])
    b=sp.Matrix([-R[i] for i in range(p+1,p+q+1)])
    aug,piv=M.row_join(b).rref()
    if q in piv:return None
    B=[F(1)]+[F(0)]*q
    for i,j in enumerate(piv):B[j+1]=F(aug[i,q])
    P=[sum(B[j]*R[i-j] for j in range(min(i,q)+1)) for i in range(p+1)]
    t=sp.Symbol('t')
    P=sp.Poly(sum(x*t**i for i,x in enumerate(P)),t,domain=sp.QQ)
    B=sp.Poly(sum(x*t**i for i,x in enumerate(B)),t,domain=sp.QQ)
    d=sp.gcd(P,B)
    return P.exquo(d),B.exquo(d)

def frobenius_pade(n,Q,A):
    """Recover the unique partition represented by these moments, or None."""
    S=[F(0)]
    for l in range(1,2*Q+1):
        S.append(sum(F(2*comb(l,h),2**h)*(n if l==h else A[l-h]) for h in range(1,l+1,2)))
    R=[F(1)]
    for l in range(1,2*Q+1):R.append(-sum(S[i]*R[l-i] for i in range(1,l+1))/l)
    pp=pade(R,Q,Q)
    if pp is None:return None
    P,B=pp
    if P.degree()!=B.degree():return None
    q=P.degree()
    if not q:return () if n==0 else None
    aa=[i for i in range(n-1,-1,-1) if P.eval(F(2,2*i+1))==0]
    bb=[i for i in range(n-1,-1,-1) if B.eval(-F(2,2*i+1))==0]
    if len(aa)!=q or len(bb)!=q or q+sum(aa)+sum(bb)!=n:return None
    p=[i+1+a for i,a in enumerate(aa)]
    for row in range(q+1,bb[0]+2):p.append(sum(i+1+b>=row for i,b in enumerate(bb)))
    assert len(p)==bb[0]+1 and sum(p)==n and all(a>=b>0 for a,b in zip(p,p[1:]))
    return tuple(p)

def corner_pade(n,r,A):
    """Reconstruct r-corner shape from content moments through 2r-1."""
    S=[F(0),F(0)]
    for l in range(2,2*r+2):
        S.append(2*sum(comb(l,h)*(n if l==h else A[l-h]) for h in range(2,l+1,2)))
    m=[F(1)]
    for l in range(1,2*r+2):m.append(sum(S[i]*m[l-i] for i in range(1,l+1))/l)
    pp=pade(m,r,r+1)
    if pp is None:return None
    P,B=pp
    if P.degree() not in (r,r-1) or B.degree() not in (r,r+1):return None
    if P.degree()==r-1 and B.degree()==r:return None
    xx=[i for i in range(n,-n-1,-1) if i and B.eval(F(1,i))==0]
    yy=[i for i in range(n,-n-1,-1) if i and P.eval(F(1,i))==0]
    if len(xx)!=B.degree() or len(yy)!=P.degree():return None
    if len(xx)==r:xx=sorted(xx+[0],reverse=True)
    if len(yy)==r-1:yy=sorted(yy+[0],reverse=True)
    if not all(xx[i]>yy[i]>xx[i+1] for i in range(r)):return None
    if sum(xx)!=sum(yy):return None
    p=[];w=xx[0]
    for i in range(r):
        p.extend([w]*(xx[i]-yy[i]));w-=yy[i]-xx[i+1]
    if w!=0 or sum(p)!=n:return None
    return tuple(p)

def reconstruct(n,r,g,E,corner_aware=True):
    s=min(r,isqrt(n)) if corner_aware else isqrt(n)
    branches=moment_candidates(n,s,g,E);out=set()
    for A in branches:
        p=corner_pade(n,r,A) if corner_aware and r<=isqrt(n) else frobenius_pade(n,s,A)
        if p is None or len(set(p))!=r:continue
        C={i:cm(p,i) for i in range(1,max(g))}
        if any(C[i]!=v for i,v in A.items() if i in C):continue
        if any(E[i](n,C)!=v for i,v in g.items()):continue
        out.add(p)
    return sorted(out)

def pfaffian(A):
    A=[list(map(F,row)) for row in A];n=len(A);out=F(1)
    assert n%2==0
    for k in range(0,n,2):
        j=next((j for j in range(k+1,n) if A[k][j]),None)
        if j is None:return F(0)
        if j!=k+1:
            A[j],A[k+1]=A[k+1],A[j]
            for row in A:row[j],row[k+1]=row[k+1],row[j]
            out=-out
        p=A[k][k+1];out*=p
        for i in range(k+2,n):
            for j in range(i+1,n):
                A[i][j]-=(A[k][i]*A[k+1][j]-A[k][j]*A[k+1][i])/p
                A[j][i]=-A[i][j]
    return out

def transpose(p):return tuple(sum(a>=j for a in p) for j in range(1,(p[0] if p else 0)+1))

def egf_value(p,t):
    """Known skew-census Pfaffian formula, evaluated without partition enumeration."""
    if p and p[0]<len(p):p=transpose(p)
    if len(p)%2:p=p+(0,)
    l=len(p)
    if not l:return F(1)
    a=[x+l-i-1 for i,x in enumerate(p)];top=a[0]
    h=[F(1)]
    for i in range(1,top+1):h.append(h[-1]*t/i)
    R=[[h[x-b] if x>=b else F(0) for b in range(top,-1,-1)] for x in a]
    B=[[F(0)]*l for _ in range(l)]
    for i in range(l):
        for j in range(i+1,l):
            si=sj=v=F(0)
            for x,y in zip(R[i],R[j]):v+=si*y-sj*x;si+=x;sj+=y
            B[i][j]=v;B[j][i]=-v
    return pfaffian(B)

def census_equal(p,q):
    return sum(p)==sum(q) and all(egf_value(p,t)==egf_value(q,t) for t in range(1,sum(p)+2))

def orientation(p,s):
    return next((cm(p,k) for k in range(1,2*s,2) if cm(p,k)),0)>=0

def check_reconstruction(E,max_n,corner_aware=True,sample_after=None):
    total=0
    for n in range(12,max_n+1):
        ps=parts(n);cnt=coll=0
        if sample_after is not None and n>sample_after:ps=ps[::max(1,len(ps)//150)]
        for p in ps:
            r=len(set(p));s=min(r,isqrt(n)) if corner_aware else isqrt(n)
            if not orientation(p,s):continue
            d=down(p)
            g={i:F(prod(range(n-i+1,n+1))*d[n-i],d[-1]) for i in range(1,4*s+1)}
            cand=reconstruct(n,r,g,E,corner_aware)
            assert p in cand,(n,p,cand)
            cnt+=1;coll+=len(cand)-1
        total+=cnt
        print('reconstruction',n,cnt,'extra',coll,'total',total,flush=True)
    return total

def check_pfaffian():
    ct=0
    for n in range(13):
        for p in parts(n):
            d=down(p)
            for t in (0,1,2,-1):
                assert egf_value(p,t)==sum(F(v*t**j,factorial(j)) for j,v in enumerate(d)),(p,t)
                ct+=1
    print('Pfaffian checks',ct,flush=True)

def competitors(p):
    n=sum(p);r=len(set(p))
    if n<12:return [q for q in parts(n) if down(q)==down(p)]
    s=min(r,isqrt(n));M=4*s
    N,C,K,G=build(M);E=polynomial_evaluators(N,C,G)
    A={i:cm(p,i) for i in range(1,M)}
    g={i:E[i](n,A) for i in range(1,M+1)}
    cand=reconstruct(n,r,g,E)
    assert p in cand or transpose(p) in cand
    return sorted({v for q in cand if dim(q)==dim(p) and census_equal(p,q) for v in (q,transpose(q))})

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--partition',nargs='+',type=int)
    ap.add_argument('--check',action='store_true')
    a=ap.parse_args()
    if a.partition:
        p=tuple(a.partition);assert all(x>0 for x in p) and p==tuple(sorted(p,reverse=True))
        print('full-census competitors',competitors(p))
    if a.check:
        N,C,K,G=build(16);E=polynomial_evaluators(N,C,G)
        check_reconstruction(E,20)
        check_reconstruction(E,24,False,18)
        check_pfaffian()
