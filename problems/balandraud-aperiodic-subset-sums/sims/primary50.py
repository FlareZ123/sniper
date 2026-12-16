#!/usr/bin/env python3
"""Independent exact arithmetic replay of A100 revised p-primary proof,
plus an alternative order-p^2 base certificate. Standard library only.
"""
from fractions import Fraction as R
from math import isqrt
from collections import Counter


def F(m):
    return 1 + (m+1)**2//4

def T(m):
    return m*(m+1)//2

def Q(c,b):
    assert c >= 0 and b >= 1
    v,r=divmod(c,b)
    return 1+(b-r)*(F(v)-1)+r*(F(v+1)-1)

def origin(M,N,m):
    # Independent inverse search; avoid using author's isqrt formula.
    a=0
    while F(a+1)<N and (M//N)*F(a+1)<F(m):
        a+=1
    assert F(a)<N and (M//N)*F(a)<F(m)
    assert a==isqrt(4*min(N-1,(F(m)-1)//(M//N))-1)-1
    return a

def cap(c,N,p):
    d=min(c,p-2)
    return max(c+1,Q(c,N//p+p-2),Q(c-d,N//p)+d)

def nearhalf():
    totals=Counter(); minmargin=None
    for p,D in ((11,3),(13,3),(17,3),(19,3),(11,4)):
        M=p**D; k=isqrt(M); ct=Counter()
        for m in range(1,2*k+2):
            if m*m>=4*M or 2*F(m)<=M+1:continue
            ct['m']+=1
            for s in range(m//2-1,k):
                for j in range(1,D):
                    N=p**j; amax=origin(M,N,m); c=max(0,s-amax)
                    ct['projection']+=1
                    if cap(c,N,p)>=M//N:continue
                    ct['exception']+=1
                    assert D==3 and j==1
                    for a in range(amax+1):
                        ct['triangle']+=1
                        B=max(F(a),(p+1)//2)
                        e=min(s-a,p-2-a*a//4)
                        if B>=p or B>2**a or e<0:continue
                        ct['feasible']+=1
                        margin=B*(F(s-a-e)+e)-T(s)-1
                        assert margin>=0
                        minmargin=margin if minmargin is None else min(minmargin,margin)
            if m in (2*k-1,2*k):
                for j in range(1,D):
                    N=p**j
                    ct['endpoint']+=1
                    assert cap(max(0,k-1-origin(M,N,m)),N,p)>=M//N
        totals.update(ct)
        print('nearhalf',p,D,dict(ct))
    assert [totals[z] for z in ('m','projection','exception','triangle','feasible','endpoint')]==[212,7023,186,872,296,19]
    assert minmargin==83
    print('nearhalf totals',dict(totals),'min margin',minmargin)

def line_extraction():
    count=0; smallest=None
    for p in (11,13,17,19):
        m=next(m for m in range(1,2*p*p) if 2*F(m)>p**3+1)
        assert m=={11:51,13:66,17:99,19:117}[p]
        for a in range(p):
            B=F(a)
            if B>=p:continue
            d=p-B;h=isqrt(4*d-1)+1
            tests=[(h-1,a+2*d)]
            if p==11 and a==0:tests=[(3,20),(6,16)]
            if p in (11,13):tests.append((p,a+h))
            for C,l in tests:
                c=m-l
                delta=4*p*C+p*c*c+2*p*C*c-C*(m*m+2*m+4)
                slope=2*p*c+2*p*C-2*C*(m+1)
                assert delta>=0 and slope>=0 and p>=C
                count+=1
                smallest=delta if smallest is None else min(smallest,delta)
    assert count==40 and smallest==1452
    print('line extraction',count,'min scaled margin',smallest)

def rational_tail():
    for x in (R(51,50)/3+R(5,77),R(51,50)/6+R(5,21),(R(51,50)+R(5,7))/4):
        assert x<R(1,2)
    for p,z,nx in [(11,R(7,10)-R(1,40)-R(281,4000),0),
        (13,R(7,10)-R(12,169)-(R(7,5)+R(2,169))/13,1),
        (13,R(7,10)-R(12,169)-(R(7,5)+R(2,169))/39,0),
        (23,R(7,10)-R(88,437)-(R(7,5)+R(8,437))/23,0)]:
        assert z>0 and p*z*z/4+nx*z/2>1
    # New planar tail, p>=169, c>29p/50, C<3p/26.
    assert (R(7,10)-R(3,26)-R(29,50))*169>R(1,2)
    assert R(7,5)-R(3,13)>1
    assert R(29,50)**2*R(26,12)+R(29,100)>1
    print('rational tails PASS')

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def square_base():
    tally=Counter();res=[]
    for p in range(11,169):
        if not prime(p):continue
        for m in range(1,2*p-1):
            if 2*F(m)<=p*p+1:continue
            for s in sorted({m//2,(m+1)//2}):
                for a in range(1,p):
                    if F(a)>=p:break
                    for u in range(1,a+1):
                        b=max(T(u)+1,(p+1)//2);B=max(F(a),b)
                        if B>=p or 2**u<b or p*B>=F(m):continue
                        c=s-u
                        assert c>=0
                        tally['admissible']+=1
                        if b*min(p,c+1)>=T(s)+1:
                            tally['length']+=1;continue
                        h=isqrt(4*(p-B)-1)+1; C=h-1
                        if m-a-h>=p-1 and b*min(p,Q(c,C))>=T(s)+1:
                            tally['cap']+=1;continue
                        res.append((p,m,s,a,u,b,B,c,C))
    expect=[]
    for m in range(21,25):
        for s in sorted({m//2,(m+1)//2}):
            if s<11:continue
            for a in (3,4):expect.append((13,m,s,a,3,7,7,s-3,4))
    assert res==expect, (res,expect)
    assert len(res)==10
    for p,m,s,a,u,b,B,c,C in res:
        assert m-a-5>=p-1 and m-a-7>=10 and Q(10,4)==13
        assert c in (8,9) and b==7 and C==4 and B==7
        assert 4+2==p-B
    assert tally['admissible']==tally['length']+tally['cap']+len(res)
    print('square base',dict(tally),'exceptional rows',len(res))
    for row in res:print(*row)

if __name__=='__main__':
    nearhalf();line_extraction();rational_tail();square_base()
    print('PASS: independent primary replay and alternative square-order base')
