#!/usr/bin/env python3
"""Exact rational-OGF verification of weighted mixed Fubini/Bell totals.
Uses literal weights by a factorial recurrence (not the period proof).
Each period and prime-divisor shortening is decided in the unit-denominator
quotient, and the complete transient polynomial is computed independently.
"""
from check_fubini_prime_powers import trim, add, mul, divmod_poly, vp, prime_factors, transient_formula, predicted_period
from random import Random

def fubini_period(a):
    return 1 if a<=1 else 2**max(1,a-4)

def total_period(p,a,l,kind):
    if l==0:
        return 1 if kind==2 else predicted_period(p,a,0)
    v=vp(l,p);assert v>=1
    if p>2:
        if kind==2:
            return 1 if a<=v else (p-1)*p**(a-v-1)
        return (p-1)*p**(a-1)
    if kind<2:
        if v==1 and a>=5:return 2**(a-3)
        return fubini_period(a)
    if v>=2:return fubini_period(a-v)
    if a<=3 or (a==4 and l//2%4==3):return 1
    return 2**max(1,a-3)

def parts(p,a,l):
    q=p**a
    # W_j = j! sum_{m<=j} l^m/m!.  The constant-in-m part is j!.
    # W_j, W_j-l^j and W_j-l^j-j! vanish once v_p(j!)>=a for p|l.
    U=[1];V=[1];N=[[0],[0],[0]];w=1;f=1;lj=1;j=0
    while f:
        if j:
            if j%p:
                fac=[1,(-j)%q];U=mul(U,fac,q);N=[mul(n,fac,q) for n in N]
            else:V=mul(V,trim([pow(j,e,q) for e in range(a)]),q)
        ws=(w,(w-lj)%q,(w-lj-f)%q if j else 0)
        for k,c in enumerate(ws):N[k]=add(N[k],[0]*j+[c*v%q for v in V],q)
        j+=1;lj=lj*l%q;f=f*j%q;w=(j*w+lj)%q
    assert w==0 and lj==0
    return [divmod_poly(n,U,q) for n in N],U

def exact_period(p,a,l,k,A,U):
    q=p**a;T=total_period(p,a,l,k)
    if U==[1]:assert T==1 and A==[0];return
    def mulmod(x,y):return divmod_poly(mul(x,y,q),U,q)[1]
    def period(n):
        X=divmod_poly([0,1],U,q)[1];r=A
        while n:
            if n&1:r=mulmod(r,X)
            n//=2
            if n:X=mulmod(X,X)
        return r==A
    assert period(T),(p,a,l,k,T,'not a period')
    for r in prime_factors(T):assert not period(T//r),(p,a,l,k,T,r,'not least')

def transient_parts(p,a,l):
    q=p**a
    if l==0:
        return [transient_formula(p,a,0),transient_formula(p,a,1),[0]]
    v=vp(l,p);T=[0];C=[0];J=[0]
    for m in range(1+(a-1)//v):
        val=m*v
        r=transient_formula(p,a-val,m)
        T=add(T,[pow(l,m,q)*x%q for x in r],q)
        w=pow(l,m)*(m+1);val=vp(w,p)
        if val<a:
            r=transient_formula(p,a-val,m+1)
            c=[w*x%q for x in r]
            C=add(C,c,q)
            if m:J=add(J,c,q)
    return [T,C,J]

def check(p,a,l):
    ps,U=parts(p,a,l);ts=transient_parts(p,a,l)
    for k,(C,A) in enumerate(ps):
        exact_period(p,a,l,k,A,U)
        assert C==ts[k],(p,a,l,k,C,ts[k])
    lens=[0 if C==[0] else len(C) for C,_ in ps]
    if p==2:
        v=vp(l,p) if l else a+1
        u=l//(2**v) if l else 1
        expectT=0 if a==1 or (a==2 and v==1) else a-1
        if v>=2:expectC=max(1,a-1)
        elif a<=4:expectC=1
        elif a==5:expectC=1 if u%4==1 else 2
        else:expectC=2*((a-2)//2)
        if v==1:expectJ=0 if a<=2 else a-1
        elif v==2:
            if a<=3:expectJ=0
            else:
                ns=[n for n in range(1,a-4) if n%2==int(u%4==1)]
                expectJ=1+max(ns,default=0)
        else:expectJ=max(0,a-v-1)
        assert lens==[expectT,expectC,expectJ],(p,a,l,lens,[expectT,expectC,expectJ])
    else:
        v=vp(l,p) if l else a+1
        assert lens[0]<=a and lens[1]<=a and lens[2]<=max(0,a-v),(p,a,l,lens)
    return lens

def check_universal(q,l,n):
    v=[];s=[1];w=[1];f=[1];pows=[1]
    for j in range(1,n+q+1):
        pows.append(l*pows[-1]%q);f.append(j*f[-1]%q);w.append((j*w[-1]+pows[-1])%q)
    for i in range(n+q+1):
        v.append([sum(s[j]*w[j] for j in range(i+1))%q,
                  sum(s[j]*(w[j]-pows[j]) for j in range(i+1))%q,
                  sum(s[j]*(w[j]-pows[j]-f[j]) for j in range(1,i+1))%q,
                  sum(s[j]*f[j] for j in range(1,i+1))%q])
        s=[0]+[(j*(s[j] if j<len(s) else 0)+s[j-1])%q for j in range(1,len(s)+1)]
    for k in range(3):
        x=[v[i][k] for i in range(len(v))]
        for j in range(q):x=[(x[i+1]-j*x[i])%q for i in range(len(x)-1)]
        expected=[pow(l,q,q)*(v[i][k]+(v[i][3] if k==2 else 0))%q for i in range(n+1)]
        assert x==expected,(q,l,k,x,expected)

if __name__=='__main__':
    count=0
    for p,maxa in [(2,16),(3,12),(5,9),(7,7),(11,6),(13,5)]:
        for a in range(1,maxa+1):
            for v in range(1,5):
                for u in (-7,-5,-3,-1,1,3,5,7):
                    if u%p:check(p,a,u*p**v);count+=3
            check(p,a,0);count+=3
        print('prime',p,'PASS',count,flush=True)
    rng=Random(20261205)
    for _ in range(50):
        p=rng.choice([2,3,5,7,11,13,17,19,23,29]);a=rng.randint(1,6);v=rng.randint(1,5);u=rng.randrange(-100,101)
        if u%p:check(p,a,u*p**v);count+=3
    uc=0
    for q in range(2,31):
        for l in (-12,-7,-3,-1,0,1,2,3,4,7,12):check_universal(q,l,15);uc+=3
    print('PASS',count,'exact weighted total period+transient checks;',uc,'universal operator vectors')
