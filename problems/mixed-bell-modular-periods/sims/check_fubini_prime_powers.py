#!/usr/bin/env python3
"""Independent exact finite arithmetic tests of A80 mixed-Fubini dynamics.
No observed-prefix period guess: polynomial remainder in the reversible OGF
quotient proves each tested period, and tests every prime divisor for minimality.
"""
from math import factorial, comb
from random import Random

def trim(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a

def add(a,b,q):
    c=a+[0]*max(0,len(b)-len(a))
    for i,v in enumerate(b):c[i]=(c[i]+v)%q
    return trim(c)

def mul(a,b,q):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        if u:
            for j,v in enumerate(b):
                if v:c[i+j]=(c[i+j]+u*v)%q
    return trim(c)

def divmod_poly(a,b,q):
    a=a[:];r=[0]*max(1,len(a)-len(b)+1);u=pow(b[-1],-1,q)
    while len(a)>=len(b) and a!=[0]:
        i=len(a)-len(b);v=a[-1]*u%q;r[i]=v
        for j,w in enumerate(b):a[i+j]=(a[i+j]-v*w)%q
        trim(a)
    return trim(r),a

def vp(x,p):
    if x==0:raise ValueError('zero valuation')
    v=0
    while x%p==0:x//=p;v+=1
    return v

def dlog(m,p):
    d=0
    while m>=p:m//=p;d+=1
    return d

def predicted_period(p,a,m):
    if p==2 and m<2:return 1 if a==1 else 2**max(1,a-4)
    if p==2 and m<4:return 2**max(1,a-3)
    return (p-1)*p**(a-1+dlog(m,p))

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1
    if n>1:yield n

def rational_parts(p,a,m):
    q=p**a;j=m;c=1;cs=[]
    while c:cs.append(c);j+=1;c=c*j%q
    J=j-1;U=[1];V=[1];numer=[0]
    for j in range(J+1):
        if j:
            if j%p:
                fac=[1,(-j)%q];U=mul(U,fac,q);numer=mul(numer,fac,q)
            else:
                V=mul(V,trim([pow(j,e,q) for e in range(a)]),q)
        if j>=m:numer=add(numer,[0]*j+[(v*cs[j-m])%q for v in V],q)
    transient,A=divmod_poly(numer,U,q)
    return transient,A,U

def exact_period_test(p,a,m,A,U):
    q=p**a;T=predicted_period(p,a,m)
    if U==[1]:assert T==1 and A==[0];return
    def mulmod(x,y):return divmod_poly(mul(x,y,q),U,q)[1]
    def period(n):
        X=divmod_poly([0,1],U,q)[1];r=A
        while n:
            if n&1:r=mulmod(r,X)
            n//=2
            if n:X=mulmod(X,X)
        return r==A
    assert period(T),(p,a,m,T,'not a period')
    for r in prime_factors(T):assert not period(T//r),(p,a,m,T,r,'not least')

def transient_formula(p,a,m):
    q=p**a;fact=factorial(m);v=vp(fact,p);P=p**v;Q=q*P;b=pow(2,p,Q)
    unit=fact//P
    # coefficients of sum_{j<m}(y-1)^j, by iterative polynomial multiplication
    D=[0]*m;row=[1]
    for j in range(m):
        for i,c in enumerate(row):D[i]=(D[i]+c)%Q
        row=mul(row,[Q-1,1],Q)
    # exact numerator J_n using the ordinary recurrence
    s=[1];out=[];t=m//p
    for n in range(t+a):
        J=sum(pow(b-1,n-k,Q)*factorial(k)*s[k] for k in range(n+1))%Q
        W=pow(2,p-1,Q)*pow(p,n,Q)*J*pow(pow(b-1,n+1,Q),-1,Q)%Q
        C=(W-sum(D[i]*pow(i,n,Q) for i in range(0,m,p)))%Q
        assert C%P==0,(p,a,m,n,'not divisible')
        out.append((C//P)*pow(unit,-1,q)%q)
        s=[0]+[(k*(s[k] if k<len(s) else 0)+s[k-1])%Q for k in range(1,len(s)+1)]
    return trim(out)

def check_case(p,a,m):
    C,A,U=rational_parts(p,a,m)
    exact_period_test(p,a,m,A,U)
    D=transient_formula(p,a,m)
    assert C==D,(p,a,m,C,D)
    N=0 if C==[0] else len(C);t=m//p;r=m%p
    assert N<=t+a
    # Sharp leading valuation and saturation criterion, independently from C.
    Ustar=1
    for i in range(1,m+1):
        if i%p:Ustar=Ustar*i%p
    S=[1]
    for n in range(t+a):
        if n>=t:
            L=n-t;v=C[n] if n<len(C) else 0
            assert v%(p**L)==0
            if p==2:want=r*S[t]%p
            else:
                c=1;want=0
                for j in range(t,n+1):
                    want=(want+c*S[j])%p;c=c*(j+1)%p
                if r%2:want=(want-S[t])%p
            assert v//(p**L)*Ustar%p==want,(p,a,m,n,v,want)
        S=[0]+[(j*(S[j] if j<len(S) else 0)+S[j-1])%p for j in range(1,len(S)+1)]
    if p==2:
        if m==0:assert N==max(0,a-1)
        if m==1:assert N==max(1,a-1)
        if m==2:assert N==a
        if m==3:assert N==a+1
    return N

def check_universal(q,m,n):
    # Apply successive E-j directly to literal weighted Stirling sums.
    top=n+q
    def values(k):
        s=[1];v=[]
        for i in range(top+1):
            c=1;z=0
            for j in range(k,i+1):
                z=(z+c*s[j])%q;c=c*(j+1)%q
            v.append(z)
            s=[0]+[(j*(s[j] if j<len(s) else 0)+s[j-1])%q for j in range(1,len(s)+1)]
        return v
    v=values(m)
    for j in range(q):v=[(v[i+1]-j*v[i])%q for i in range(len(v)-1)]
    w=values(m-q) if m>=q else [0]*(top+1)
    assert v==w[:n+1],(q,m,n)

if __name__=='__main__':
    count=0
    for p,maxa,maxm in [(2,8,45),(3,5,45),(5,4,35),(7,3,30),(11,3,24),(13,2,20)]:
        for a in range(1,maxa+1):
            for m in range(maxm+1):check_case(p,a,m);count+=1
        print('prime',p,'PASS',count,flush=True)
    rng=Random(20261205)
    for _ in range(100):
        p=rng.choice([2,3,5,7,11,13,17,19,23,29]);a=rng.randint(1,5);m=rng.randint(0,100)
        check_case(p,a,m);count+=1
    ucount=0
    for q in range(2,31):
        for m in (0,1,q-1,q,q+1,2*q-1,2*q,2*q+1):check_universal(q,m,15);ucount+=1
    print('PASS',count,'exact least-period + transient cases;',ucount,'universal operator vectors')
