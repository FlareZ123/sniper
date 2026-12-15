"""Independent exact scalar gate evaluator for the bounded cubic cone profiles."""
from fractions import Fraction as F
from math import isqrt
from collections import Counter
from multiprocessing import Pool
import sys

def prime_table(n):
    s=bytearray(b'\x01')*(n+1);s[:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if s[p]:s[p*p:n+1:p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if s[p]]

def factors(n):
    for p in PRIMES:
        if p*p>n:break
        if n%p==0:
            yield p
            while n%p==0:n//=p
    if n>1:yield n

def vp(q,p):
    if not q:return float('inf')
    q=F(q);a,b=q.numerator,q.denominator;k=0
    while a%p==0:a//=p;k+=1
    while b%p==0:b//=p;k-=1
    return k

def residue(q,p):
    q=F(q);return q.numerator*pow(q.denominator,-1,p)%p

def data(T):
    X,b,a,Y,g,v0=T;u=X-4;n=X+Y;d=u+a+1;e=v0+b+1
    t,w,v,h=F(1,n),F(1,d),F(1,e),F(X,n)
    eta=F(n,X*d+Y*e)
    Gi,Go=F(n*d,n*d-d-n),F(n*e,n*e-e-n)
    ci,co,c=F(d,d-2),F(e,e-2),F(d*e,d*e-d-e)
    L=Gi+X*ci+a*c;lam=L-3*ci;gi=lam-ci;go=Go+b*c+v0*co
    D=(1-t-w)*(w+t-2*t*eta/(1+eta));J0=(1-2*t)*t/(1+eta)
    U=J0+(w-t)**2;W=J0+(v-t)**2;cross=J0+(w-t)*(v-t)
    Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;delta=D-U;zeta=delta-A
    s=zeta-3*ci/L**2;ds=1/L-A;K=c*c/((go+v0*co)*L**2)
    C0=lam*delta-ci*zeta-1;beta=L*U/ci-Q
    return locals()

def gate(T):
    X,b,a,Y,g,v0=T
    dct=data(T)
    s,ds,K,ci,L,C0=[dct[k] for k in ('s','ds','K','ci','L','C0')]
    if s<=0 or ds<=0:return 'margin'
    if 3*Y<X and abs(C0)>6*ci*(s+ci/L**2):return 'rank'
    def rayleigh(k,theta,cross=True):
        rhs=(1-theta/X)*ds
        if cross:rhs+=K*max(F(0),a*(1-theta*b/X),(Y-a)*(1-theta*(X-b)/X))
        return (1-k)*s<rhs
    if rayleigh(F(23,40),F(39,10)):return 'spectral'
    if X*s<(X-1)*ds+K*a*(X-b):return 'trace'
    Go,c,co,lam,go,gi,D,U,W,Q,cross,beta=[dct[k] for k in ('Go','c','co','lam','go','gi','D','U','W','Q','cross','beta')]
    primes={2}
    for n in (Go.denominator,c.denominator,co.denominator,co.numerator):primes.update(factors(n))
    for p in sorted(primes):
        z,r=vp(go,p),vp(co,p)
        if z>=r:continue
        gamma,alpha,lamv=vp(c,p),vp(ci,p),vp(lam,p)
        e=2*gamma-z;C=max(alpha+(p==2),lamv)
        m=min(vp(D,p),vp(U,p),vp(Q,p));wv=vp(W,p)
        def opposite(j):return wv<min(r,2*gamma+j)-2*z
        j0=vp(gi,p)
        if j0<min(alpha,e) and (m<-j0 or opposite(-j0)):return 'diag'
        if e>C:
            j=m+alpha-C
            if opposite(j):return 'lift'
            if X>10 and vp(beta,p)<e+j-alpha:return 'far'
        if min(lamv,e)>alpha and opposite(m) and X>6 and rayleigh(F(8,9),F(50,9)):return 'twins'
        if p>2 and X>6 and z==-1 and r>=0 and gamma==alpha==0 and lamv==1 and m>=0 and wv==0 and vp(cross,p)>=0:
            kap=residue(lam/p,p)*residue(p*go,p)*pow(residue(c,p),-2,p)%p
            if kap>min(a,Y-a) or a+3*kap>Y:return 'twin_digit'
    tests=[(F(2,3),F(27,5)),(F(2,3),F(36,5)),(F(28,41),F(9)),(F(280,397),F(3721,397))]
    if X>10 and all(rayleigh(k,theta,False) for k,theta in tests):return 'short_cycle_tree'
    # Universal-cover refinement: positivity from either sign convention.
    q0=min(1-(1-F(2,X))*ds/s-(1-F(2*b,X))*K*a/s,
           1-(1-F(2,X))*ds/s-(1-F(2*(X-b),X))*K*(Y-a)/s)
    if X>22 and q0<F(1,2) and F(15,79)*s<(1-F(22,X))*ds:return 'positive_cover'
    return 'residual'

def chunk(rows):
    c=Counter();out=[];large=Counter();small=Counter()
    for row in rows:
        k=gate(row);c[k]+=1
        if row[0]>=80000:large[k]+=1
        if row[1]<=12 or row[0]>=21*row[1]:small[k]+=1
        if k=='residual':out.append(row)
    return c,out,large,small

def init_worker(primes):
    global PRIMES
    PRIMES=primes

def main(path,workers):
    rows=[tuple(map(int,l.split())) for l in open(path) if l.strip()]
    assert len(rows)==len(set(rows))
    primes=prime_table(max((r[0]+r[3] for r in rows),default=2)+1)
    chunks=[rows[i:i+1000] for i in range(0,len(rows),1000)]
    allc=Counter();res=[];large=Counter();small=Counter()
    with Pool(workers,initializer=init_worker,initargs=(primes,)) as pool:
        for c,out,l,s in pool.imap_unordered(chunk,chunks):allc.update(c);res.extend(out);large.update(l);small.update(s)
    print('counts:',sorted(allc.items()));print('large:',sorted(large.items()));print('small/lower-density:',sorted(small.items()));print('residual:',sorted(res));return res
if __name__=='__main__':
    rows=main(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 4)
    assert sorted(rows)==[(44,19,855,1980,1551,428),(248,92,1219,3286,2820,465)], rows
