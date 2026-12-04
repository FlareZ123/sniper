#!/usr/bin/env python3
"""Exact diagnostics for full-cutoff classification and sqrt(160/47) gap.
Finite checks are diagnostics; the proof uses symbolic inequalities.
"""
from fractions import Fraction as F
from math import gcd
from random import Random
from shlyk_all_tail_defects_agent47 import step,in_module

def fold_path(q,d,k):
    b=d; values=[]; folds=[]
    for i in range(k):
        values.append(b)
        if 4*b>q: folds.append(i);b=q-2*b
        else: b*=2
    return values,folds,b

def classify(k):
    P=1<<k; Q=P+3; m=P//2+1; c3=l3=c2=l2=0
    for d in range(1,(Q+1)//2):
        if gcd(d,Q)!=1: continue
        v,f,b=fold_path(Q,d,k); c3+=1
        if 47*sum(v)>=67*P: continue
        l3+=1
        if d==P//2+1 or d==P//4+1 or d==3*P//8+1: pass
        else: assert d<=P//8 and d&(d-1)==0,(P,d,v,f)
        if d==3*P//8+1:
            B=P//8; assert set(v)=={1<<j for j in range(k-3)}|{2*B+1,3*B+1,4*B+1}
    for d in range(1,(m+1)//2):
        if gcd(d,m)!=1: continue
        v,f,b=fold_path(m,d,k-1); c2+=1
        assert b==d
        if 47*sum(v)>87*m: continue
        l2+=1
        if len(f)==1: assert set(v)=={1<<i for i in range(k-1)}
        else:
            assert len(f)==3,(P,d,v,f)
            gaps=[(f[(i+1)%3]-f[i]-1)%(k-1) for i in range(3)]
            if gaps.count(0)==2:
                assert set(v)=={3<<i for i in range(k-3)}|{P//8+1,P//4-1}
            elif sorted(gaps)==[0,1,k-5]:
                assert set(v) in [{5<<i for i in range(k-4)}|{P//8-1,3*P//16+1,P//4-2},{7<<i for i in range(k-4)}|{P//16+1,P//8+2,P//4-3}],(P,d,v,f)
            else: raise AssertionError((P,d,v,f,gaps))
    return c3,l3,c2,l2

def cert(high,rows,coeff,low_sum,mod=1):
    assert len(rows)==len(coeff) and all(c>0 for c in coeff)
    W=sum(coeff); S=low_sum+sum(high)
    residual=[]
    for row in rows:
        r=S-sum(x*y for x,y in zip(row,high)); assert r>=0 and r%mod==0,(high,row,r)
        residual.append(r)
    for j in range(len(high)): assert sum(c*row[j] for c,row in zip(coeff,rows))==W,(high,j)
    assert sum(c*r for c,r in zip(coeff,residual))==W*low_sum
    return residual

def certificates(k):
    P=1<<k; B=P//8; a,b,c=2*B+1,3*B+1,4*B+2
    assert cert([a,b,c,P+3,2*P+7],[(0,0,0,0,2),(1,0,0,4,0),(1,1,3,0,1),(1,8,2,0,0),(7,1,0,0,1)],[12,9,10,3,2],B-1)==[2*B-1,0,B-2,0,B-2]
    assert cert([a,b,c,P+3,2*(P+3),4*P+13],[(0,0,0,0,0,2),(1,0,0,0,4,0),(1,1,1,3,0,1),(1,1,7,0,0,1),(1,5,0,0,1,1),(1,8,0,1,0,1),(31,1,0,0,0,0)],[90,87,128,37,39,3,3],B-1)==[2*B-1,0,B-1,B-4,B,0,B-7]
    if k%2==1:
        assert cert([P//8-1,3*P//16+1,P//4+3,P//2+1],[(0,0,1,1),(0,3,0,1),(1,1,3,0),(3,0,0,2)],[1]*4,5*P//16-5,5)==[5*P//8-5,5*P//16-5,5*P//16-10,0]
    assert cert([P//8,P//4,7*P//16+1,P//2+1],[(0,0,3,0),(0,1,0,2),(1,3,0,1),(3,0,1,1)],[1]*4,P//16-1)==[P//16-2,P//8-1,0,P//16-1]
    assert cert([P//8,P//4+1,7*P//16+1,P//2+1],[(0,0,3,0),(0,3,0,1),(3,0,0,2)],[1]*3,P//16-1)==[P//16-1,P//8-2,0]
    B=P//16
    assert cert([2*B+1,4*B-1,5*B+1,8*B+1],[(0,0,0,2),(0,1,3,0),(1,3,0,1),(3,0,1,1)],[1]*4,3*B-3,3)==[6*B-3,3*B-3,0,3*B-6]
    a,b,c,m=2*B+1,4*B+2,5*B+1,8*B+1; Q=P+2
    assert cert([a,b,c,m,Q,2*P+7],[(0,0,0,0,0,2),(1,1,0,0,4,0),(1,1,0,6,1,0),(1,7,1,0,0,1),(2,0,3,0,1,1)],[9,4,5,3,9],3*B-3,3)==[6*B-3,0,0,3*B-12,3*B-3]
    return 6+(k%2==1)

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
    L=sum((m-1)*c for m,c in zip(ms,cs))
    assert F(4,s)*(L-h)<=F(7*h,6)+10,(s,seq,ms,h,L)
    U=max(1<<(m*c).bit_length() for m,c in zip(ms,cs))
    if s==5: assert U<=2*h+8,(s,seq,ms,h,U)
    elif s==6: assert U<=2*(h+seq[0]+2) or U<=2*h+8
    else: assert U<=4*h+2,(s,seq,ms,h,U)

def main():
    c3=l3=c2=l2=0
    for k in range(11,19):
        a,b,c,d=classify(k);c3+=a;l3+=b;c2+=c;l2+=d
    certs=sum(certificates(k) for k in range(11,23))
    rng=Random(471845);cores=budgets=0
    for s in range(5,201):
        for g in (s,s+1,2*s,10*s,100*s):
            t=F(s,g);A=F(7,6);B=F(4,s)
            den=A-B+t*(A+B)/2
            assert den>0 and t*A*A/(4*den)<=F(47,160)
            budgets+=1
        for _ in range(250):
            seq=[];st=(s,)
            for i in range(rng.randint(2,12)):
                cap=min([u for u in st if u%2] or [2*s+1]);b=rng.randrange(1,cap+1,2)
                seq.append(b);st=step(st,b)
            while seq and seq[-1]==1:seq.pop()
            if len(seq)>=2:check_core(s,seq);cores+=1
    print(f'PASS {c3} defect-three folded paths ({l3} low), {c2} defect-one cyclic paths ({l2} low), {certs} prefix certificates, {cores} cores, {budgets} tail budgets')
if __name__=='__main__':main()
