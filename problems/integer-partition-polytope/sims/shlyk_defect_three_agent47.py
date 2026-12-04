#!/usr/bin/env python3
"""Exact diagnostics for the defect-three classification and sqrt(3) gap.
No finite computation is used to establish the all-k theorem.
"""
from fractions import Fraction as F
from math import gcd
from itertools import combinations
from random import Random
from shlyk_all_tail_defects_agent47 import step, in_module


def fold_orbit(P,d):
    Q=P+3;b=d;S=0;folds=[];vs=[]
    for i in range(P.bit_length()-1):
        S+=b;vs.append(b)
        if 4*b>Q:
            folds.append(i);b=Q-2*b
        else:b*=2
    return S,folds,vs,b


def check_three(P):
    Q=P+3;cnt=0;low=0
    for d in range(1,(Q+1)//2):
        if gcd(d,Q)!=1:continue
        S,fs,vs,end=fold_orbit(P,d);t=len(fs);cnt+=1
        assert end==min((3*d)%Q,Q-(3*d)%Q)
        assert S==end-d+sum(4*vs[i]-Q for i in fs)
        if t==1:
            a=P>>(fs[0]+1);assert d in (a,a+1)
            if d==a:assert S==P+2*d-3
            else:assert fs[0]==0 and S==P
        elif t==2:
            a,b=(P>>(i+1) for i in fs);assert d==a-b+1
            if fs[0]==0:assert fs[1]==1 and S==P+1
            else:assert fs[0]==1 and S==2*P-4*b-P//(2*b)+1
        elif t==3:
            a,b,c=(P>>(i+1) for i in fs);m,n=a//b,b//c
            if d==a-b+c:
                expected=P*(3-F(2,m)-F(2,n)+F(2,m*n))+(2*c-6)*(m*n-n+1)+6*m-3
            else:
                assert d==a-b+c+1 and a==P//2
                expected=P*(3-F(3,m)-F(2,n)+F(3,m*n))+2*m+6*n-2*m*n-6
            assert S==expected and 4*S>=5*P
        else:assert t>=4 and 4*S>5*P
        if 4*S<5*P:
            assert d==P//2+1 or d==P//4+1 or d&(d-1)==0
            assert t<=2
            low+=1
    return cnt,low


def check_small_packing(K):
    P=1<<K;Q=P+3;cnt=0;valid=0
    classes=[u for u in range(1,(Q+1)//2) if gcd(u,Q)==1]
    for cs in combinations(classes,K):
        cnt+=1;A={0}
        for c in cs:
            B={(a+c)%Q for a in A}
            if A&B:break
            A|=B
        else:
            holes=set(range(Q))-A;assert len(holes)==3
            rho=(sum(cs)*pow(2,-1,Q))%Q
            assert rho in holes;ds=holes-{rho};d=(next(iter(ds))-rho)%Q
            assert gcd(d,Q)==1 and {rho,(rho-d)%Q,(rho+d)%Q}==holes
            assert set(cs)=={min((d<<i)%Q,Q-(d<<i)%Q) for i in range(K)}
            valid+=1
    return cnt,valid


def check_core(s,seq):
    a=len(seq);P=1<<a;cs=[(1<<i)*b for i,b in enumerate(seq)];h=sum(cs)-P+1
    st=(s,);ms=[]
    for i,b in enumerate(seq):
        u=min(st);nst=step(st,b);assert nst
        d=u//2 if u%2==0 else (u if u==b else (u-b)//2)
        m=2*d//gcd(d,b)
        suf=sum((1<<j)*(seq[j]-1) for j in range(i+1,a))//(1<<(i+1))
        m=min(m,2*max(1,(suf+b-1)//b))
        if i==a-1:m=2
        assert in_module(m*cs[i],cs[i+1:],P)
        ms.append(m);st=nst
    L=sum((m-1)*c for m,c in zip(ms,cs));M=max(m*c for m,c in zip(ms,cs))
    assert F(4,s)*(L-h)<=F(4*h,3)+12
    if s==5:assert M<=F(3*h,2)+6
    elif 6<=s<=8:assert M<=2*h+12
    else:assert M<=3*h


def check_tail(s,g):
    t=F(s,g);A=F(4,3);B=F(4,s)
    den=A-B+t*(A+B)/2
    assert den>0 and t*A*A/(4*den)<=F(1,3)


def main():
    c=l=0
    for k in range(8,19):
        x,y=check_three(1<<k);c+=x;l+=y
    pack=good=0
    for k in range(2,6):
        x,y=check_small_packing(k);pack+=x;good+=y
    rng=Random(471703);cores=budgets=0
    for s in range(5,201):
        for g in (s,s+1,2*s,10*s,100*s):check_tail(s,g);budgets+=1
        for _ in range(200):
            seq=[];st=(s,)
            for i in range(rng.randint(2,10)):
                cap=min([u for u in st if u%2] or [2*s+1]);b=rng.randrange(1,cap+1,2)
                seq.append(b);st=step(st,b)
            while seq and seq[-1]==1:seq.pop()
            if len(seq)>=2:check_core(s,seq);cores+=1
    for g in range(5,5001):assert F(4*(g-2),(g+2)**2)<=F(1,4)
    print(f'PASS {c} unit folded paths, {l} low-sum paths; {pack} small packings, {good} valid; {cores} cores; {budgets} tail budgets')
if __name__=='__main__':main()
