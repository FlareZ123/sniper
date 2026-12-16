#!/usr/bin/env python3
"""Exact long-row quotient and integral-cone conductor diagnostic.

Uses only Python integers/Fractions; no optimizer. The determinant bridge and
asymptotic proof are in long-row-conductor-agent60.md.  Polynomials are sparse
maps (L degree,t degree)->Fraction.  This file also implements a constructive
three-shift carry certificate and a computable tail threshold for a pattern.
"""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache
from itertools import product
import random, argparse
from near_chain60 import instantiate, comps, exact_descents, quotient, word, verify, diffs


def add(a,b,sgn=1):
    z=a.copy()
    for i,c in b.items():
        z[i]=z.get(i,0)+sgn*c
        if not z[i]: del z[i]
    return z


def mul(a,b):
    z={}
    for (i,j),u in a.items():
        for (h,k),v in b.items():
            a1=(i+h,j+k); z[a1]=z.get(a1,0)+u*v
    return {i:c for i,c in z.items() if c}


def prod(factors):
    z={(0,0):F(1)}
    for f in factors:z=mul(z,f)
    return z


def short(d,k):
    if k<0:return {}
    return {(i,j):c/factorial(k) for (i,j),c in prod([ {(0,1):F(1),(0,0):F(d-1-u)} for u in range(k)]).items()}


def long(s,m,k):
    assert 0<=s and 0<=m and s+m<=k
    return prod([ {(1,0):F(1),(0,0):F(u)} for u in range(s+m+1,k+1)]
                +[{(0,1):F(1),(0,0):F(-u)} for u in range(1,m+1)]
                +[{(1,0):F(1),(0,1):F(1),(0,0):F(u)} for u in range(s)])


def determinant(M):
    n=len(M)
    @lru_cache(None)
    def go(mask):
        i=mask.bit_count()
        if i==n:return {(0,0):F(1)}
        out={}
        for j in range(n):
            if mask>>j&1 or not M[i][j]:continue
            sgn=(-1)**((mask>>(j+1)).bit_count())
            out=add(out,mul(M[i][j],go(mask|1<<j)),sgn)
        return out
    return go(0)


def qpoly(pat):
    rows,_=pat; k=sum(rows); r=rows.index(0); L=2*k+1
    lam,mu=instantiate(pat,L); n=len(rows)
    M=[]
    for i in range(n):
        row=[]
        for j in range(n):
            d=lam[i]-mu[j]; m=j-i
            if i<=r<=j:row.append(long(d-L,m,k))
            elif i>r>j:
                assert d+m<0
                row.append({})
            else:row.append(short(d,d+m))
        M.append(row)
    P=determinant(M)
    assert all(i<=k and j<=k and factorial(k)%c.denominator==0 for (i,j),c in P.items())
    return P


def eval_l(P,L,k):
    q=[sum(c*L**i for (i,j1),c in P.items() if j1==j) for j in range(k+1)]
    assert all(F(c).denominator==1 for c in q)
    return list(map(int,q))


def deg_lead(P,j):
    d=max(i for (i,j1),c in P.items() if j1==j)
    return d,P[d,j]


def residual(P,k):
    R={ (i,j-1):c for (i,j),c in P.items() if j>0 }
    for (i,j),c in P.items():
        if j==0:
            for a in range(k):
                R[i,a]=R.get((i,a),0)-c*comb(k,a+1)
    return {i:c for i,c in R.items() if c}


def endpoint(P,d,A):
    H={}
    for (i,j),c in P.items():
        for a in range(d-j+1):
            H[i,j+a]=H.get((i,j+a),0)+c*F(A**j*comb(d-j,a)*(-1)**a,A**d)
    return {i:c for i,c in H.items() if c}


def ceil(x):return -((-x.numerator)//x.denominator)


def threshold(H,d,A):
    """For a fixed pattern, a direct leading-term bound; L>=answer suffices."""
    L=1
    for j in range(d+1):
        e,c=deg_lead(H,j)
        assert e>=1 and c>0
        lower=sum(abs(c1) for (i,j1),c1 in H.items() if j1==j and i<e)
        L=max(L,ceil((lower+(A-1)*d)/c)+1)
    return L


def newton_threshold(H,d,A,base):
    """Find a smaller exact threshold by nonnegative forward differences.

    If every Newton coefficient at L0 is nonnegative, the endpoint
    coordinates stay at least their initial values for all later integers.
    The predicate is monotone, so doubling and binary search are exact.
    """
    degree=max(i for i,j in H)
    assert all(deg_lead(H,j)[0]>=1 and deg_lead(H,j)[1]>0 for j in range(d+1))
    def ok(L):
        vals=[[sum(c*(L+s)**i for (i,j1),c in H.items() if j1==j)
               for j in range(d+1)] for s in range(degree+1)]
        return min(vals[0])>=(A-1)*d and all(v>=0 for row in diffs(vals) for v in row)
    lo=hi=base
    while not ok(hi):hi*=2
    while lo<hi:
        m=(lo+hi)//2
        if ok(m):hi=m
        else:lo=m+1
    return lo


def carry(q,A):
    """Exact 3-shift normal form, constructive whenever endpoint weights >=0.

    Return None on a negative endpoint coefficient; this rejects only the
    {0,1,A} submonoid, not the full [0,A] monoid.
    """
    d=len(q)-1; r=list(q); C={}
    for a in range(d+1):
        b=d-a; c=r[a];C[a,b]=c
        for i,v in enumerate(word([0]*a+[1]*b)):r[i]-=c*v
    assert not any(r)
    for b in range(d,0,-1):
        for a in range(d-b+1):
            x,rem=divmod(C.get((a,b),0),A); C[a,b]=rem
            C[a+1,b-1]=C.get((a+1,b-1),0)+(A-1)*x
            C[a,b-1]=C.get((a,b-1),0)+x
    if any(C.get((a,0),0)<0 for a in range(d+1)):return None
    cert=[(v,[0]*a+[1]*b+[A]*(d-a-b)) for (a,b),v in sorted(C.items()) if v]
    verify(q,A,cert)
    return cert


def tail_cert(pat,L):
    rows,_=pat;k=sum(rows);d=k-1;A=max(2,comb(k,2)+1)
    P=qpoly(pat);R=residual(P,k); H=endpoint(R,d,A)
    L0=newton_threshold(H,d,A,max(2*k+1,A+1))
    assert L>=L0,(L,L0)
    q=eval_l(P,L,k);r=[q[j+1]-q[0]*comb(k,j+1) for j in range(k)]
    assert q[0]>0
    cert=carry(r,A);assert cert is not None
    cert=[(c,[0]+w) for c,w in cert]+[(q[0],[1]*k)]
    verify(q,A,cert)
    return L0,cert


def check(pat,replay=True):
    rows,_=pat;k=sum(rows);r=rows.index(0);p=r;q=len(rows)-r-1;c=int(p>0)+int(q>0)
    P=qpoly(pat);d=k-1;A=max(2,comb(k,2)+1)
    for j in range(k+1):
        e,u=deg_lead(P,j)
        expected=k if j>=c else k-p-q if j==0 else k-min(p,q)
        assert e==expected and u>0,(pat,j,e,expected,u)
        if j==0:assert u==factorial(p+q)
    M=factorial(k+1)*(k+2)**(2*k)
    assert sum(abs(v) for v in P.values())<=M
    R=residual(P,k);H=endpoint(R,d,A);L=max(2*k+1,A+1,threshold(H,d,A))
    D=factorial(k)*A**d; uniform=D*((1+2**k)*M+(A-1)*d+1)
    assert L<=max(2*k+1,A+1,uniform)
    L2=newton_threshold(H,d,A,max(2*k+1,A+1))
    q1=eval_l(P,L2,k);r1=[q1[j+1]-q1[0]*comb(k,j+1) for j in range(k)]
    assert q1[0]>0 and carry(r1,A) is not None
    if replay:
        l=2*max(rows); lam,mu=instantiate(pat,l)
        assert eval_l(P,l,k)==quotient(exact_descents(lam,mu,l),l,k),(pat,l)
    return L,L2


def all_patterns(k):
    out=set()
    for r in range(1,k+1):
        for p in comps(k,r):
            for i in range(r+1):
                rows=p[:i]+(0,)+p[i:]
                for o in product(*[range(1,min(k if a==0 else a,k if b==0 else b)+1)
                                   for a,b in zip(rows,rows[1:])]):
                    out.add(min((rows,o),(rows[::-1],o[::-1])))
    return sorted(out)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-k',type=int,default=5);ap.add_argument('--samples',type=int,default=40);args=ap.parse_args()
    rng=random.Random(6060)
    for k in range(1,args.max_k+1):
        pats=all_patterns(k)
        if k>5:pats=rng.sample(pats,min(args.samples,len(pats)))
        Ls=[check(pat) for pat in pats]
        print('PASS k',k,'patterns',len(pats),'direct L range',min(a for a,b in Ls),max(a for a,b in Ls),'Newton L range',min(b for a,b in Ls),max(b for a,b in Ls),flush=True)
    # Extreme signed coefficient input: conductor check from chosen endpoint
    # weights after a nonnegative fractional residue in the {0,1,A} basis.
    n=0
    for A,d in product(range(2,8),range(0,7)):
        E=[word([0]*j+[A]*(d-j)) for j in range(d+1)]
        for _ in range(20):
            q=[sum((A-1)*d*v for v in row) for row in zip(*E)]
            for _ in range(5):
                w=word([rng.randrange(A+1) for _ in range(d)])
                q=[x+y for x,y in zip(q,w)]
            assert carry(q,A) is not None;n+=1
    print('PASS conductor stress cases:',n)
if __name__=='__main__':main()
