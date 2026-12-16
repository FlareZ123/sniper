#!/usr/bin/env python3
"""Exact diagnostics for the analytic three-part theorem (no proof depends on testing)."""
from fractions import Fraction as F
from math import comb
from itertools import product
import argparse

def binom(x,n):
    z=F(1)
    for i in range(n):z*= (x-i)/(i+1)
    return z

def f(s,u,m):
    ans=[F(1)]
    for j in range(1,m+1):ans.append(-ans[-1]*(s*(1-u)+j-1)/(s+j))
    return ans

def transfer(r,u,h,m):
    assert len(h)>=r+m+1
    bs=[binom(r*u,k) for k in range(r+m+1)]
    return [sum(bs[r+j-i]*h[i] for i in range(r+j+1)) for j in range(m+1)]

def decomposition(a,b,c,u):
    N=a+b; fa=f(a,u,b+c); D=transfer(b,u,fa,c)
    fn=f(N,u,c);fb=f(b,u,c);g=[F(0)]
    for j in range(1,c+1):g.append((a*fb[j]-(N*(1-u)+j-1)*g[-1])/(N+j))
    B=binom(b*u,b)
    assert D==[D[0]*h+B*x for h,x in zip(fn,g)]
    P=transfer(c,u,fn,0)[0];Q=transfer(c,u,g,0)[0];R=transfer(c,u,D,0)[0]
    assert R==D[0]*P+B*Q
    return R

def count_points(comp,t):
    s=0;dp=[1]
    for r in comp:
        s+=r;nd=[0]*(s*t+1)
        for k,w in enumerate(dp):
            for h in range(s*t-k+1):nd[k+h]+=w*comb(h+r-1,r-1)
        dp=nd
    return sum(dp)

def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return p

def mul(p,q):
    if not p or not q:return []
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return trim(r)

def add(p,q):
    r=[F(0)]*max(len(p),len(q))
    for i,a in enumerate(p):r[i]+=a
    for i,b in enumerate(q):r[i]+=b
    return trim(r)

def interp(values):
    d=list(values);p=[];basis=[F(1)]
    for j in range(len(values)):
        p=add(p,[d[0]*x for x in basis]);d=[y-x for x,y in zip(d,d[1:])]
        basis=mul(basis,[F(-j,j+1),F(1,j+1)])
    return p

def evalp(p,x):
    s=F(0)
    for v in reversed(p):s=s*x+v
    return s

def rem(p,q):
    p=trim(p)
    while p and len(p)>=len(q):
        c=p[-1]/q[-1];i=len(p)-len(q)
        for j,v in enumerate(q):p[i+j]-=c*v
        p=trim(p)
    return p

def sturm(p):
    q=[j*p[j] for j in range(1,len(p))];s=[p,q]
    while True:
        r=rem(s[-2],s[-1])
        if not r:break
        lead=abs(r[-1]);s.append([-x/lead for x in r])
    return s

def variations(s,x):
    v=[(a>0)-(a<0) for p in s if (a:=evalp(p,x))]
    return sum(a!=b for a,b in zip(v,v[1:]))

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--max-part',type=int,default=6);args=parser.parse_args()
    rational=literal=roots=0
    for a,b,c in product(range(1,args.max_part+1),repeat=3):
        m=b+c
        for u in (F(-1,3),F(0),F(1,5),F(1,2),F(4,5),F(1),F(7,3),F(1,b),F(1,c)):
            decomposition(a,b,c,u);rational+=1
        p=interp([decomposition(a,b,c,F(u)) for u in range(m+1)])
        assert len(p)==m+1 and evalp(p,F(0)) and evalp(p,F(1))
        s=sturm(p)
        assert len(s[-1])==1 and variations(s,F(0))-variations(s,F(1))==m,(a,b,c)
        roots+=1
        if a+b+c<=8:
            for t in range(m+1):
                assert evalp(p,F(t+1))*binom(F(a*(t+1)),a)==count_points((a,b,c),t),(a,b,c,t)
                literal+=1
    print('PASS',rational,'exact transfer identities;',literal,'literal counts;',roots,'exact Sturm root counts')

if __name__=='__main__':main()
