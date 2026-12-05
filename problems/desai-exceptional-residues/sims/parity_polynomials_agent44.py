"""Exact independent check of Agent44 parity factorization; Python 3 standard library."""
from math import comb, prod
from fractions import Fraction as F

def parts(n,m=1):
    if n==0:
        yield ();return
    for a in range(m,n+1):
        for p in parts(n-a,a): yield (a,)+p

def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def raw(alpha,J):
    s=len(alpha);N=sum(alpha)-s;D=J+1-s
    law=[1]
    for a in alpha: law=conv(law,[1]*a)
    return sum((-1)**m*comb(J+s+m-1,J-1)*comb(N-m,D-m)*sum(c*comb(x,m) for x,c in enumerate(law) if x>=m) for m in range(D+1))

def hcoef(alpha):
    h=[F(1)]
    for a in alpha: h=conv(h,[F(comb(a,2*r+1),a) for r in range((a-1)//2+1)])
    return h

def factor(alpha,J):
    s=len(alpha);N=sum(alpha)-s;D=J+1-s;M=2*s+D-2
    even=D%2==0
    assert s>=2 and 0<=D<=N
    h=hcoef(alpha);total=F(0);v=F(1)
    for r in range(min(len(h)-1,D//2)+1):
        total+=v*h[r]*(F(s-1+2*r,s-1) if even else 1)
        if r<D//2:
            v*=F(-((D-2*r)*(M+1+2*r) if even else (D-1-2*r)*(M+2+2*r)),(N-2*r)*(N-2*r-1))
    base=sum((-1)**i*comb(D,i)*comb(M,J-1-i) for i in range(D+1) if 0<=J-1-i<=M)
    return total*base*F(comb(N,D)*prod(alpha),2**D)

if __name__=='__main__':
    count=z=rankone=0
    for k in range(2,25):
        for a in parts(k):
            s=len(a);N=k-s;R=sum((x-1)//2 for x in a)
            if s<2:continue
            for J in range(s-1,k):
                x=raw(a,J);y=factor(a,J)
                assert x==y,(a,J,x,y)
                count+=1;z+=x==0
                if R==1:
                    D=J+1-s;h=F((max(a)-1)*(max(a)-2),6)
                    z1=(h*(D-1)*(2*s+D)==N*(N-1)) if D%2 else (h*D*(2*s+D-1)*(s+1)==N*(N-1)*(s-1))
                    assert z1==(x==0),(a,J,x,z1)
                    rankone+=1
    print('PASS',count,'literal exact residue identities;',z,'zeros;',rankone,'rank-one comparisons')
