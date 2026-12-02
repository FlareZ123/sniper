#!/usr/bin/env python3
"""Rational certificates for first-pair branching; standard library only."""
from fractions import Fraction as Q
from math import comb, factorial

def chromatic(m,k):
    if k<0:return 0
    return sum(comb(m,s)*factorial(k)//factorial(k-2*m+s) for s in range(m+1) if k>=2*m-s)
def log_interval(x, terms=28):
    assert x>0
    if x<1:
        l,u=log_interval(1/x,terms);return -u,-l
    z=(x-1)/(x+1)
    lo=2*sum((z**(2*i+1)/Q(2*i+1) for i in range(terms)),Q(0))
    hi=lo+2*z**(2*terms+1)/(Q(2*terms+1)*(1-z*z))
    return lo,hi
def exp_interval(x, terms=40):
    assert x>=0
    lo=sum((x**i/Q(factorial(i)) for i in range(terms)),Q(0))
    assert x<terms+1
    hi=lo+x**terms/Q(factorial(terms))/(1-x/Q(terms+1))
    return lo,hi
def add(a,b):return a[0]+b[0],a[1]+b[1]
def scale(a,s):return (a[0]*s,a[1]*s) if s>=0 else (a[1]*s,a[0]*s)
def mul(a,b):
    t=[x*y for x in a for y in b];return min(t),max(t)
def neg(a):return -a[1],-a[0]
def proof_case(m,k,d,E=None):
    assert 1<=d<=k
    h=m-1;r=k-2;c=k-d;R=Q(chromatic(h,k-1),chromatic(h,r));target=k*R+k*(k-1)
    a=log_interval(Q(r+1,r));b=add(log_interval(Q(r+2,r)),scale(a,-2));molog=log_interval(Q(k,k-1))
    weights=[]
    if c:weights.append(c*R)
    if c>=2:weights.append(Q(c*(c-1)))
    if c and d:weights.append(Q(2*c*d))
    if d:weights.append(Q(d*d))
    def logrow(i,j,l):
        ans=[]
        if c:ans.append(scale(molog,Q(i,c)))
        if c>=2:ans.append(add(scale(a,Q(2*i,c)),scale(b,Q(i*(i-1),c*(c-1)))))
        if c and d:ans.append(add(scale(a,Q(i,c)+Q(j+l,2*d)),scale(b,Q(i*(j+l),2*c*d))))
        if d:ans.append(add(scale(a,Q(j+l,d)),scale(b,Q(j*l,d*d))))
        return ans
    base=logrow(0,d//2,(d+1)//2)
    high=logrow(0,d,d)
    f=Q(E or 0,2*h*d)
    mid=[add(scale(x,1-f),scale(y,f)) for x,y in zip(base,high)]
    exps=[]
    for t in mid:
        lo,hi=scale(t,2*h);assert lo>=0
        exps.append((exp_interval(lo)[0],exp_interval(hi)[1]))
    value=sum(w*e[0] for w,e in zip(weights,exps))
    assert value>target,(m,k,d,E,'value',float(value-target))
    def derivative(row):
        ans=Q(0),Q(0)
        for w,e,x,y in zip(weights,exps,row,base):ans=add(ans,scale(mul(e,add(x,neg(y))),w))
        return ans
    slope=scale(derivative(high),Q(1,d)) if E is not None else (Q(0),Q(0))
    if E is not None:assert slope[0]>0
    worst=None;tested=0
    for i in range(c+1):
        for j in range(d+1):
            for l in range(d+1):
                extra=i+j+l-d
                if extra<0 or (E is None and extra!=0):continue
                if i==0 and ((extra==0 and j*l==d*d//4) or (E is not None and j==l==d)):continue
                deriv=add(derivative(logrow(i,j,l)),scale(slope,-extra))[0]
                assert deriv>0,(m,k,d,E,i,j,l,'derivative',float(deriv))
                worst=deriv if worst is None else min(worst,deriv);tested+=1
    return float(value-target), tested, None if worst is None else float(worst)

if __name__=='__main__':
    count=0;directions=0
    for m,k in [(4,5),(5,7),(6,8),(5,6)]:
        for d in (range(5,7) if (m,k)==(5,6) else range(1,k+1)):
            res=proof_case(m,k,d);count+=1;directions+=res[1];print(m,k,d,res)
    for d,E in [(1,2),(2,2),(3,2),(4,1)]:
        res=proof_case(5,6,d,E);count+=1;directions+=res[1];print(5,6,d,E,res)
    for j,hs in [(3,range(5,8)),(4,range(7,10))]:
        for h in hs:
            r=2*h-j;A,B,C=comb(h,j),comb(h,j+1),comb(h,j-1)
            assert (r+1)*(1+Q(C-Q(B,2),A+B)) <= 1+Q(2*h*(r+2),r)
    assert Q(chromatic(6,9),chromatic(6,8))<=1+Q(12*10,8)
    assert chromatic(5,6)==4320
    assert 10*12*24+10*24*6+5*24*2>4320
    assert 5*3*23*12+10*6*24>4320
    assert 34*158>4320
    assert 11*2**6<factorial(6)<=12*2**6
    assert 157*2**8<factorial(8)<=158*2**8
    print('PASS: exact convex certificates',count,'nonidentity directional inequalities',directions)
