"""Exact regression for the smooth-boundary residual identities.

No floating-point claims. All arithmetic is rational; s is the negative
characteristic-root ratio. Tests the residuals against the independent path
recurrence and verifies finite telescoping at rational complex-free arguments,
as well as finite Taylor coefficients using independent formal-series arithmetic.
The boundary analysis and differential transcendence theorem are analytic.
"""
from fractions import Fraction as F

def paths(p,n):
    q=1-p
    a=[F(1),F(1)]
    for j in range(2,n+1):
        a.append(q*a[-1]+p*q*a[-2])
    return a[:n+1]

def add(a,b):
    return [x+y for x,y in zip(a,b)]
def sub(a,b):
    return [x-y for x,y in zip(a,b)]
def scale(a,c):
    return [x*c for x in a]
def mul(a,b):
    n=len(a)
    out=[F(0)]*n
    ia=[(j,x) for j,x in enumerate(a) if x]
    ib=[(j,x) for j,x in enumerate(b) if x]
    for j,x in ia:
        for k,y in ib:
            if j+k<n: out[j+k]+=x*y
    return out
def monomial(c,k,n):
    out=[F(0)]*n
    if k<n: out[k]=c
    return out
def div(a,b):
    n=len(a)
    out=[F(0)]*n
    ib=[(j,x) for j,x in enumerate(b) if j and x]
    for j in range(n):
        out[j]=(a[j]-sum(x*out[j-k] for k,x in ib if k<=j))/b[0]
    return out

def params(s):
    p=s/(1-s+s*s)
    q=1-p
    lam=(1-s)/(1-s+s*s)
    u=1/(1-s*s)
    beta=1/(1+s)
    gamma=beta*beta/u-1
    return p,q,lam,u,beta,gamma

def coeffs(s,k):
    p,q,l,u,beta,gamma=params(s)
    g=u*(1-s**(2*k+2))
    b=beta*(1-(-s)**(k+1))
    return g,b

def exact_checks():
    signs=0; telescope=0; series=0; norms=0
    for s in [F(1,11),F(1,5),F(1,3),F(1,2),F(2,3),F(3,4),F(9,10),F(19,20)]:
        p,q,lam,u,beta,gamma=params(s)
        a=paths(p,82)
        for k in range(1,40):
            g,b=coeffs(s,k); gp,bp=coeffs(s,k+1)
            assert g==a[2*k]/lam**(2*k)
            assert b==q*a[k-1]/lam**k
            assert gp-g==s**(2*k+2)
            assert bp-b==(-s)**(k+1)
            assert b*b-(gamma+1)*g==2*beta*beta*(s**(2*k+2)-(-s)**(k+1))
            norms+=5
            for t in [F(0),F(1,7),F(-1,5),F(2,3),F(-3,4),F(11,10),F(-6,5),F(1),F(-1)]:
                x=b*t**k; y=bp*t**(k+1)
                c=g*t**(2*k); d=gp*t**(2*k+2)
                N=(1-t*t)*(1+y)*(x+c)-(1+t)*((1+x)*(1-d)-(1+y)*(1-c))-t*gamma*(c-d)
                e=y-t*x; f=d-t*t*c; h=x*x-(gamma+1)*c
                assert N==(1-t*t)*t*h+e*(1+t)*(1+(1-t)*x-t*c)+f*((1+t)*(1+x)+t*gamma)
                assert e==(-s)**(k+1)*t**(k+1)
                assert f==s**(2*k+2)*t**(2*k+2)
                assert h==2*beta*beta*(s**(2*k+2)-(-s)**(k+1))*t**(2*k)
                # Cross residual numerator.
                C=g*t**k; D=gp*t**(k+1)
                assert (1-t)*C-(C-D)==(gp-g)*t**(k+1)
                # Leading cancellation at a self pole: the neighboring c's
                # are replaced by t^-2,t^2; exact after clearing t^2.
                r=(-s)**k; X=t**k
                assert (beta*(1-r)*X*t+1)*(1-t*t)+(1+beta*(1-s*s*r)*X*t)*(t*t-1)==-beta*(1-s*s)*r*X*t*(1-t*t)
                signs+=6
        for t in [F(1,7),F(-1,5),F(2,3),F(-3,4),F(11,10),F(-6,5)]:
            for K in [1,2,7,17,31]:
                sk=F(0); jk=F(0); ck=F(0); hk=F(0)
                bad=False
                for k in range(1,K+1):
                    g,b=coeffs(s,k); gp,bp=coeffs(s,k+1)
                    x=b*t**k;y=bp*t**(k+1);c=g*t**(2*k);d=gp*t**(2*k+2)
                    C=g*t**k;D=gp*t**(k+1)
                    if c==1 or d==1 or C==1 or D==1: bad=True;break
                    V=(1+x)/(1-c);Vp=(1+y)/(1-d)
                    W=1/(1-c);Wp=1/(1-d)
                    sk+=Vp*(V-1)
                    jk+=((1-t*t)*(1+y)*(x+c)-(1+t)*((1+x)*(1-d)-(1+y)*(1-c))-t*gamma*(c-d))/((1-c)*(1-d))
                    ck+=C/((1-C)*(1-D))
                    hk+=(gp-g)*t**(k+1)/((1-C)*(1-D))
                if bad: continue
                g1,b1=coeffs(s,1); gn,bn=coeffs(s,K+1)
                V1=(1+b1*t)/(1-g1*t*t); VN=(1+bn*t**(K+1))/(1-gn*t**(2*K+2))
                W1=1/(1-g1*t*t); WN=1/(1-gn*t**(2*K+2))
                assert (1-t*t)*sk==(1+t)*(V1-VN)+t*gamma*(W1-WN)+jk
                assert (1-t)*ck==1/(1-g1*t)-1/(1-gn*t**(K+1))+hk
                telescope+=2

        # Exact formal coefficients; no numerical sampling here. The full
        # truncated series and the residual+boundary rational functions
        # are computed by different expressions.
        n=27
        one=monomial(F(1),0,n);T=monomial(F(1),1,n);T2=monomial(F(1),2,n)
        I=sub(one,T2); P=add(one,T); Q=sub(one,T)
        SS=[F(0)]*n; JJ=[F(0)]*n; CC=[F(0)]*n; HH=[F(0)]*n
        for k in range(1,n):
            g,b=coeffs(s,k); gp,bp=coeffs(s,k+1)
            x=monomial(b,k,n);y=monomial(bp,k+1,n)
            c=monomial(g,2*k,n);d=monomial(gp,2*k+2,n)
            den=mul(sub(one,c),sub(one,d))
            SS=add(SS,div(mul(add(one,y),add(x,c)),den))
            e=monomial((-s)**(k+1),k+1,n)
            f=monomial(s**(2*k+2),2*k+2,n)
            h=monomial(2*beta*beta*(s**(2*k+2)-(-s)**(k+1)),2*k,n)
            N=add(add(mul(mul(I,T),h),mul(mul(e,P),sub(add(one,mul(Q,x)),mul(T,c)))),mul(f,add(mul(P,add(one,x)),scale(T,gamma))))
            JJ=add(JJ,div(N,den))
            C=monomial(g,k,n);D=monomial(gp,k+1,n)
            denC=mul(sub(one,C),sub(one,D))
            CC=add(CC,div(C,denC))
            HH=add(HH,div(monomial(gp-g,k+1,n),denC))
        g1,b1=coeffs(s,1)
        V1=div(add(one,scale(T,b1)),sub(one,scale(T2,g1)))
        W1=div(one,sub(one,scale(T2,g1)))
        reconstructed=add(add(mul(P,sub(V1,one)),scale(mul(T,sub(W1,one)),gamma)),JJ)
        assert mul(I,SS)==reconstructed
        assert mul(Q,CC)==add(sub(div(one,sub(one,scale(T,g1))),one),HH)
        series+=2*n
    print(f"PASS: {norms} exact recurrence/normalization identities; {signs} residual and leading-cancellation identities; {telescope} finite telescoping identities; {series} independently reconstructed formal coefficients.")

if __name__=="__main__":
    exact_checks()
