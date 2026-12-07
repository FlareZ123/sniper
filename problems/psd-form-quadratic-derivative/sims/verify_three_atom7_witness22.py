#!/usr/bin/env python3
"""Exact direct expansion of the 18-coordinate, three-atom, seven-local witness."""
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations_with_replacement
from math import factorial,lcm

G=[list(range(0,4)),list(range(4,10)),list(range(10,16)),[16],[17]]
MASKS=[1]*4+[2]*6+[4]*6+[3,5]
M=18

def expand(rows):
    p=defaultdict(F)
    for c,u,w in rows:
        assert len(set(u)|{c})<=7 and w>0
        for i,a in u.items():
            for j,b in u.items():p[tuple(sorted((c,i,j)))]+=w*a*b
    return p

def mom(a,b,eps=F(0)):
    return (MASKS[a]&MASKS[b]).bit_count()+eps*(3 if a==b else 1)

def loads(p,eps=F(0)):
    ans=[F(0)]*M
    for mon,a in p.items():
        for j in set(mon):
            e=mon.count(j);r=list(mon);r.remove(j)
            ans[j]+=a*2*e*(2*e-1)*mom(*r,eps)
    return ans

def project(l):
    return [sum(l[j] for j,mask in enumerate(MASKS) if mask>>i&1) for i in range(3)]

def detmod(a,p):
    a=[[int(x.numerator%p)*pow(int(x.denominator%p),-1,p)%p for x in row] for row in a]
    ans=1;n=len(a)
    for j in range(n):
        i=next((i for i in range(j,n) if a[i][j]),None)
        if i is None:return 0
        if i!=j:a[i],a[j]=a[j],a[i];ans=-ans
        v=a[j][j];ans=ans*v%p;iv=pow(v,-1,p)
        for i in range(j+1,n):
            h=a[i][j]*iv%p
            for k in range(j,n):a[i][k]=(a[i][k]-h*a[j][k])%p
    return ans%p

def run():
    # group A rows, each half weight: overlapping mixed AC or AB
    a={0:F(-11,20),1:F(9,20),2:F(9,20),3:F(9,20)}
    rows=[(0,a|{4:F(-1),10:F(-6,5),17:F(1,5)},F(1,2)),
          (0,a|{10:F(-1),4:F(-6,5),16:F(1,5)},F(1,2))]
    # B and C rows: six center copies and disjoint complement column
    for g,j in ((G[1],17),(G[2],16)):
        u={i:F(1,3) for i in g};u[g[0]]=F(-2,3);u[j]=F(-1)
        rows.append((g[0],u,F(9,8)))
    l=loads(expand(rows));print('base projected',project(l),'mixed',l[16:],flush=True)
    assert project(l)==[F(-1,5),F(-9,100),F(-9,100)]
    assert l[16:]==[F(-197,50)]*2
    h=F(1,100000);delta=F(1,1000)
    for j,I,c in ((16,[0,4],10),(17,[0,10],4)):
        old=loads(expand(rows));T=-delta-old[j]
        assert T==F(3939,1000)
        u={i:F(1) for i in I};u[j]=-F(1);u[c]=-h
        rows.append((c,u,T/(4*h)))
        new=loads(expand(rows));inc=[F(0)]*M;inc[j]=T
        for i in I:inc[i]=-T
        inc[c]=F(15,2)*h*T
        assert [b-a for a,b in zip(old,new)]==inc
    print('post-transfer projected',project(loads(expand(rows))),flush=True)
    averaged=[];period=lcm(*(len(g) for g in G))
    for r in range(period):
        perm={}
        for g in G:perm.update({j:g[(i+r)%len(g)] for i,j in enumerate(g)})
        for c,u,w in rows:averaged.append((perm[c],{perm[j]:a for j,a in u.items()},w/period))
    p=expand(averaged);l=loads(p);print('strict loads', [l[g[0]] for g in G], 'squares',len(averaged),flush=True)
    assert max(l)<0 and all(len(set(l[j] for j in g))==1 for g in G)
    eps=F(1,10**12)
    for mon in combinations_with_replacement(range(M),3):
        q=6
        for j in set(mon):q//=factorial(mon.count(j))
        p[mon]+=eps*q
    ll=loads(p,eps);assert max(ll)<F(-1,2000)
    for j,x in enumerate(ll):p[j,j,j]+=-x/(30*mom(j,j,eps))
    assert loads(p,eps)==[0]*M
    assert all(p[tuple(sorted((i,i,j)))] for i in range(M) for j in range(M) if i!=j)
    B=[[30*p[i,i,i] if i==j else 2*p[tuple(sorted((i,i,j)))] for j in range(M)] for i in range(M)]
    for prime in (11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        if any(x.denominator%prime==0 for row in B for x in row):continue
        d=detmod(B,prime)
        if d:print('exact annihilation; det',d,'mod',prime,'PASS',flush=True);break
    else:raise AssertionError('no invertible minor')

if __name__=='__main__':run()
