"""Exact scalar gates for the bounded opposite-complement-degree cubic search.
Run with the six-column output of cone_cubic_opposite_profiles57.cpp.
Standard library only. Agent 57.
"""
from fractions import Fraction as F
from collections import Counter
from math import isqrt
import sys

def prime_table(n):
    s=bytearray(b'\x01')*(n+1);s[:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if s[p]:s[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if s[p]]

def prime_divs(n,primes):
    out=set()
    for p in primes:
        if p*p>n:break
        if n%p==0:
            out.add(p)
            while n%p==0:n//=p
    if n>1:out.add(n)
    return out

def val(x,p):
    if x==0:return float('inf')
    if isinstance(x,int):x=F(x)
    n,d=x.numerator,x.denominator;k=0
    while n%p==0:n//=p;k+=1
    while d%p==0:d//=p;k-=1
    return k

def res(x,p):
    x=F(x);assert x.denominator%p
    return (x.numerator%p)*pow(x.denominator,-1,p)%p

def gate(X,b,a,Y,g,v0,primes):
    f=3;u=X-4;t=F(1,X+Y);w=F(1,u+a+1);v=F(1,v0+b+1);h=F(X,X+Y);eta=1/(h/w+(1-h)/v)
    G=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w);co=1/(1-2*v);c=1/(1-w-v)
    L=G+X*ci+a*c;lam=L-3*ci;gi=lam-ci;go=Go+b*c+v0*co
    D=(1-t-w)*(w+t-2*t*eta/(1+eta));U=(1-2*t)*t/(1+eta)+(w-t)**2;W=(1-2*t)*t/(1+eta)+(v-t)**2;Ccross=(1-2*t)*t/(1+eta)+(w-t)*(v-t)
    Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;delta=D-U;zeta=delta-A;C0=lam*delta-ci*zeta-1;beta=L*U/ci-Q
    s0=zeta-3*ci/L**2;ds=1/L-A;H=Go+b*c+2*v0*co;K=c**2/(H*L**2)
    if s0<=0 or ds<=0:return 'margin'
    if abs(C0)>6*ci*(s0+ci/L**2) and 3*Y<X:return 'independent_rank'
    if F(17,40)*s0 < (1-F(39,10*X))*ds+max(F(0),(1-F(39*b,10*X))*K*a,(1-F(39*(X-b),10*X))*K*(Y-a)):return 'spectral'
    if X*s0<(X-1)*ds+K*a*(X-b):return 'trace'
    # g_o diagonal dominance, subsumes Go-dominance. Every prime with z<r
    # divides either a conductance denominator or the numerator of c_o.
    candidates={2}
    for N in [Go.denominator,c.denominator,co.denominator,co.numerator]:
        candidates.update(prime_divs(N,primes))
    twinres=[]
    for ell in sorted(candidates):
        z=val(go,ell);r=val(co,ell);gam=val(c,ell);alpha=val(ci,ell);la=val(lam,ell);C=max(alpha+(ell==2),la);m0=min(val(D,ell),val(U,ell),val(Q,ell));e=2*gam-z
        if z<r:
            j=val(gi,ell)
            if j<min(alpha,e):
                if m0<-j or val(W,ell)<-2*z+min(r,2*gam-j):return 'diag'
            if e>C:
                j=m0+alpha-C
                if val(W,ell)<-2*z+min(r,2*gam+j):return 'pole'
                if X>10 and val(beta,ell)<e+j-alpha:return 'far'
            if min(la,e)>alpha and val(W,ell)<-2*z+min(r,2*gam+m0):
                if X>6 and s0/9<(1-F(50,9*X))*ds+max(F(0),(1-F(50*b,9*X))*K*a,(1-F(50*(X-b),9*X))*K*(Y-a)):return 'twins'
            # New next-coefficient gate, tested after inherited real/pole gates.
            if ell>2 and X>6 and z==-1 and r>=0 and gam==alpha==0 and la==1 and m0>=0 and val(W,ell)==0 and val(Ccross,ell)>=0:
                kap=res(lam/ell,ell)*res(ell*go,ell)*pow(res(c,ell),-2,ell)%ell
                if kap>min(a,Y-a) or a+3*kap>Y:twinres.append((ell,kap))
    # Four exhaustive alternatives: triangle, shortest square, shortest pentagon,
    # or a tree radius-two ball. Heavy edge witnesses allowed in first three.
    tests=[(F(2,3),F(27,5)),(F(2,3),F(36,5)),(F(28,41),F(9)),(F(280,397),F(3721,397))]
    if X>10 and all((1-k)*s0<(1-theta/X)*ds for k,theta in tests):return 'short_cycle_tree'
    if twinres:return 'twin_next_coefficient:'+','.join('%d/%d'%p for p in twinres)
    return None

def main(path):
    data=[tuple(map(int,l.split())) for l in open(path) if l.strip()]
    # Degrees <= base order, each factored numerator/denominator <= order^2.
    primes=prime_table(max((x[0]+x[3] for x in data),default=2)+1)
    cnt=Counter();out=[]
    for t in data:
        k=gate(*t,primes);cnt[k]+=1
        if k is None:out.append(t)
    print(dict(cnt),file=sys.stderr)
    print('profiles=',len(data),'residual=',len(out),file=sys.stderr)
    for t in out:print(*t)
if __name__=='__main__':main(sys.argv[1])
