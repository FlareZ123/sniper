#!/usr/bin/env python3
"""Exact certificate for Class 2 non-Stieltjes on 0<q<=3/10.
No numerical eigenproblem, external library, or optimized input file required.
Run: python3 check-class2-q03-agent16.py
"""
from fractions import Fraction as F
from math import factorial, comb
from itertools import permutations

# Integer coefficients (ascending) of p(x)*10^40.
P_COEFF = [
 -24056349878053494233339448861515888924,
 505972486033455041154597527367798144350,
 -2884861904214576707551740615833491491153,
 7292424509718369411410632289649293897321,
 -10000000000000000000000000000000000000000,
 8381555160813402109985406906600972659492,
 -4662949871166256607896326614336842985139,
 1821704577250661205810280793873682985469,
 -519393226689524049021865852137814442846,
 110949765036630604006380111319186124149,
 -18070947194300020326835861912793783412,
 2268640216421716785614231655895381879,
 -220676621598634397157490116840208025,
 16632876036143033771610230172520773,
 -966129966938460239258411691569568,
 42732355993353217516409643352117,
 -1409512600674011989602822588298,
 33492065401841147543123558009,
 -540315173801023210684569021,
 5284274012769533608378078,
 -23586110371153530303703
]
SCALE=10**40

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c

def sub(a,b):
    c=a.copy()
    for i,v in enumerate(b): c[i]-=v
    return c

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def moment_polys(N):
    P=[[1],[1]]; v=[[1]]
    for n in range(2,N+1):
        tot=[0]
        for w in v: tot=add(tot,w)
        pref=[0]; new=[]
        for k in range(n):
            new.append(trim(add(pref,[0]*k+sub(tot,pref))))
            if k<n-1: pref=add(pref,v[k])
        tot=[0]
        for w in new: tot=add(tot,w)
        P.append(trim(tot)); v=new
    return P

def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def eval_poly(p,x):
    s=F(0)
    for c in reversed(p): s=s*x+c
    return s

def bernstein_bounds_0(p,q):
    # Bernstein coefficients of p(q*t) on [0,1] with common denominator
    # q.denominator**d * d!. No floating-point arithmetic.
    d=len(p)-1; a,b=q.numerator,q.denominator
    fac=[factorial(i) for i in range(d+1)]
    C=[p[k]*a**k*b**(d-k)*fac[d-k] for k in range(d+1)]
    mn=mx=None
    for i in range(d+1):
        w=1; s=C[0]
        for k in range(1,i+1):
            w*=i-k+1; s+=C[k]*w
        if mn is None or s<mn: mn=s
        if mx is None or s>mx: mx=s
    D=b**d*fac[d]
    return F(mn,D),F(mx,D)

def shifted(p,a,b):
    # p(a+(b-a)*t) via Horner composition, exact rationals.
    out=[F(0)]
    for c in reversed(p):
        arr=[F(0)]*(len(out)+1)
        for i,v in enumerate(out):
            arr[i]+=a*v; arr[i+1]+=(b-a)*v
        arr[0]+=c; out=arr
    return trim(out)

def bernstein_bounds_unit(p):
    d=len(p)-1
    vals=[sum(p[k]*F(comb(i,k),comb(d,k)) for k in range(i+1))
          for i in range(d+1)]
    return min(vals),max(vals)

def brute(n):
    c=[0]*(n*n+1)
    for pi in permutations(range(n)):
        occ=sum(pi[i]<pi[j+1]<pi[j] for j in range(1,n-1)
                                     for i in range(j))
        c[occ]+=1
    return trim(c)

def main():
    q0=F(3,10); a=F(53,20); b=F(83,25); A=a-1; B=b-1
    assert b*q0<1
    # f=x(x-A)(B-x)p(x)^2. Integer numerator.
    f=conv(conv(P_COEFF,P_COEFF),
           [0,-int(10000*A*B),int(10000*(A+B)),-10000])
    scale_f=10000*SCALE**2
    P=moment_polys(len(f)-1)
    for n in range(8):
        assert P[n]==brute(n),(n,P[n],brute(n))
    assert all(all(c>=0 for c in p) for p in P)
    H=[0]*max(len(P[i]) for i in range(len(f)))
    for i,c in enumerate(f):
        for j,x in enumerate(P[i]): H[j]+=c*x
    H=trim(H)
    assert len(H)-1==679
    mn,_=bernstein_bounds_0(H,q0)
    assert mn/scale_f>=F(19,10**8)
    M=F(0)
    for i in range(8):
        l=A+(B-A)*F(i,8); r=A+(B-A)*F(i+1,8)
        _,m=bernstein_bounds_unit(shifted(f,l,r))
        M=max(M,m/scale_f)
    assert M<=F(61,10**7)
    mass=F(19,610)
    # Exact sign/magnitude of the second contraction, uniform rectangle.
    G=lambda Y:(1-q0)**2*Y*Y-(1-q0*q0)*Y-1
    assert 2*(1-q0)**2*a>(1-q0*q0)
    assert (1-q0)*a>q0
    for i in range(20):
        l=a+(b-a)*F(i,20); r=a+(b-a)*F(i+1,20)
        assert G(l)/(r*r*(1+q0)*(1+r)**2*(1+q0*r))>=F(1,8000)
    # a0 and c_j universal bounds.
    assert 1-q0/(1-q0)==F(4,7)
    assert 1+q0/((1-q0)*F(4,7))==F(7,4)
    assert 1+q0/(1-q0)**2==F(79,49)
    assert F(79,49)/F(4,7)<3
    # Sharper third-contraction coefficient upper bound at Y>=a/q.
    Y=a/q0
    e3=F(3)/(Y**3*F(4,7)*(1+(1-q0)*Y)) \
       +1/((1+(1-q0)*Y)**2*(1+(1-q0)*a))
    assert e3<F(1,100)
    assert eval_poly(P[14],q0)/(a/q0-1)**14<F(1,6000)
    assert eval_poly(P[20],q0)/(a/q0**2-1)**20<F(1,10**14)
    neg=F(4,7)*F(1,8000)*mass
    tail3=q0/F(50*6000)
    tail4=48*q0**2/(1-2*q0)*F(1,10**14)
    assert neg>tail3+tail4
    # Original author's constants (separate check).
    assert F(5,15876)-F(100,10**7)>F(1,4000)
    assert F(24,10**7-2)<F(1,256000)
    print("PASS: 8 exact permutation polynomials, 680 Bernstein coefficients,")
    print("8 interval Bernstein max bounds, 20 kernel bounds, exact tail moments.")
    print("Certified negative scaled contribution > 2/10^6;",
          "positive tails < 11/10^7.")

if __name__=="__main__":
    main()
