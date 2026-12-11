"""Exact recurrence, endpoint and unscaled integer certificates for zigzags.
Usage: python zigzag_mixed77.py [max_m=80] [literal_max_m=30].
All checks are integer/rational. No numerical sign tests.
"""
from fractions import Fraction
from math import comb, factorial
import sys


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def add(a,b):
    c=a+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): c[i]+=x
    return c


def scale(a,k): return [x*k for x in a]


def sequence(M):
    E,R=[[1],[0,1]],[[1],[0,1]]
    for m in range(2,M+1):
        r=mul([m*m,4*m],R[m-1]); e=mul([(2*m-1)*(m-1),2*(2*m-1)],E[m-1])
        for j in range(1,(m-1)//2+1):
            k=m-1-j
            b=comb(2*m,2*j+1)
            if j==k:
                assert b%2==0
                b//=2
            r=add(r,scale(mul([1,4],mul(R[j],R[k])),b))
        for j in range(1,m):
            e=add(e,scale(mul([1,4],mul(R[j],E[m-1-j])),comb(2*m-1,2*j+1)))
        assert all(x%2==0 for x in e)
        R.append(r); E.append([x//2 for x in e])
    return E,R


def endpoint(p,A):
    n=len(p)-1
    return [sum(x*A**j*comb(n-j,r-j)*(-1)**(r-j) for j,x in enumerate(p[:r+1])) for r in range(n+1)]


def tpoly(e):
    p=[0]
    for r,x in enumerate(e): p=add(p,[0]*r+[x*comb(r,i) for i in range(r+1)])
    return p


def evaluate(p,t):
    v=0
    for a in p[::-1]:v=v*t+a
    return v


def literal(n,t):
    if n==0:return 1
    p=[1]*t
    for i in range(1,n):
        if i%2==0:p=p[::-1]
        a=0
        for k,v in enumerate(p): a+=v;p[k]=a
        if i%2==0:p=p[::-1]
    return sum(p)


def words(p,A):
    """Integer expansion in t^a(t+1)^b(t+A)^(n-a-b).
    Initial signed coefficients via substitution t+1 as homogenizer.
    Carry using A(t+1)=(t+A)+(A-1)t.
    """
    n=len(p)-1
    c=[0]*(n+1)
    for i,x in enumerate(p):
        for j in range(i,n+1): c[j]+=x*(-1)**(j-i)*comb(n-i,j-i)
    if A==1:
        assert min(c)>=0
        return [(a,n-a,0,x) for a,x in enumerate(c) if x]
    rows=[[0]*(n-b+1) for b in range(n+1)]
    for a,x in enumerate(c): rows[n-a][a]=x
    for b in range(n,0,-1):
        for a,x in enumerate(rows[b]):
            q,r=divmod(x,A); rows[b][a]=r
            rows[b-1][a]+=q;rows[b-1][a+1]+=(A-1)*q
    assert min(rows[0])>=0, (n,A,min(rows[0]))
    return [(a,b,n-a-b,x) for b,row in enumerate(rows) for a,x in enumerate(row) if x]


def main(M=80,L=30):
    E,R=sequence(M)
    literal_checks=0; word_count=0; min_cap=1
    for m in range(1,M+1):
        D=add(scale(R[m],2),scale(E[m],-(m+1)))
        assert min(D)>=0
        B=max(Fraction(2),Fraction(4*m*m-m-1,4*(3*m-1)))
        for p in (E[m],D): assert min(endpoint(p,B))>=0
        for p in (E[m],R[m]):
            assert all(6*(m-j)*p[j]<=m*(j+1)*p[j+1] for j in range(m))
        p=tpoly(E[m]);q=mul([1,2],tpoly(R[m]))
        for a in (p,q):
            n=len(a)-1
            if m>=2: assert all(3*(n-j)*a[j]<=m*(j+1)*a[j+1] for j in range(n))
            A=(2*B.numerator+B.denominator-1)//B.denominator
            assert min(endpoint(a,A))>=0
            if m<=L:
                for t in range(n+1):
                    assert evaluate(a,t)==factorial(n)*literal(n,t), (n,t)
                    literal_checks+=1
        cap=(m+1)//2
        w=words(p,cap);word_count+=len(w)
        # Exact carries preserve the polynomial; two independent evaluations
        # catch implementation transcription.
        for t in (1,2):
            assert sum(x*t**a*(t+1)**b*(t+cap)**c for a,b,c,x in w)==evaluate(p,t)
    print('Mixed cone and normalized derivative checks:',M,'even and odd sizes')
    print('Literal independent weak-map evaluations:',literal_checks)
    print('Unscaled even word witnesses:',M,'through n=',2*M,'nonzero grouped words:',word_count)


if __name__=='__main__':main(*(int(v) for v in sys.argv[1:]))
