#!/usr/bin/env python3
"""Exact local moment/covariance and weighted cancellation diagnostics.
Finite checks corroborate the analytic sparse bipartite proof; not a proof by enumeration.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter


def moments(m,n,p):
    z2=z3=zu=probtotal=F(0); sig=p*(1-p)
    for bits in product((0,1),repeat=m*n):
        A=[bits[i*n:(i+1)*n] for i in range(m)]
        W=[[F(x)-p for x in row] for row in A]
        P=sum(A[0][k]*A[a][k]*A[a][0] for a in range(1,m) for k in range(1,n))
        Q=sum(W[0][k]*W[a][k]*W[a][0] for a in range(1,m) for k in range(1,n))
        U=sum(W[0][k]*W[a][k]*W[a][0]*sum(W[b][k] for b in range(m)) for a in range(1,m) for k in range(1,n))
        # Group the repeated-edge terms exactly.
        independent=sum(W[0][k]*W[a][k]*W[a][0]*W[b][k] for a in range(1,m) for k in range(1,n) for b in range(1,m) if b!=a)
        two1=sum(W[a][k]*W[a][0] for a in range(1,m) for k in range(1,n))
        two2=sum(W[0][k]*W[a][0] for a in range(1,m) for k in range(1,n))
        assert U==independent+2*(1-2*p)*Q+sig*(two1+two2)
        pr=p**sum(bits)*(1-p)**(m*n-sum(bits)); probtotal+=pr
        z2+=pr*(P-Q-(m-1)*(n-1)*p**3)**2;z3+=pr*Q**2;zu+=pr*U**2
    a,b=m-1,n-1
    assert probtotal==1
    assert z2==p**4*sig*(a*b*b+b*a*a+a*b)+3*p**2*sig**2*a*b
    assert z3==a*b*sig**3
    assert zu==a*b*(m*sig**4+4*(1-2*p)**2*sig**3)
    print('moments',m,n,'p',p,'low terms',z2,'Q',z3,'U',zu,'PASS')


def patterns(prefix=(0,),next_label=1,total=6):
    if len(prefix)==total:
        yield prefix; return
    for w in range(next_label+1):
        yield from patterns(prefix+(w,),next_label+(w==next_label),total)


def monomial(left,right,closing):
    i,a,b=left; j,k,l=right
    if i==a or i==b or j==k or j==l:return None
    E=[(i,k),(a,k),(a,j),(i,l),(b,l),(b,j)]
    if closing:E.append((i,j))
    return E


def covariance_patterns():
    counts=[0,0,0]
    for left,right in product(list(patterns()),repeat=2):
        for c1,c2 in product((0,1),repeat=2):
            x=monomial(left[:3],right[:3],c1);y=monomial(left[3:],right[3:],c2)
            if x is None or y is None or not set(x)&set(y):continue
            M=Counter(x+y)
            if min(M.values())<2:continue
            e=len(M);v=len(set(left))+len(set(right));typ=c1+c2
            if typ==0:assert e<=6 and v<=e+1
            elif typ==1:assert e<=6 and v<=e
            else:assert e<=7 and v<=e
            counts[typ]+=1
    print('cubic covariance patterns 6+6, 6+7, 7+7:',*counts,'PASS')


def weighted_cancel():
    checks=0
    # Arbitrary positive denominators; no dependence on degree constraints needed.
    for bits in product((0,1),repeat=9):
        B=[bits[3*i:3*i+3] for i in range(3)]
        p=F(2,5);W=[[F(x)-p for x in row] for row in B]
        dl=[F(2),F(3),F(5)]; dr=[F(3),F(5),F(7)]
        for i,j in product(range(3),repeat=2):
            if not B[i][j]:continue
            full=sum(W[i][k]*W[a][k]*W[a][j]/(dl[a]*dr[k]) for a,k in product(range(3),repeat=2))
            nondeg=sum(W[i][k]*W[a][k]*W[a][j]/(dl[a]*dr[k]) for a,k in product(range(3),repeat=2) if a!=i and k!=j)
            subtract=sum(F(B[a][j],1)/(dl[a]*dr[j]) for a in range(3))+sum(F(B[i][k],1)/(dl[i]*dr[k]) for k in range(3))-1/(dl[i]*dr[j])
            r1=sum(((-3*p+2*p*p)*B[a][j]+(1-p)*p*p)/(dl[a]*dr[j]) for a in range(3))
            r2=sum(((-3*p+2*p*p)*B[i][k]+(1-p)*p*p)/(dl[i]*dr[k]) for k in range(3))
            overlap=(1-(1-p)**3)/(dl[i]*dr[j])
            assert full-subtract==nondeg+r1+r2+overlap
            checks+=1
    print('arbitrary weighted occupied-edge cancellation',checks,'PASS')


if __name__=='__main__':
    for m,n in ((2,2),(2,3),(3,3),(3,4)):
        for p in (F(1,2),F(1,3),F(2,3)):
            moments(m,n,p)
    covariance_patterns(); weighted_cancel()
