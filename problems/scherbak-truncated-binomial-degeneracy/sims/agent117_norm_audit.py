#!/usr/bin/env python3
"""Independent exact finite audit of the defect-two ratio-to-norm reduction.

This is regression evidence only; it does not prove the analytic asymptotic
box-counting argument.
"""
from fractions import Fraction
from math import gcd, isqrt

def divisors(n):
    out=[]
    for d in range(1,isqrt(n)+1):
        if n%d==0:
            out.append(d)
            if d*d!=n: out.append(n//d)
    return sorted(out)

def omega(n):
    out=0; p=2
    while p*p<=n:
        if n%p==0:
            out+=1
            while n%p==0: n//=p
        p=3 if p==2 else p+2
    return out+(n>1)

def sqfree(n):
    k=s=1; p=2
    while p*p<=n:
        j=0
        while n%p==0: n//=p; j+=1
        k*=p**(j//2)
        if j%2: s*=p
        p=3 if p==2 else p+2
    return k,s*n

def ratio_rows(r):
    g=gcd(r,2); a=r//g; e=2//g; b=a+e; s=e*e
    for P in divisors(a*a):
        for Q in divisors(b*b):
            if P<=Q or (e==2 and (P-Q)%4): continue
            A=a*a//P; B=b*b//Q
            en=a*a-Q*A; dn=P*B-a*a
            assert en%s==0 and dn%s==0,(r,P,Q)
            ell,D=en//s,dn//s
            if ell<=0 or D<r+ell+2: continue
            gap=Fraction((P*b-Q*a)**2,s*P*Q)
            assert gap==D-ell-r and gap>Fraction(P,Q)
            yield r,ell,D,P,Q,a,e,A,B

def direct_rows(r):
    K=r*r*(r+2)**2; out=set()
    for h in divisors(K):
        if h>r*r-4 or (r*r-h)%4 or (K//h-r*r)%4: continue
        ell=(r*r-h)//4; D=(K//h-r*r)//4
        if D>=r+ell+2: out.add((r,ell,D))
    return out

def norm_record(row):
    r,ell,D,P,Q,a,e,A,B=row
    u=P-Q; v=B-A; N=u*v; x=P*v; y=u*A; z=x+y; t=2*a+e
    assert u>0 and v>0 and 0<N<x and x==e*e*D
    assert x-y==e*t+N and x*y==N*a*a
    assert z*z==(e*e+N)*(t*t+N) and 0<z<2*x<=8*D
    k,S=sqfree(e*e+N)
    assert k*k*S==e*e+N and z%(k*S)==0
    w=z//(k*S)
    assert w>k and t*t-S*w*w==-N
    assert gcd(S,N)==gcd(S,e*e) and t*t-e*e==S*(w*w-k*k)
    return e,k,S,w,u,N,t,z

def inverse(rec):
    e,k,S,w,u,N,t,z=rec
    assert N==k*k*S-e*e and t*t==S*w*w-N and t>0
    a=(t-e)//2; assert a>0 and (t-e)%2==0
    v=N//u; assert u*v==N
    x=(z+e*t+N)//2; y=(z-e*t-N)//2
    assert 2*x==z+e*t+N and 2*y==z-e*t-N
    assert x%v==0 and y%u==0
    P=x//v; A=y//u; Q=P-u; B=A+v
    assert P*A==a*a and Q*B==(a+e)**2
    r=2*a if e==1 else a
    return r,(a*a-Q*A)//(e*e),(P*B-a*a)//(e*e),P,Q

def check_bijection(R=96):
    count=0; seen=set()
    for r in range(1,R+1):
        rows=list(ratio_rows(r))
        got={(x[0],x[1],x[2]) for x in rows}
        assert got==direct_rows(r),(r,got^direct_rows(r))
        for row in rows:
            rec=norm_record(row); key=rec[:5]
            assert key not in seen,("noninjective",row,rec)
            seen.add(key); assert inverse(rec)==row[:5]; count+=1
    return count,len(seen)

def check_roots(Nmax=512):
    tested=0
    for e in (1,2):
        for N in range(1,Nmax+1):
            _,S=sqfree(N+e*e); assert gcd(S,N)==gcd(S,e*e)
            total=0
            for c in divisors(N):
                if N%(c*c): continue
                n=N//(c*c)
                roots=sum((R*R-S)%n==0 for R in range(n)) if n>1 else 1
                assert roots<=4*2**omega(n),(e,N,c,n,S,roots)
                total+=roots; tested+=1
            assert total<=4*len(divisors(N)),(e,N,total)
    return tested

def check_units(Nmax=160,Tmax=1200):
    points=pairs=0
    for e in (1,2):
        for N in range(1,Nmax+1):
            _,S=sqfree(N+e*e)
            if S==1: continue
            classes={}
            for t in range(1,Tmax+1):
                q,rem=divmod(t*t+N,S)
                if rem: continue
                w=isqrt(q)
                if w*w!=q: continue
                c=gcd(t,w); T=t//c; W=w//c; n=N//(c*c)
                assert gcd(W,n)==1
                R=(T*pow(W,-1,n))%n if n>1 else 0
                old=classes.setdefault((c,R),[])
                for T0,W0 in old:
                    xn=S*W*W0-T*T0; yn=T*W0-T0*W
                    assert xn%n==0 and yn%n==0
                    X=xn//n; Y=yn//n
                    assert X*X-S*Y*Y==1
                    if (T,W)!=(T0,W0):
                        assert X>=2,(e,N,S,c,R,T,W,T0,W0,X,Y)
                        pairs+=1
                old.append((T,W)); points+=1
    return points,pairs

def check_e_roots(Lmax=10000):
    tested=0
    for e in (1,2):
        for L in range(1,Lmax+1):
            roots=sum((t*t-e*e)%L==0 for t in range(L)) if L>1 else 1
            assert roots<=8*2**omega(L),(e,L,roots)
            tested+=1
    return tested

def check_dyadic_bins(Bmax=128):
    tested=0
    for K in (2**j for j in range(8)):
        for W in (2**j for j in range(8)):
            for k in range(K,2*K):
                for w in range(W,2*W):
                    if w>=2*k:
                        assert W>=2*K
                        assert w*w-k*k >= 3*W*W//4
                        assert K<=W
                    else:
                        assert W<4*K
                    tested+=1
    return tested

if __name__=="__main__":
    a,b=check_bijection(); c=check_roots(); d,e=check_units(); f=check_e_roots(); g=check_dyadic_bins()
    print(f"PASS: {a} exact ratio rows; {b} distinct norm keys; {c} local root counts; {d} primitive Pell points; {e} pairwise unit-spacing checks; {f} t^2=e^2 residue counts; {g} dyadic-bin geometry checks")
    print("Finite regression only: no asymptotic box-counting claim is inferred.")
