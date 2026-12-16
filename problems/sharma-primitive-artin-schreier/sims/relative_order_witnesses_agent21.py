"""Exact relative-order witness verification, standard library only."""
import json, math
from pathlib import Path
from fractions import Fraction
def mul(a,b,p,g):
    n=len(g)-1; w=(n*(p-1)**2).bit_length()+1; mask=(1<<w)-1
    ai=bi=0
    for x in reversed(a): ai=(ai<<w)|x
    for x in reversed(b): bi=(bi<<w)|x
    v=ai*bi; c=[]
    for i in range(2*n-1): c.append((v&mask)%p); v>>=w
    terms=[(i,x) for i,x in enumerate(g[:-1]) if x]
    for i in range(2*n-2,n-1,-1):
        x=c[i]
        if x:
            for j,y in terms: c[i-n+j]=(c[i-n+j]-x*y)%p
    return tuple(c[:n])
def power(a,k,p,g):
    n=len(g)-1; b=(1,)+(0,)*(n-1)
    while k:
        if k&1: b=mul(a,b,p,g)
        k>>=1
        if k: a=mul(a,a,p,g)
    return b
def gcdpoly(a,b,p):
    a,b=list(a),list(b)
    while a and not a[-1]: a.pop()
    while b and not b[-1]: b.pop()
    while b:
        inv=pow(b[-1],-1,p)
        while len(a)>=len(b):
            v=a[-1]*inv%p; j=len(a)-len(b)
            for i,x in enumerate(b): a[i+j]=(a[i+j]-v*x)%p
            while a and not a[-1]: a.pop()
        a,b=b,a
    return a
def ec_add(P,Q,a,n):
    if P is None:return Q
    if Q is None:return P
    x,y=P;u,v=Q
    if x==u:
        if (y+v)%n==0:return None
        assert y==v
        slope=(3*x*x+a)*pow(2*y,-1,n)%n
    else:slope=(v-y)*pow(u-x,-1,n)%n
    w=(slope*slope-x-u)%n
    return w,(slope*(x-w)-y)%n
def ec_mult(k,P,a,n):
    R=None
    while k:
        if k&1:R=ec_add(R,P,a,n)
        k//=2
        if k:P=ec_add(P,P,a,n)
    return R
def prime_cert(n,certs,seen):
    if n in seen:return
    if n<10**8:
        assert n>=2 and all(n%d for d in range(2,math.isqrt(n)+1))
    else:
        row=certs[str(n)]
        if len(row)==2:row=["P",*row]
        if row[0]=="P":
            _,a,fs=row; F=1
            for l,e in fs.items():
                l=int(l); assert 2<=l<n and e>=1
                prime_cert(l,certs,seen); F*=l**e
                assert math.gcd(pow(a,(n-1)//l,n)-1,n)==1
            assert (n-1)%F==0 and F*F>n and pow(a,n-1,n)==1
        else:
            assert row[0]=="E" and math.gcd(n,6)==1
            _,a,b,P,q=row;x,y=P
            assert 0<=x<n and 0<=y<n and (y*y-x*x*x-a*x-b)%n==0
            assert math.gcd(4*a*a*a+27*b*b,n)==1
            assert (math.isqrt(math.isqrt(n))+2)**2<q<n
            prime_cert(q,certs,seen)
            assert ec_mult(q,tuple(P),a,n) is None
    seen.add(n)
def modpoly(p,n,f):
    g=[0]*(n*p+1)
    for i,a in enumerate(f):
        for k in range(i+1):
            j=i+(p-1)*k; g[j]=(g[j]+a*(-1)**i*math.comb(i,k))%p
    return tuple(g)
def verify(p,n,f,factors,certs):
    assert p>=3 and n in (2,4) and len(f)==n+1 and f[-1]==1 and f[0]!=0
    assert all(0<=a<p for a in f)
    M=p**(n*p)-1; r=M; seen=set(); prime_cert(p,certs,seen)
    for l in sorted(set(factors)):
        prime_cert(l,certs,seen); assert r%l==0
        while r%l==0:r//=l
    assert r==1
    g=modpoly(p,n,f);assert g[-1]==1 and g[0]!=0
    N=n*p;x=(0,1)+(0,)*(N-2);one=(1,)+(0,)*(N-1)
    assert power(x,M,p,g)==one
    for l in (2,p):
        y=power(x,p**(N//l),p,g)
        assert len(gcdpoly(g,[(a-b)%p for a,b in zip(y,x)],p))==1
    for l in sorted(set(factors)):assert power(x,M//l,p,g)!=one
def T(m,h):
    return sum(math.comb(m,i)*2**i*math.comb(h,i) for i in range(min(m,h)+1))
def criterion(p,n,factors):
    q=p**n;B=q-1;R=[l for l in factors if (B//(p-1))%l==0]
    h=(p-1)//2 if n==2 else (p-1)//4
    Qs=[(p**p-1)//(p-1),(p**p+1)//(p+1)]
    Ls=[math.comb(p+h,h),T(p,h)]
    if n==4:Qs.append((p**(2*p)+1)//(p*p+1));Ls.append(T(2*p,(p-1)//2))
    assert math.prod(Qs)==(q**p-1)//B
    rho=math.prod(Fraction(l-1,l) for l in R)
    lower=rho*(q-(2**len(R)-1)*p**(n//2))
    lower=max(lower,p*(rho*(B//(p-1))-(p**(n-1)-1)//(p-1)))
    if n==2:lower=p*rho*(p+1)
    for mask in range(1<<len(R)):
        e=[l for i,l in enumerate(R) if mask>>i&1]
        s=[l for i,l in enumerate(R) if not(mask>>i&1)]
        de=1-sum(Fraction(1,l) for l in s)
        if de>0:
            re=math.prod(Fraction(l-1,l) for l in e);W=2**len(e)
            lower=max(lower,re*(de*(q-(W-1)*p**(n//2))-W*p**(n//2)*sum(Fraction(l-1,l) for l in s)))
    bad=[l for Q,L in zip(Qs,Ls) for l in factors if Q%l==0 and Q//l>=L]
    A=(p-2)*p**(n//2)-1
    upper=sum(Fraction(q,l)+Fraction(l-1,l)*A for l in bad)
    return lower,upper,bad
if __name__=="__main__":
    for name in ("relative_order_witnesses_agent21.json","relative_order_extra_agent21.json"):
        data=json.loads(Path(__file__).with_name(name).read_text())
        for c in data["cases"]:
            verify(c["p"],c["n"],c["f"],c["factors"],data["certs"])
            lo,up,bad=criterion(c["p"],c["n"],c["factors"])
            print("PASS",c["p"],c["n"],"sieve",lo>up,"nonautomatic",len(bad))
