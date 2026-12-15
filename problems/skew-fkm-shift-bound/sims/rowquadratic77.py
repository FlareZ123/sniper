#!/usr/bin/env python3
"""Exact diagnostics for the row-core positive correction and quadratic tail.
The theorem is analytic; these tests are deliberately bounded.
"""
from fractions import Fraction as F
from math import comb, prod, factorial
from rowcore77 import mul,add,scale,construct,fast_count
from threecore77 import fr

def correction(s,b):
    P=[F(1)]; Vs=[];acc=[]
    for i in range(1,b+1):
        V=scale(add(P,scale(acc,1-s)),F(1,s+i))
        assert all(0<=v<=p/F(s+i) for v,p in zip(V,P))
        assert V[0]==F(1,comb(s+i,i))
        if Vs:
            recurrence=scale(add(mul([0,F(1,i-1)],lastP),scale(Vs[-1],i)),F(1,s+i))
            assert recurrence==V,(s,i,V,recurrence)
        lastP=P;Vs.append(V);acc=add(acc,V)
        if i<b:P=scale(mul(P,[i,1]),F(1,i))
    return P,Vs[-1]

def value(a,t):
    return sum(c*t**j for j,c in enumerate(a))

def root_signs(s,b):
    P,V=correction(s,b);D=comb(s+b,b)
    for k in range(b):
        expected=F((-1)**k*comb(s-1,k),(k+1)*D) if k<s else 0
        assert value(V,-k)==expected,(s,b,k,V,expected)
    # V/P partial fraction identity, multiply through by P exactly.
    from threecore77 import divshift
    rhs=scale(P,F(1,s+b))
    for k in range(1,min(s,b)):
        Q,rem=divshift(P,k); assert rem==0
        c=F(k*(k+1)*comb(b,k+1)*comb(s,k+1),b*s*D)
        rhs=add(rhs,scale(Q,-c))
    assert rhs==V,(s,b,V,rhs)

def check_budget(r,s,b):
    R=max(r,s);assert b>=4 and min(r,s)>=b and R>=640*b*b
    q=r+s;n=q+1;m=min(r,s);K=R-1
    p=prod(range(q+2,q+b+1));B=comb(q,s);W=p*B
    P,V=correction(s,b)
    Pj=lambda j:P[j] if 0<=j<b else F(0)
    alpha=F(s*(r+1-b)*(q+b+1),b*(s+b)*(r+1))
    C=F(s,r+1)+2+F(n*b,s+b)
    w0=F(r*s,B)
    assert alpha>=F(R,2*b*(b+1)) and alpha>=256
    assert C*b/K<=alpha/64
    assert B>=20*(3**b+R)*R*R
    good,data=construct(r,s,b,True)
    assert good,(r,s,b,data)
    rem=data[-1]
    assert rem[0]>=0
    for j in range(1,b+1):
        assert rem[j]>=W*(alpha-5)*Pj(j-1),(r,s,b,j)
    for j in range(b+1):
        assert rem[j]<=W*(alpha*Pj(j-1)+C*Pj(j)+w0*Pj(j+1)),(r,s,b,j)
    for t in (1,2,3):
        res,out,_=data
        got=sum(F(w*prod(t+x for x in xs),t+k) for k,w,xs in res)+sum(w*prod(t+x for x in xs) for w,xs in out)
        assert got==F(W*n*fast_count(r,s,b,t),fr(t,r)*fr(t,s))

if __name__=='__main__':
    count=0
    for s in range(1,33):
        for b in range(1,33):
            root_signs(s,b);count+=1
    print(count,'exact correction recurrence / root-value / partial-fraction checks')
    cases=[]
    for b in [4,5,8,12,20]:
        R=640*b*b
        cases.extend([(R,b,b),(b,R,b),(R,b+1,b),(b+1,R,b),(2*b,R,b),(R,2*b,b)])
    for i,(r,s,b) in enumerate(cases):
        check_budget(r,s,b)
        print('tail',i+1,b,min(r,s),max(r,s),flush=True)
    print(len(cases),'exact quadratic-tail constructions; 90 independent polynomial evaluations')
