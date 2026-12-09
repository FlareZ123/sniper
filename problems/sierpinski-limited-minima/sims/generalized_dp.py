#!/usr/bin/env python3
"""Generalized Sierpinski exact min/count recurrence and normalized period search.
Requires numpy for accelerated min-plus period search; reference recurrence is pure Python.
"""
from itertools import product, permutations, combinations
from fractions import Fraction
import numpy as np

PAIRS=tuple((a,b) for a,b in product(range(4),repeat=2)
            if (a not in (1,3) or b in (0,1)) and (b not in (1,3) or a in (0,1)))
INF=10**8

def base_edges(m,mask):
    return tuple(e for j,e in enumerate(combinations(range(m),2)) if mask>>j&1)

def code(x):
    return sum(t<<(2*i) for i,t in enumerate(x))

def vec(x,m):
    return tuple((x>>(2*i))&3 for i in range(m))

def base(m,E,k):
    adj=[0]*m
    for i,j in E:adj[i]|=1<<j;adj[j]|=1<<i
    table={}
    for D in range(1<<m):
        s=[]
        for i,a in enumerate(adj):
            if D>>i&1:
                c=(a&~D).bit_count()
                if c>k:break
                s.append(int(c==k))
            else:s.append(2 if a&D else 3)
        else:
            q=code(s);v=D.bit_count()
            if q not in table or v<table[q][0]:table[q]=(v,1)
            elif v==table[q][0]:table[q]=(v,table[q][1]+1)
    return table

def finish(tab,m):
    a=[(v,c) for x,(v,c) in tab.items() if 3 not in vec(x,m)]
    best=min(v for v,c in a);return best,sum(c for v,c in a if v==best)

def step_reference(tab,m,E):
    es=set(E);opts=[]
    for i in range(m):
        opts.append([(vec(x,m),v,c) for x,(v,c) in tab.items()
                     if all(i==j or tuple(sorted((i,j))) in es or (x>>(2*j))&3!=3 for j in range(m))])
    out={}
    def rec(rows,s,v,c):
        i=len(rows)
        if i==m:
            q=code(s)
            if q not in out or v<out[q][0]:out[q]=(v,c)
            elif v==out[q][0]:out[q]=(v,out[q][1]+c)
            return
        for x,w,d in opts[i]:
            if all((j,i) not in es or (rows[j][i],x[j]) in PAIRS for j in range(i)):
                rec(rows+[x],s+[x[i]],v+w,c*d)
    rec([],[],0,1);return out

def literal(n,m,E,k):
    words=list(product(range(m),repeat=n)); es=set(E);a=[0]*len(words)
    for i,u in enumerate(words):
        for j in range(i):
            v=words[j];h=next(t for t in range(n) if u[t]!=v[t])
            if tuple(sorted((u[h],v[h]))) in es and all(u[t]==v[h] and v[t]==u[h] for t in range(h+1,n)):
                a[i]|=1<<j;a[j]|=1<<i
    best=len(a)+1;count=0
    for D in range(1<<len(a)):
        q=D.bit_count()
        if q>best:continue
        if all((D>>i&1 and (b&~D).bit_count()<=k) or (not (D>>i&1) and b&D) for i,b in enumerate(a)):
            if q<best:best=q;count=0
            count+=1
    return best,count

class Fast:
    def __init__(self,m,E):
        self.m=m;self.E=E
        es=set(E); P=len(PAIRS)**len(E)
        self.patterns=np.zeros((m,P),np.int32)
        ran=np.arange(P,dtype=np.int64)
        a=np.array(PAIRS,dtype=np.int32)
        for e,(i,j) in enumerate(E):
            p=a[(ran//(len(PAIRS)**e))%len(PAIRS)]
            self.patterns[i]|=p[:,0]<<(2*j);self.patterns[j]|=p[:,1]<<(2*i)
        self.non=[]
        for i in range(m):
            missing=[j for j in range(m) if i!=j and tuple(sorted((i,j))) not in es]
            self.non.append(np.array([sum(v<<(2*j) for j,v in zip(missing,x))
                    for x in product(range(3),repeat=len(missing))],dtype=np.int32))
        autos=[p for p in permutations(range(m)) if {tuple(sorted((p[i],p[j]))) for i,j in E}==es]
        rem=set(range(4**m)); self.orbits=[]
        while rem:
            q=min(rem);x=vec(q,m)
            orb={code(tuple(x[p[i]] for i in range(m))) for p in autos}
            rem-=orb;self.orbits.append((x,list(orb)))
        self.valid=[x for x in range(4**m) if 3 not in vec(x,m)]

    def step(self,v):
        L=[]
        allcodes=np.arange(4**self.m,dtype=np.int32)
        for i in range(self.m):
            row=np.minimum.reduce([v[allcodes|j] for j in self.non[i]])
            L.append([row[self.patterns[i]|(x<<(2*i))] for x in range(4)])
        w=np.empty_like(v)
        for x,orb in self.orbits:
            total=L[0][x[0]].copy()
            for i in range(1,self.m):total+=L[i][x[i]]
            w[orb]=min(INF,int(total.min()))
        return w

    def orbit(self,k,limit=1000):
        v=np.full(4**self.m,INF,dtype=np.int32)
        for q,(w,c) in base(self.m,self.E,k).items():v[q]=w
        mu=int(v.min());v[v<INF]-=mu
        seen={};hist=[];n=1
        while True:
            key=tuple(v)
            if key in seen:
                p=seen[key];d=n-p
                block=hist[p-1:n-1];m=self.m
                correction=sum(delta*m**(d-1-i) for i,(_,delta,_) in enumerate(block))
                density=(Fraction(block[0][0])+Fraction(correction,m**d-1))/m**p
                beta=[Fraction(mu0+eta)-density*m**(p+i) for i,(mu0,delta,eta) in enumerate(block)]
                return p,d,density,beta,[mu0+eta for mu0,_,eta in hist]
            if n>limit:raise RuntimeError('period not found within limit')
            seen[key]=n;eta=int(v[self.valid].min());w=self.step(v);delta=int(w.min());w[w<INF]-=delta
            hist.append((mu,delta,eta));mu=self.m*mu+delta;v=w;n+=1

def canonical_bases(m):
    edges=list(combinations(range(m),2)); seen=set()
    for mask in range(1<<len(edges)):
        if mask in seen:continue
        E=base_edges(m,mask)
        for p in permutations(range(m)):
            seen.add(sum(1<<edges.index(tuple(sorted((p[i],p[j])))) for i,j in E))
        yield mask,E

if __name__=='__main__':
    checked=0
    for m in range(2,5):
        for mask,E in canonical_bases(m):
            fast=Fast(m,E)
            deg=max(sum(i in e for e in E) for i in range(m))
            for k in range(1,deg+2):
                p,d,den,beta,values=fast.orbit(k)
                print(f'm={m} mask={mask} k={k}: pre={p} period={d} rho={den} beta={beta} gamma={values}',flush=True)
                tab=base(m,E,k)
                for n in range(1,3):
                    assert finish(tab,m)==literal(n,m,E,k),(m,mask,k,n,finish(tab,m),literal(n,m,E,k))
                    checked+=1
                    if n==1:tab=step_reference(tab,m,E)
    print('PASS direct min/count',checked)
    for s in range(1,7):
        m=s+1; f=Fast(m,tuple((0,j) for j in range(1,m)))
        for k in range(1,s+2):
            p,d,r,beta,vals=f.orbit(k)
            if s>=2 or k==1:
                exp=Fraction(s*(s-k+2),m*m) if k<=s else Fraction(1,m)
                assert r==exp and all(b==0 for b in beta),(s,k,p,d,r,beta,exp)
                for n,val in enumerate(vals,1):
                    assert val==(max(1,s-k+1) if n==1 else exp*m**n),(s,k,n,val)
            else:
                assert r==Fraction(1,3)
            print('star',s,k,p,d,r,flush=True)
    print('PASS star formulas')
