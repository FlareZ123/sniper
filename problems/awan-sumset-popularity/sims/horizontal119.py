#!/usr/bin/env python3
"""Exact scalar and frozen-form replay for arbitrary horizontal quartic theorem.
Not a substitute for the analytic factor and fan arguments.
"""
from fractions import Fraction as F
from itertools import product
from random import Random
from math import comb

def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def frozen(ref,rows,vertices):
    return sum(dot(z,max(vertices,key=lambda p:dot(r,p))) for r,z in zip(ref,rows))

def check_formula(r,bits,kind,rng):
    A,B,C,D=bits # near at left+, right+, left-, right-
    roots=[F(1,2) if A else -1,F(2*r-1,2) if B else r+1,
           F(1,2) if C else -1,F(2*r-1,2) if D else r+1]
    ref=[(x,-x*t) for x,t in zip((1,1,-1,-1),roots)]
    a,b,Y,sigma,eta=[F(rng.randrange(-9,10),rng.randrange(1,5)) for _ in range(5)]
    X=a+b
    if kind=='stable':
        assert not(A and D) and not(B and C)
        d=a-sigma;c=b+sigma
        yA=F(0) if A else None;yD=r*d if D else None
        if yA is None:yA=Y-(yD or 0)
        if yD is None:yD=Y-yA
        yB=-r*b if B else None;yC=F(0) if C else None
        if yB is None:yB=-Y-(yC or 0)
        if yC is None:yC=-Y-yB
        rows=[(a,yA),(b,yB),(-c,yC),(-d,yD)]
        w=[Y+j*sigma for j in range(r+1)]
        L=[Y+j*sigma+a for j in range(r)]
        R=[Y+(j+1)*sigma+b for j in range(r)]
    else:
        assert A and D
        T=(r*a+Y)/2;Z=b;beta=gamma=F(0)
        if B and C:
            beta=gamma=(r*b-Y)/2;T=r*X/2;Z=b-beta
        alpha=(r*a-Y)/2+eta;delta=(r*a-Y)/2-eta
        yA=-alpha;yD=r*a-delta
        yB=beta-r*b if B else None;yC=gamma if C else None
        if yB is None:yB=-Y-(yC or 0)
        if yC is None:yC=-Y-yB
        rows=[(a,yA),(b,yB),(-b,yC),(-a,yD)]
        w=[T+eta]+[Y]*(r-1)+[T-eta]
        L=[Y+a]*r;L[0]+=gamma;L[-1]+=beta
        R=[Y+b]*r;R[0]=T+eta+Z;R[-1]=T-eta+Z
    assert all(sum(z[j] for z in rows)==0 for j in (0,1)),(r,bits,kind,rows)
    u=(1,0);q=[(j,1) for j in range(r+1)];o=(0,0)
    assert frozen(ref,rows,[o,u])==X
    assert [frozen(ref,rows,[o,p]) for p in q]==w,(r,bits,kind,'w')
    assert [frozen(ref,rows,[o,q[j],q[j+1]]) for j in range(r)]==L,(r,bits,kind,'L')
    assert [frozen(ref,rows,[o,u,q[j+1]]) for j in range(r)]==R,(r,bits,kind,'R')
    return 3*r+2

def depressed(A,d,B):
    p=6*B-F(6*d*d,A)
    q=4*d-F(12*d*B,A)+F(8*d**3,A*A)
    c=B-F(4*d*d,A)+F(6*B*d*d,A*A)-F(3*d**4,A**3)
    return p,q,c

def check_stable():
    zeros=[];checks=0
    for P in range(3,201):
        for E in range(P-1):
            A=16+P+E;d=E-P;B=P+E
            p,q,c=depressed(A,d,B)
            assert q==F(32*d*(36-(P+2)*(E+2)),A*A)
            if not q:
                zeros.append((P,E));assert c-p*p/(4*A)==-16
            checks+=1
    assert zeros==[(7,2),(10,1),(16,0)],zeros
    for t,s in product(range(41),repeat=2):
        if not t+s:continue
        A=t+s;d=t-s;p,q,c=depressed(A,d,A)
        assert q==F(-32*t*s*d,A*A)
        if not q:assert c-p*p/(4*A)==(-16*t if t==s else 0)
        checks+=1
    return checks

def coeff_pow(a,b):return [comb(4,j)*a**(4-j)*b**j for j in range(5)]
def is_square(co):
    lo=next((i for i,c in enumerate(co) if c),None)
    if lo is None:return True
    hi=max(i for i,c in enumerate(co) if c)
    if lo%2 or hi%2:return False
    p=[F(c,co[lo]) for c in co[lo:hi+1]]
    n=(hi-lo)//2;q=[F(1)]
    for i in range(1,n+1):
        q.append((p[i]-sum(q[j]*q[i-j] for j in range(1,i)))/2)
    return all(p[i]==sum(q[j]*q[i-j] for j in range(n+1) if 0<=i-j<=n) for i in range(2*n+1))

def check_counts():
    A=B=C=0
    for r in range(4,26):
        n=r-2
        for E,t,s in product(range(r),range(r+1),range(r-1)):
            if E and t<E+1:continue
            v=1+(r-1-s)*r**4+(E-t)*(r-1)**4
            assert v!=0;A+=1
            if E and s<E+1:continue
            ps=[(1,1,1),(E,-(r-1),1),(-s,-r,1),((r-1)*r**4-t*(r-1)**4,1,0)]
            co=[sum(c*coeff_pow(a,b)[j] for c,a,b in ps) for j in range(5)]
            assert not is_square(co),(r,E,t,s,co)
            assert sum(co[j]*r**j for j in range(5))>0
            B+=1
        for E,l,k,s in product(range(r),range(3),range(r-1),range(r-1)):
            if E and (k+l<E+1 or s+1<E+1):continue
            assert (r-1+E-l)*n**4-k*(n-1)**4-s*(n+1)**4!=0
            C+=1
        for t,s in product(range(r-1),repeat=2):
            if not t+s:continue
            E=0;A0=r-1+E
            co=[A0-t-s,4*(t-s),-6*(t+s),4*(t-s),-t-s]
            assert not is_square(co)
    return A,B,C

def main():
    rng=Random(1195405);checks=0
    for r in (2,3,4,5,7,10,15,20,50,101):
        for bits in product((False,True),repeat=4):
            A,B,C,D=bits
            if not(A and D) and not(B and C):kind='stable'
            elif A and D:kind='near'
            else:continue
            for _ in range(12):checks+=check_formula(r,bits,kind,rng)
    print('frozen argument equalities',checks)
    print('depression/count exceptional checks',check_stable())
    print('near transfer count and nonsquare checks',check_counts())
    print('PASS: exact horizontal restriction diagnostics')
if __name__=='__main__':main()
