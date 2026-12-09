"""Exact two-block directional exclusion of all minimum tight blocks of sizes 3..7."""
from pathlib import Path
import importlib.util
from itertools import permutations
from math import comb
from fractions import Fraction
src=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('tables',src/'golden-eight-quantitative-tables-agent3.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
I,add,sub,neg,mul,div,sqrt,times,cmul,zs,S=(getattr(v,n) for n in ('I','add','sub','neg','mul','div','sqrt','times','cmul','zs','S'))
W=(413,82,1000,401);scale=10**6
G=[[0]*329 for _ in range(9)]
for j,z in enumerate(zs):
    u=div(add(I(3),times(2*j-1,sqrt(I(5)))),I(2));x=(I(0),sqrt(u));p=(I(1),I(0))
    for s in range(9):
        q=p
        for d in range(329):
            G[s][d]+=times(W[2*j],q[0])[0]+times(W[2*j+1],q[1])[0]
            q=cmul(q,z)
        p=cmul(p,x)
G=[[v*scale//S for v in row] for row in G]
def seqs(n):
    def rec(s,prev,ds):
        if s==n:
            yield tuple(ds+[n]);return
        for d in range(max(prev,s+1),n+1):yield from rec(s+1,d,ds+[d])
    yield from rec(1,0,[0])
def lower(n,kind):
    k=8-n;R=40*k;ps=range(1,n+1) if kind!='A' else [n+1]
    if kind=='A':marks=[(k+1,q) for q in range(1,k+1)]
    elif kind=='C':marks=[(p,k+1) for p in range(1,k+1)]
    elif kind=='distinct':marks=list(permutations(range(1,k+1),2))
    else:marks=[(p,p) for p in range(1,k+1)]
    if not marks:return None
    Q=range(1,n) if kind in ('A','distinct','same') else [n+1]
    total=0;states=0
    for p in ps:
        mins=[None]*len(marks)
        for ds in seqs(n):
            for q in Q:
                if q<=n and any(ds[t]==n for t in range(q)):continue
                states+=1
                constant=sum(comb(n,t)*G[t][ds[t]] for t in range(n+1))
                cost={}
                for u,y in marks:
                    for s in range(1,k+1):
                        m=int(s>=u)+2*int(s>=y)
                        if (s,m) in cost:continue
                        lo=max(s-int(m==3),s+int(s<n)-int(bool(m&2)))
                        hi=40*s;upper=p if m&1 else n+1
                        cost[s,m]=(lo,[comb(k,s)*sum(comb(n,t)*G[t+s][ds[t]+d+int(bool(m&2) and t<q)] for t in range(upper)) for d in range(lo,hi+1)])
                for i,(u,y) in enumerate(marks):
                    dp=[0]*(R+1)
                    for s in range(k,0,-1):
                        m=int(s>=u)+2*int(s>=y);lo,cs=cost[s,m];hi=40*s
                        new=[None]*(R+1);best=None
                        for d in range(hi,-1,-1):
                            if d>=lo and dp[d] is not None:
                                val=cs[d-lo]+dp[d];best=val if best is None else min(best,val)
                            new[d]=best
                        dp=new
                    val=constant+dp[0];mins[i]=val if mins[i] is None else min(mins[i],val)
        total+=sum(mins)
    margin=Fraction(total,len(ps)*len(marks)*scale)
    assert margin>0
    out=margin.numerator*1000//margin.denominator
    print(n,kind,'states',states,'margin>',out,'/1000',flush=True)
    return states,out
expected=[
 [(3,1119933),(6,1120440),(9,1085140),(9,908167)],
 [(11,1959764),(20,1930185),(44,1908190),(44,1767043)],
 [(42,2022418),(70,2030160),(210,2034574),(210,1962904)],
 [(162,2099409),(252,2092733),(972,2071115),(972,1953770)],
 [(627,1965287),(924,1952085),None,(4389,1836859)]]
for n in range(3,8):
    for i,kind in enumerate(['A','C','distinct','same']):
        assert lower(n,kind)==expected[n-3][i]
print('PASS: all 19 minimal tight-block cases excluded')
