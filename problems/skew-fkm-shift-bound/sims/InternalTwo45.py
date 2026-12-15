#!/usr/bin/env python3
"""Internal length two, exact constructive certificate and finite complement."""
from InternalUnit45 import C, add_word, linear_words, transport, rank_step, add, mul1, product, evaluate
from collections import Counter
from fractions import Fraction
from math import factorial
import argparse
import random


def quad_plan(delta,A,baseP=None):
    if baseP is not None:
        plan=[((baseP,baseP-1),1)]
    else:
        u,r=divmod(2*delta,A*A)
        v,w=divmod(r,A)
        plan=[]
        if u:plan.append(((A,A),u))
        if v:plan.append(((A,v),1))
        if w:plan.append(((1,w),1))
    n=sum(h for word,h in plan)
    L=sum(sum(word)*h for word,h in plan)
    assert sum(word[0]*word[1]*h for word,h in plan)==2*delta
    assert n<=delta
    r=(3*delta+L+A-1)//A
    return plan,n,L,r


def quad_add(out,roots,delta,A,baseP=None):
    plan,n,L,r=quad_plan(delta,A,baseP)
    for w,h in plan:add_word(out,roots+w,h)
    linear_words(out,roots+(0,),delta+r-n,r*A-3*delta-L,A)
    return r


def certificate(b,d,c):
    q=b+d;P=c+2;A=max(P,q)
    assert b>=2 and d>=2 and c>=2 and q-1<=P<q+b
    B=C(q,b);M1=C(q+P+1,d+1);M0=C(q+P+1,d+2)
    L0=M1*(P-1)+M0;L1=(d+1)*M0
    R=tuple(range(1,q+1))
    S=tuple(sorted(tuple(range(1,b+1))+tuple(range(1,d+1))))
    Cs=[tuple(x for i,x in enumerate(S) if i!=S.index(k)) for k in range(1,b+1)]
    Ks=[tuple(x for x in R if x!=l) for l in range(1,min(q,c)+1)]
    al=[C(b,k)*C(c,k) for k in range(1,b+1)]
    ep=[C(b,k)*C(c+1,k+1) for k in range(1,b+1)]
    de=[C(q,l)*C(P,l+2) for l in range(1,len(Ks)+1)]
    lead=L1-M1*(P-1);const=L0
    leadk=[L1*x-M1*y for x,y in zip(al,ep)]
    constk=[M1*y+M0*x for x,y in zip(al,ep)]
    assert 0<=const<=A*lead
    assert all(0<=j<=A*h for j,h in zip(constk,leadk))
    out=Counter()
    r0=quad_add(out,R,C(P,2),A,baseP=P)
    assert const//A>=r0*B
    n=transport(out,S,R,r0,A,(0,A))
    assert n==r0*B
    linear_words(out,(0,)+S,lead-n,const-A*n,A)
    stock=[j//A for j in constk]
    for source,h,j,n in zip(Cs,leadk,constk,stock):
        linear_words(out,(0,0)+source,h-n,j-A*n,A)
    debts=[quad_add(out,(0,)+target,delta,A) for target,delta in zip(Ks,de)]
    H=sum(Fraction(1,l) for l in range(1,len(Ks)+1))
    norm=sum(Fraction(x,B*k) for k,x in enumerate(stock,1))
    debt=sum(Fraction(x,l) for l,x in enumerate(debts,1))
    assert norm>=debt+H+2*b,(b,d,c,"scalar budget")
    k=0
    for l,(target,D) in enumerate(zip(Ks,debts),1):
        while D:
            assert k<b,(b,d,c,l,D)
            n=min(D,stock[k]*l//(B*(k+1))-1)
            if n<=0:k+=1;continue
            used=transport(out,Cs[k],target,n,A,(0,0,A))
            assert used<=Fraction(B*(k+1),l)*(n+1)<=stock[k]
            stock[k]-=used;D-=n
            if D:k+=1
    for source,n in zip(Cs,stock):add_word(out,(0,0,A)+source,n)
    assert all(len(w)==q+2 and min(w)>=0 and max(w)<=A and n>0 for w,n in out.items())
    return out


def orientation(b,d,c):
    return [False]*d+[True]*2+[False]*b+[True]*c


def rank_polynomial(b,d,c):
    g=[(1,)]
    for plus in orientation(b,d,c):g=rank_step(g,plus)
    p=(0,)
    for x in g:p=add(p,x)
    return p


def weak_count(b,d,c,t):
    g=[1]*t
    for plus in orientation(b,d,c):
        if not plus:g=g[::-1]
        total=0;h=[]
        for x in g:total+=x;h.append(total)
        g=h if plus else h[::-1]
    return sum(g)


def test(b,d,c,full=True):
    cert=certificate(b,d,c)
    if full:
        p=(0,)
        for w,m in cert.items():p=add(p,tuple(m*x for x in product(w)))
        for s in range(1,c+1):p=mul1(p,s)
        assert p==rank_polynomial(b,d,c),(b,d,c)
        for t in (1,2,3,5):
            assert t*evaluate(p,t)==factorial(b+d+c+3)*weak_count(b,d,c,t)
    return len(cert)


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--max-q",type=int,default=15)
    ap.add_argument("--large",type=int,default=60)
    a=ap.parse_args()
    count=words=0
    for q in range(4,a.max_q+1):
        for b in range(2,q-1):
            for P in range(max(4,q-1),q+b):
                words+=test(b,q-b,P-2);count+=1
    if a.max_q==15:assert count==519
    small=count
    rng=random.Random(45215)
    for _ in range(a.large):
        q=rng.randrange(16,101);b=rng.randrange(2,q-1)
        P=rng.randrange(q-1,q+b)
        words+=test(b,q-b,P-2,False);count+=1
    print(f"PASS {small} full-grid certificates ({4*small} weak-map comparisons), {count-small} large constructive checks, {words} compressed positive word types")
