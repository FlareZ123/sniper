"""Exact sufficient cubic-exclusion certificates for separated leading moments.
No sampling is used for acceptance. Candidate offsets need not be exhaustive.
Polynomial coefficient lists are in ascending order; all arithmetic is exact.
"""
from fractions import Fraction as F
from math import comb, gcd, isqrt
from itertools import combinations


def trim(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return a


def derivative(a, p):
    return trim([(i*a[i]) % p for i in range(1,len(a))])


def divrem(a,b,p):
    a=trim([x%p for x in a]); b=trim([x%p for x in b])
    assert b
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        k=len(a)-len(b); c=a[-1]*inv%p
        for j,v in enumerate(b): a[k+j]=(a[k+j]-c*v)%p
        a=trim(a)
    return a


def pgcd(a,b,p):
    a,b=trim(a),trim(b)
    while b: a,b=b,divrem(a,b,p)
    return [x*pow(a[-1],-1,p)%p for x in a] if a else []


def resultant(a,b,p):
    # Sylvester determinant, independently of the inherited implementation.
    a=trim([x%p for x in a]);b=trim([x%p for x in b])
    if not a or not b: return 0
    m=len(a)-1;n=len(b)-1
    rows=[]
    for i in range(n): rows.append([0]*i+a[::-1]+[0]*(n-1-i))
    for i in range(m): rows.append([0]*i+b[::-1]+[0]*(m-1-i))
    d=1
    for i in range(n+m):
        k=next((k for k in range(i,n+m) if rows[k][i]),None)
        if k is None: return 0
        if k!=i: rows[k],rows[i]=rows[i],rows[k];d=-d
        c=rows[i][i];d=d*c%p;inv=pow(c,-1,p)
        for k in range(i+1,n+m):
            v=rows[k][i]*inv%p
            if v: rows[k][i:]=[(x-v*y)%p for x,y in zip(rows[k][i:],rows[i][i:])]
    return d%p


def mul(a,b,mod=None):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim([x%mod for x in c] if mod else c)


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)


def scale(a,c): return trim([c*x for x in a])


def power(a,r,mod=None):
    b=[1]
    for _ in range(r):b=mul(b,a,mod)
    return b


def compose(a,b):
    c=[]
    for x in reversed(a):c=add(mul(c,b),[x])
    return c


def interpolation(ys,p):
    a=[]
    for i,v in enumerate(ys):
        b=[1];d=1
        for j in range(len(ys)):
            if i!=j:b=mul(b,[-j%p,1],p);d=d*(i-j)%p
        a=add(a,scale(b,v*pow(d,-1,p)%p))
    return trim([x%p for x in a])


def critical_resultant(P,p):
    n=len(P)-1
    if n<2 or p<=n or not P[-1]%p: return None
    a=[int(x)%p for x in P];d=derivative(a,p)
    if len(pgcd(d,derivative(d,p),p))!=1:return None
    vals=[resultant(d,[(a[0]-y)%p]+a[1:],p) for y in range(n)]
    R=interpolation(vals,p)
    if len(R)!=n:return None
    return R


def critical_certificate(P,p):
    """Returns a proved triple-orbit condition, or None. P integral, p prime."""
    n=len(P)-1
    if n<5:return None
    R=critical_resultant(P,p)
    if R is None:return None
    g=pgcd(R,derivative(R,p),p); distinct=n-len(g)
    if len(g)==1:return 'morse'
    if len(pgcd(g,derivative(derivative(R,p),p),p))==1:
        if n%2==0 or n>=9 or 2*(len(g)-1)<n-1:
            return 'double-critical'
    if n>=8:
        d=next((j for j in range(2,isqrt(n)+1) if n%j==0),n)
        if d<n:
            # r < least prime divisor: all critical multiplicities < d.
            q=g;D=derivative(R,p)
            for _ in range(2,d):D=derivative(D,p);q=pgcd(q,D,p)
            if len(q)==1:return 'primitive-composite'
        elif n>=11 and distinct>=3:
            return 'prime-three-values'
    return None


def center(P):
    P=list(map(F,P));m=len(P)-1
    return compose(P,[-P[-2]/(m*P[-1]),F(1)])


def monic_cubic_outer(Q):
    """If Q = outer(B) for a monic cubic B and centered outer, recover both.
    Return None on failure; n>=6 divisible by 3. Normalize outer to monic.
    """
    Q=trim(list(map(F,Q)));n=len(Q)-1;assert n>=6 and n%3==0
    r=n//3;Q=scale(Q,1/Q[-1]);B=[F(0),F(0),F(0),F(1)]
    for j in (2,1,0):
        b=power(B,r);i=n-3+j
        B[j]=(Q[i]-(b[i] if i<len(b) else 0))/r
    powers=[power(B,i) for i in range(r+1)];R=Q;C=[F(0)]*(r+1)
    for i in range(r,-1,-1):
        if len(R)>3*i+1:return None
        c=R[3*i] if len(R)==3*i+1 else F(0)
        C[i]=c;R=add(R,scale(powers[i],-c))
    assert not R
    if C[-2]!=0:return None
    return B,C


def exceptional_certificate(P,Q):
    """Excludes cubic at m=n/3 or 2n/3 by exact centering/composition.
    Returns a sufficient witness; None includes all unresolved identities.
    """
    P=trim(P);Q=trim(Q);n=len(Q)-1;m=len(P)-1
    assert n>=6 and n%3==0 and m in (n//3,2*n//3)
    if 3*m==2*n:
        P=center(P)
        if any(P[1::2]):return 'not-even'
        P=P[::2]
    P=center(P);r=len(P)-1
    R=monic_cubic_outer(Q)
    if R is None:return 'no-cubic-composition'
    B,C=R
    # Q = -P(lambda * B) with lambda != 0, after centering P.
    # The unknown scalar satisfies a finite set of binomial equations.
    # Over Q, their gcd is nonconstant iff they have a common complex root.
    g=[F(Q[-1])/P[-1]]+[F(0)]*(r-1)+[F(1)]
    def qrem(a,b):
        a=trim(a)
        while len(a)>=len(b):
            c=a[-1]/b[-1];k=len(a)-len(b)
            for i,v in enumerate(b):a[k+i]-=c*v
            a=trim(a)
        return a
    for j in range(r):
        if bool(P[j])!=bool(C[j]):return 'composition-support'
        if not P[j]:continue
        ratio=-F(Q[-1])*C[j]/P[j]
        if j==0:
            if ratio!=1:return 'composition-coefficient'
            continue
        h=[-ratio]+[F(0)]*(j-1)+[F(1)]
        while h:g,h=h,qrem(g,h)
        if len(g)==1:return 'composition-coefficient'
    # No exclusion: gcd has a nonzero complex root, hence a cubic divisor
    # really exists on this separated plane (not necessarily in full S_n).
    return None


def coeff(forms,w,z,n):
    return trim([comb(n,j)*sum(c*sum(a*b for a,b in zip(v,w))**j*
                              sum(a*b for a,b in zip(v,z))**(n-j)
                              for v,c in forms) for j in range(n+1)])


def classify(P,Q):
    """P,Q are separated univariate leading-moment restrictions, deg Q=n."""
    P=trim(P);Q=trim(Q);n=len(Q)-1;m=len(P)-1
    if m<1 or n<5 or m>n:return None
    if m<n:
        if 3%(n//gcd(m,n)):return 'leading-degree'
        z=exceptional_certificate(P,Q)
        if z:return z
    # Either member with degree n can certify a group triple orbit.
    for a in (P,Q):
        if len(a)!=n+1:continue
        for p in (7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
            if p<=n:continue
            v=critical_certificate(a,p)
            if v:return v
    return None


def self_test():
    # Even, non-Morse P with two double critical values (degree six).
    P=add(power([1,1],6),power([-1,1],6))
    assert critical_certificate(P,13)=='double-critical'
    assert classify(P,[1,1,0,0,0,0,1])=='double-critical'
    for r in range(2,7):
        for B in ([2,3,4,1],[-1,0,-2,1],[0,0,0,1]):
            P=add(power([0,1],r),[2,1] if r>2 else [2])
            Q=scale(compose(P,B),-1)
            assert exceptional_certificate(P,Q) is None
            assert exceptional_certificate(compose(P,[0,0,1]),Q) is None
            broken=add(Q,[0,1])
            assert exceptional_certificate(P,broken)=='no-cubic-composition'
            assert exceptional_certificate(compose(P,[0,0,1]),broken)=='no-cubic-composition'
            assert exceptional_certificate(add(compose(P,[0,0,1]),[0,1]),Q)=='not-even'
    # Genuine degree-n cancellation with no exceptional divisor.
    assert classify([0,1,1],[1,1,0,0,0,1])=='leading-degree'
    print('separated critical and exact composition tests passed')

if __name__=='__main__':self_test()
