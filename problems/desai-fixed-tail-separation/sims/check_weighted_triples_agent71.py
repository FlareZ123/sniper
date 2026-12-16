#!/usr/bin/env python3
"""Exact diagnostics for weighted Desai residual-triple recurrence and rational grid.
No external libraries. Does not constitute the asymptotic proof by itself.
"""
from fractions import Fraction as Q
from math import comb, factorial
from itertools import product

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z

def add(p,q,c=1):
    r=[0]*max(len(p),len(q))
    for i,x in enumerate(p):r[i]+=x
    for i,x in enumerate(q):r[i]+=c*x
    return r

def linear(p,a,b):return mul(p,[a,b])
def cycle(l):return [comb(l,k) if (l+k)%2 else 0 for k in range(l+1)]
def weight(rho):
    p=[0,1]
    for l in rho:p=mul(p,cycle(l))
    while p[-1]==0:p.pop()
    return p

def partitions(n,lo=2):
    if n==0:yield ()
    for k in range(lo,n+1):
        for p in partitions(n-k,k):yield (k,)+p

def evalp(p,x):
    a=0
    for v in reversed(p):a=a*x+v
    return a

def derivative(p):return [i*x for i,x in enumerate(p) if i]

def G(p,N,h):
    # Full beta integral, valid for W parity matching folded sign.
    a=h+1;b=N+2
    moment=[Q(1)]
    for i in range(len(p)-1):moment.append(moment[-1]*Q(a+i,b+i))
    pw=sum(Q(c)*sum(Q((-2)**i*comb(k,i))*moment[i] for i in range(k+1)) for k,c in enumerate(p) if c)
    return 2*pw*Q(factorial(h)*factorial(N-h),factorial(N+1))

def series_mul(p,q,n=3):return [sum(p[j]*q[i-j] for j in range(i+1) if j<len(p) and i-j<len(q)) for i in range(n)]
def series_inv(p,n=3):
    out=[1/p[0]]
    for i in range(1,n):out.append(-sum(p[j]*out[i-j] for j in range(1,min(i+1,len(p))))/p[0])
    return out

def pseries(p,a,j,n=3):
    moments=[[Q(1)]+[Q(0)]*(n-1)]
    for i in range(len(p)-1):
        num=[Q(1),Q(j+1+i)]
        den=[Q(3),Q(a+2+i)]
        moments.append(series_mul(moments[-1],series_mul(num,series_inv(den,n),n),n))
    return [sum(c*((-2)**i)*comb(k,i)*moments[i][r] for k,c in enumerate(p) if c for i in range(k+1)) for r in range(n)]

def normalized_R(p,a,j,n=3):
    rr=[Q(1)]+[Q(0)]*(n-1)
    for i in range(1,j+1):rr=series_mul(rr,series_mul([Q(1),Q(i)],series_inv([Q(1),Q(a-i+1,2)],n),n),n)
    return series_mul(rr,series_mul(pseries(p,a,j,n),series_inv(pseries(p,a,0,n),n),n),n)

def constants(p):
    y=Q(1,3);v=evalp(p,y)
    d1=derivative(p);d2=derivative(d1);d3=derivative(d2)
    K=Q(2,3)*evalp(d1,y)/v;w2=evalp(d2,y)/v;w3=evalp(d3,y)/v
    R=Q(4,3)*K**3+Q(2,3)*K**2-Q(8,9)*K*w2-Q(2,3)*K-Q(8,27)*w2+Q(16,81)*w3
    return K,w2,w3,R

def expansion(p,e):
    a=e+4;K,w2,w3,R=constants(p);H=e+1+2*K
    rr=[normalized_R(p,a,j) for j in (1,2,e,e+3)]
    a1=-(rr[0][1]+rr[1][1])/2;a2=-(rr[0][2]+rr[1][2])/2
    assert a1==Q(3,4)*H
    g1=-Q(2,3)*K*K-K-Q(2,3)*a+Q(8,27)*w2+Q(5,6)+R/H
    assert a2/a1==g1,(e,p,a2/a1,g1)
    f1=(8*rr[2][1]+rr[3][1])/9
    assert f1==-K*e-K/3+Q(e*e,4)-Q(17*e,12)+Q(1,6)
    for j,r in zip((1,2,e,e+3),rr):assert r[1]==Q(j,4)*(3*j+1-2*a-4*K)
    return R

def residue_l(l):
    z=Q((-1)**(l+1),2**l)
    return Q(3,4)*l*l*z*(3*l*z-3*l+z+1)/(1+z)**3

def polynomial_p(p,a,j,Lmin):
    # numerator of E[W(1-2V)] over common (3L+a+2) rising factorial.
    d=len(p)-1
    z=[0]
    for k,c in enumerate(p):
        if not c:continue
        for i in range(k+1):
            v=[c*((-2)**i)*comb(k,i)]
            for r in range(i):v=linear(v,Lmin+j+1+r,1)
            for r in range(i,d):v=linear(v,3*Lmin+a+2+r,3)
            z=add(z,v)
    return z

def collision_poly(p,e):
    a=e+4;Lmin=e+5;k=e+3
    terms={0:1,1:-1,2:-2}
    for j in (e,e+3):terms[j]=terms.get(j,0)-1
    z=[0]
    for j,c in terms.items():
        q=polynomial_p(p,a,j,Lmin)
        for i in range(1,j+1):q=linear(q,Lmin+i,1)
        for i in range(j+1,k+1):q=linear(q,2*Lmin+a-i+1,2)
        z=add(z,q,c)
    while z[-1]==0:z.pop()
    return z

def roots(p,e):
    P=collision_poly(p,e);s=[1 if x>0 else -1 for x in P if x]
    if P[0]<=0 or s[0]!=1 or s[-1]!=-1 or sum(x!=y for x,y in zip(s,s[1:]))!=1:
        return ('unresolved',e)
    lo=0;hi=1
    while evalp(P,hi)>0:lo=hi;hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if evalp(P,mid)>0:lo=mid
        else:hi=mid
    if evalp(P,hi)==0:return ('root',hi+e+5)
    assert evalp(P,lo)>0>evalp(P,hi)
    return ('bracket',lo+e+5)

def test():
    rhos=[p for C in range(0,15) for p in partitions(C)]
    nrec=nexp=0
    for rho in rhos:
        p=weight(rho);C=sum(rho);K,w2,w3,R=constants(p)
        assert R==12+sum(residue_l(l) for l in rho)
        for e in (2,4,8,14):
            expansion(p,e);nexp+=1
        # W has one parity; require odd total sign (delta=(-1)^degree W).
        for N in range(12,34):
            for h in range(2,(N-4)//2+1):
                delta=(-1)**(N+3) # residual triples
                if delta!=(-1)**(len(p)-1):continue
                g0,g1,g2=[G(p,N,h+j) for j in range(3)]
                assert g0>0 and g1>0 and g2>=0
                assert (N-h)*g1+(C+2)*(g1-g2)<(h+1)*g0,(rho,N,h)
                nrec+=1
    print('PASS',nexp,'exact expansion identities,',nrec,'strict weighted recurrence cases,',len(rhos),'residue identities')
    rhos=[p for C in range(0,9) for p in partitions(C)]
    counts={};unresolved=[]
    for rho in rhos:
        p=weight(rho)
        for e in range(2,82,2):
            typ,x=roots(p,e);counts[typ]=counts.get(typ,0)+1
            if typ!='bracket':unresolved.append((rho,e,typ,x))
    print('root isolation diagnostics',counts,'unresolved or roots',unresolved[:20])

if __name__=='__main__':test()
