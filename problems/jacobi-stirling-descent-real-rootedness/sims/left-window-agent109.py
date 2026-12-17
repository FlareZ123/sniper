#!/usr/bin/env python3
"""Exact regression checks for the quantitative GLZ reciprocal window.
No external dependencies. Finite tests are diagnostics, not the proof of the limit.
"""
from fractions import Fraction as F
from math import comb


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def add(a,b):
    return [(a[j] if j<len(a) else 0)+(b[j] if j<len(b) else 0)
            for j in range(max(len(a),len(b)))]


def step(f,c):
    if not f: return []
    return [(c+j-1)*((f[j] if j<len(f) else 0)+(f[j-1] if j else 0))
            for j in range(len(f)+1)]


def rows(K):
    # j is retained count; coefficients are absolute coefficients of
    # (-1)^(k+j-1) H_{k,j}(-1+w), whose signs alternate.
    row=[[1],[1,2]]
    yield 1,row
    for k in range(2,K+1):
        row=[step(add(row[j] if j<len(row) else [],
                      step(row[j-1],k+1) if j else []),k+1)
             for j in range(k+1)]
        yield k,row


def epoly(k,n):
    # [z^i] sum of products l(l+z) over k-element subsets of [n].
    e=[[1]]+[[] for _ in range(k)]
    for l in range(1,n+1):
        for m in range(min(l,k),0,-1):
            e[m]=add(e[m],mul(e[m-1],[l*l,l]) if e[m-1] else [])
    return e[k]


def elem(v,r):
    e=[F(1)]+[F(0)]*r
    for x in v:
        for j in range(r,0,-1):e[j]+=x*e[j-1]
    return e


def evalpoly(p,x):
    a=0
    for c in reversed(p):a=a*x+c
    return a


def cpoly(k):
    a=[1]
    for l in range(1,k+1):a=mul(a,[l*l,l])
    return a


def check_reciprocal():
    tests=0
    for k,row in rows(10):
        C=cpoly(k)
        for i in range(k+1):assert C[i]==row[k-i][0]
        for r in range(9):
            E=epoly(k,k+r)
            for i in range(k+1):
                f=row[k-i]
                assert E[i]==sum(f[m]*comb(k+1+r,r-m) for m in range(min(r,len(f)-1)+1))
                tests+=1
    return tests


def check_omissions():
    tests=0
    for k in range(1,8):
        for r in range(8):
            for z in [F(0),F(2,3),F(-1,3),F(7,2)]:
                for beta in [F(1,2),F(-3,4),F(5,3)]:
                    C=evalpoly(cpoly(k),z)
                    q=F(k)/(k+z);eps=F(1,k)
                    v=[-beta*(k+z)/(l*(l+z)) for l in range(1,k+1)]
                    e=elem(v,r)
                    f=[F(1)]
                    for h in range(1,r+1):
                        f=mul(f,[(1+h*eps)*(1+q*h*eps),-beta*eps])
                    assert (-beta*eps)**r*evalpoly(epoly(k,k+r),z)==C*sum(e[r-j]*f[j] for j in range(r+1))
                    tests+=1
    return tests


def expansion(r,H,q,beta):
    # exact coefficient table [y^j xi^h] prod_{a<=r}
    # ((1+a xi)(1+q a xi)-beta xi y)
    p={(0,0):F(1)}
    for a in range(1,r+1):
        new={}
        for (j,h),v in p.items():
            for dj,dh,c in [(0,0,F(1)),(0,1,(1+q)*a),(0,2,q*a*a),(1,1,-beta)]:
                if h+dh<=H:
                    key=(j+dj,h+dh);new[key]=new.get(key,0)+v*c
        p=new
    return p


def check_degree():
    tests=0
    H=8
    for q,beta in [(F(0),F(1,2)),(F(1),F(-3,4)),(F(7,5),F(11,7))]:
        tables=[expansion(r,H,q,beta) for r in range(2*H+6)]
        for h in range(H+1):
            for j in range(h+1):
                v=[p.get((j,h),0) for p in tables]
                for _ in range(2*h+1):v=[b-a for a,b in zip(v,v[1:])]
                assert all(x==0 for x in v)
                tests+=1
    return tests


def check_signed_product():
    tests=0
    for k in range(2,13):
        for s in [F(1,5),F(1),F(k,2),F(k*k)]:
            for j in range(0,min(k-1,4)):
                nu=F(2*j+1,2);beta=nu*(nu+s)/(k+s)
                P=[F(1)];phi=[F(1)];base=[F(1)];Ds=F(1)
                for l in range(1,k+1):
                    D=l*(l+s)-beta*(k+s);p=s/(l+s);pprime=s*(l-beta)/D
                    assert pprime-p==s*beta*(k-l)/((l+s)*D)
                    Ds*=D
                    P=mul(P,[l*l-beta*k,l-beta])
                    phi=mul(phi,[1-pprime,pprime]);base=mul(base,[1-p,p])
                assert evalpoly(P,s)==Ds
                C=cpoly(k);Cs=evalpoly(C,s)
                for i in range(k+1):
                    assert phi[i]*Ds==P[i]*s**i
                    assert base[i]*Cs==C[i]*s**i
                    tests+=1
    return tests


def check_samples():
    # s is rational and i nearest its saddle mean. These are exact signs at
    # finite surrogate saddles, not a claim of the asymptotic at these k.
    good=total=0;bad=[]
    for k,row in rows(128):
        if k not in [32,64,128]:continue
        regimes=[(F(0),0),(None,k)]
        for s in [F(1,100),F(1),F(10),F(k,2),F(k),F(k*k)]:
            i=round(sum(s/(l+s) for l in range(1,k+1)))
            regimes.append((s,i))
        for s,i in regimes:
            f=row[k-i]
            for j in range(4):
                nu=F(2*j+1,2);beta=nu if s is None else nu*(nu+s)/(k+s)
                w=beta/(k+beta)
                val=evalpoly(f,-w)
                total+=1
                if (-1)**j*val>0:good+=1
                else:bad.append((k,str(s),i,j))
    return good,total,bad


if __name__=='__main__':
    print('PASS reciprocal',check_reciprocal())
    print('PASS omission decomposition',check_omissions())
    print('PASS expansion degree',check_degree())
    print('PASS signed product',check_signed_product())
    g,t,b=check_samples()
    print('finite sign diagnostics',g,'/',t,'mismatches:',b)
