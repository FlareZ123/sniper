"""Exact post-factor-free gates for the large-cycle arithmetic search."""
from fractions import Fraction as F
from collections import Counter
from functools import lru_cache
import sys

@lru_cache(None)
def prime_divs(n):
    out=set()
    p=2
    while p*p<=n:
        if n%p==0:
            out.add(p)
            while n%p==0:n//=p
        p=3 if p==2 else p+2
    if n>1:out.add(n)
    return out

def val(x,p):
    if not x:return float('inf')
    x=F(x);n,d=x.numerator,x.denominator;k=0
    while n%p==0:n//=p;k+=1
    while d%p==0:d//=p;k-=1
    return k

def gate(X,b,a,Y,g,v0):
    u=X-3;t=F(1,X+Y);w=F(1,u+a+1);v=F(1,v0+b+1);h=F(X,X+Y);eta=1/(h/w+(1-h)/v)
    Gi=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w);co=1/(1-2*v);c=1/(1-w-v)
    L=Gi+X*ci+a*c;lam=L-2*ci;gi=lam-ci;go=Go+b*c+v0*co
    D=(1-t-w)*(w+t-2*t*eta/(1+eta));U=(1-2*t)*t/(1+eta)+(w-t)**2
    W=(1-2*t)*t/(1+eta)+(v-t)**2
    Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;delta=D-U;zeta=delta-A
    s0=zeta-2*ci/L**2;ds=1/L-A
    H=Go+b*c+2*v0*co;K=c*c/(H*L**2)
    if s0<=0 or ds<=0:return 'margin'
    if ds>=20*s0/X**2:return 'fourier'
    if X*s0<(X-1)*ds+K*a*(X-b):return 'trace'
    candidates={2}
    for N in [Go.denominator,c.denominator,co.denominator,co.numerator]:candidates.update(prime_divs(N))
    for p in sorted(candidates):
        z=val(go,p);r=val(co,p);gam=val(c,p);alpha=val(ci,p);la=val(lam,p);m0=min(val(D,p),val(U,p),val(Q,p));e=2*gam-z;wv=val(W,p)
        if z>=r:continue
        j=val(gi,p)
        if j<min(alpha,e):
            if m0<-j or wv<-2*z+min(r,2*gam-j):return 'diag'
        if e>alpha:
            j=m0+min(la,alpha)-alpha
            if wv<-2*z+min(r,2*gam+j):return 'private_pole'
        if X%2:
            j=m0-(p==2)
            if wv<-2*z+min(r,2*gam+j):return 'odd_pole'
    return None

def main(path):
    cnt=Counter()
    for line in open(path):
        if not line.strip():continue
        t=tuple(map(int,line.split()));k=gate(*t);cnt[k]+=1
        if k is None:print(*t)
    print(dict(cnt),file=sys.stderr)
    print('profiles=',sum(cnt.values()),'residual=',cnt[None],file=sys.stderr)
if __name__=='__main__':main(sys.argv[1])
