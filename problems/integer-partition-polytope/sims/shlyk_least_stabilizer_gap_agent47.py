#!/usr/bin/env python3
"""Exact diagnostics for the sqrt(120/47) gap, not an exhaustive partition search."""
from fractions import Fraction as F
from random import Random
from math import gcd
from shlyk_all_tail_defects_agent47 import step, in_module

def coefficient(s):
    if 5<=s<=8:return F(3,2)
    if s==9:return F(14,9)
    if s<=11:return F(2,3)+F(8,s)
    return F(4,3)

def check_fourier():
    vals=[F(67,228)]*3+[F(61,912)]+[F(47,1824)]*2
    assert sum(vals)==1 and vals==sorted(vals,reverse=True)
    x=F(10,47)
    assert vals[0]==(1+2*x)/(4*(1+x))
    assert sum(vals[:4])==1-F(1,16)/(1+x)
    assert sum(vals[:5])==1-F(1,32)/(1+x)
    def lb(y):
        t=y*F(22,7)
        assert 0<t<1
        return 1-t*t/2+t**4/24-t**6/720
    cert=[F(60297,100000)]*3+[F(97798,100000)]+[F(99672,100000)]*2
    assert all(lb(v)>c for v,c in zip(vals,cert))
    from math import prod
    assert prod(cert)>x

def check_prefix(B):
    configs=[
        ([2*B,3*B+1,4*B+1],[(0,0,2),(0,3,0),(3,0,1)],[1,1,1]),
        ([2*B+1,3*B+1,4*B+1,8*B+3],[(0,0,0,2),(0,3,0,1),(1,0,4,0),(3,1,0,1)],[1]*4),
        ([2*B+1,3*B+1,4*B+1,8*B+2,16*B+5],[(0,0,0,0,2),(1,0,0,4,0),(1,0,6,1,0),(1,5,0,0,1),(7,1,0,0,1)],[18,10,8,9,3])]
    for ws,rows,coeff in configs:
        tot=B-1+sum(ws);den=sum(coeff)
        res=[tot-sum(w*x for w,x in zip(ws,row)) for row in rows]
        assert min(res)>=0
        assert all(sum(a*row[i] for a,row in zip(coeff,rows))==den for i in range(len(ws)))
        assert sum(a*r for a,r in zip(coeff,res))==den*(B-1)
    return len(configs)

def check_core(s,seq):
    a=len(seq);P=2**a; cs=[2**i*b for i,b in enumerate(seq)];h=sum(cs)-P+1
    state=(s,); ms=[]
    for i,b in enumerate(seq):
        u=min(state);nxt=step(state,b);assert nxt
        if u%2==0:d=u//2
        elif u==b:d=u
        else:d=(u-b)//2
        m=2*d//gcd(d,b)
        suf=sum(2**j*(seq[j]-1) for j in range(i+1,a))//2**(i+1)
        m=min(m,2*max(1,(suf+b-1)//b))
        if i==a-1:m=2
        assert in_module(m*cs[i],cs[i+1:],P)
        ms.append(m);state=nxt
    L=sum((m-1)*c for m,c in zip(ms,cs))
    assert F(4,s)*(L-h)<=coefficient(s)*h
    mp=max(m*c for m,c in zip(ms,cs))
    if s==5:
        assert P<=F(h+4,2) and mp<=F(3*h,2)+6
    elif s==6:
        assert mp<=2*h+6
    elif s==7:
        assert P<=F(h+6,2) and mp<=F(5*h,2)+3
    else:assert mp<=3*h

def check_budget(s,g):
    A=coefficient(s); t=F(s,g);a=t*A;b=F(4,g)
    assert A<=F(14,9) and A>F(4,s)
    den=a*(1+t/2)-b
    assert den>0 and a*a/(4*den)<=F(47,120)
    assert max(a,b)/4<=F(47,120)

def main():
    check_fourier()
    pc=sum(check_prefix(2**d) for d in range(2,51))
    rng=Random(471204);cores=0;budgets=0
    for s in range(5,201):
        for g in (s,s+1,2*s,10*s,100*s):
            check_budget(s,g);budgets+=1
        for _ in range(200):
            seq=[];state=(s,)
            for i in range(rng.randint(2,10)):
                odds=[u for u in state if u%2]
                cap=min(odds) if odds else 2*s+1
                b=rng.randrange(1,cap+1,2);state=step(state,b);seq.append(b)
            while seq and seq[-1]==1:seq.pop()
            if len(seq)>=2:check_core(s,seq);cores+=1
    assert F(64,169)<F(47,120) and F(3,8)<F(47,120)
    assert F(32,87)<F(47,120) and F(45,116)<F(47,120)
    print(f'PASS rational Fourier certificate; {pc} projected prefix certificates; {cores} cores; {budgets} least-stabilizer budgets')
if __name__=='__main__':main()
