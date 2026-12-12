"""Independent exact census and strengthened extraction checks for BGGH.
No code copied/imported from Agent100. Uses only Python standard library.
"""
from fractions import Fraction as R
from math import isqrt

F=lambda a: 1+(a+1)**2//4
T=lambda s:s*(s+1)//2
w=lambda a:a*a//4

def layers(c,b):
    t,r=divmod(c,b)
    return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)

def max_a(M,N,m):
    cap=min(N-1,(F(m)-1)//(M//N))
    assert cap>=1
    a=isqrt(4*cap-1)-1
    assert F(a)<=cap<F(a+1)
    return a

def project(p,M,N,m,s):
    c=max(0,s-max_a(M,N,m)); e=min(c,p-2)
    return max(c+1,layers(c,N//p+p-2),layers(c-e,N//p)+e)

def triangle(p,M,m,s):
    tested=feasible=0
    minmargin=None
    for a in range(max_a(M,p,m)+1):
        tested+=1
        B=max(F(a),(p+1)//2)
        if B>=p or B>2**a or w(a)>p-2: continue
        feasible+=1
        assert a<=s
        e=min(s-a,p-2-w(a))
        margin=B*(F(s-a-e)+e)-T(s)-1
        assert margin>=0,(p,M,m,s,a,margin)
        minmargin=margin if minmargin is None else min(minmargin,margin)
    return tested,feasible,minmargin

def run_census():
    totals=[0]*6
    minmargin=None
    for p,D in [(11,3),(13,3),(17,3),(19,3),(11,4)]:
        M=p**D; k=isqrt(M); counts=[0]*6
        for m in range(2*k+2):
            if m*m>=4*M or 2*F(m)<=M+1: continue
            counts[0]+=1
            for j in range(1,D):
                N=p**j; q=M//N
                if m in (2*k-1,2*k):
                    counts[5]+=1
                    assert project(p,M,N,m,k-1)>=q
                # independent threshold scan from largest size down; test each
                for s in reversed(range(m//2-1,k)):
                    counts[1]+=1
                    if project(p,M,N,m,s)>=q: continue
                    counts[2]+=1
                    assert D==3 and j==1
                    tr,fe,margin=triangle(p,M,m,s)
                    counts[3]+=tr;counts[4]+=fe
                    if margin is not None: minmargin=margin if minmargin is None else min(minmargin,margin)
        totals=[a+b for a,b in zip(totals,counts)]
        print(p,D,*counts)
    assert totals==[212,7023,186,872,296,19]
    print('census PASS',totals,'minimum triangle margin',minmargin)

def delta(p,C,m,l):return 4*p*C+p*(m-l)**2+2*p*C*(m-l)-C*(m*m+2*m+4)
def slope(p,C,m,l):return 2*p*(m-l)+2*p*C-2*C*(m+1)
def check(p,C,m,l):
    assert C<=p and m>=l and delta(p,C,m,l)>=0 and slope(p,C,m,l)>=0,(p,C,m,l,delta(p,C,m,l),slope(p,C,m,l))
    return delta(p,C,m,l)

def run_extraction():
    count=0; smallest=None
    for p,m in [(11,51),(13,66),(17,99),(19,117)]:
        assert 2*F(m-1)<=p**3+1<2*F(m)
        for a in range(p):
            if F(a)>=p: break
            d=p-F(a); h=isqrt(4*d-1)+1
            assert w(h-1)<d<=w(h)
            if p<=13:
                margin=check(p,p,m,a+h);count+=1
                smallest=margin if smallest is None else min(smallest,margin)
            cases=[(3,20),(6,16)] if p==11 and a==0 else [(h-1,a+2*d)]
            for C,l in cases:
                margin=check(p,C,m,l);count+=1
                smallest=margin if smallest is None else min(smallest,margin)
    print('extraction PASS',count,'minimum scaled margin',smallest)

if __name__=='__main__':
    run_census();run_extraction()
    assert R(11,4)*R(2419,4000)**2>1
    z=R(7,10)-R(12,169)-(R(7,5)+R(2,169))/13;assert R(13,4)*z*z+z/2>1
    z=R(7,10)-R(12,169)-(R(7,5)+R(2,169))/39;assert R(13,4)*z*z>1
    z=R(7,10)-R(88,437)-(R(7,5)+R(8,437))/23;assert R(23,4)*z*z>1
    print('tail constants PASS')
